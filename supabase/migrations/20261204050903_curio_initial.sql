create schema curio;
revoke all on schema curio from public;
grant usage on schema curio to authenticated, service_role;

create table curio.profiles (
  id uuid primary key default gen_random_uuid(),
  auth_user_id uuid unique references auth.users on delete set null,
  display_name text not null check (length(trim(display_name)) > 0)
);

create table curio.follows (
  follower_id uuid references curio.profiles,
  followed_id uuid references curio.profiles,
  primary key (follower_id, followed_id),
  check (follower_id <> followed_id)
);

create table curio.journals (
  id uuid primary key default gen_random_uuid(),
  creator_id uuid not null references curio.profiles,
  prompt text not null check (length(trim(prompt)) > 0),
  visibility text not null check (visibility in ('public', 'private')),
  appearance_version integer not null default 1 check (appearance_version > 0),
  appearance jsonb not null default '{}' check (jsonb_typeof(appearance) = 'object'),
  published_at timestamptz not null,
  closes_at timestamptz not null check (closes_at = published_at + interval '1 hour'),
  member_count smallint not null default 1 check (member_count between 1 and 9),
  activity_at timestamptz not null
);

create table curio.contributions (
  id uuid primary key default gen_random_uuid(),
  journal_id uuid not null references curio.journals,
  author_id uuid not null references curio.profiles,
  author_label text not null,
  accepted_at timestamptz not null,
  position smallint not null check (position between 1 and 9),
  image_path text not null unique,
  unique (journal_id, author_id),
  unique (journal_id, position),
  unique (journal_id, id)
);

create table curio.canvas_elements (
  id uuid primary key,
  journal_id uuid not null,
  author_id uuid not null,
  kind text not null check (kind in ('stroke', 'shape', 'sticker', 'text', 'photo_presentation')),
  anchor_contribution_id uuid,
  layer_order bigint not null,
  revision integer not null default 1 check (revision > 0),
  payload_version integer not null default 1 check (payload_version > 0),
  payload jsonb not null check (jsonb_typeof(payload) = 'object'),
  deleted_at timestamptz,
  foreign key (journal_id, author_id) references curio.contributions (journal_id, author_id),
  foreign key (journal_id, anchor_contribution_id) references curio.contributions (journal_id, id),
  check (kind <> 'photo_presentation' or anchor_contribution_id is not null)
);

create unique index one_photo_presentation
  on curio.canvas_elements (journal_id, anchor_contribution_id)
  where kind = 'photo_presentation' and deleted_at is null;

create table curio.journal_covers (
  journal_id uuid primary key references curio.journals,
  invitation_path text not null unique,
  member_collage_path text unique,
  member_collage_version smallint not null default 0 check (member_collage_version between 0 and 9)
);

create table curio.journal_archives (
  journal_id uuid primary key references curio.journals,
  state text not null default 'queued' check (state in ('queued', 'ready', 'failed')),
  format text check (format in ('pdf', 'image')),
  object_path text unique,
  rendered_at timestamptz,
  checksum text,
  check (state <> 'ready' or (format is not null and object_path is not null
    and rendered_at is not null and checksum is not null))
);

create table curio.operation_receipts (
  actor_id uuid references curio.profiles,
  operation_id uuid,
  operation_kind text not null,
  request_digest text not null,
  result jsonb not null,
  created_at timestamptz not null default clock_timestamp(),
  primary key (actor_id, operation_id)
);

create table curio.render_jobs (
  journal_id uuid references curio.journals,
  kind text check (kind in ('member_cover', 'archive')),
  version integer check (version > 0),
  run_after timestamptz not null default clock_timestamp(),
  state text not null default 'queued' check (state in ('queued', 'running', 'ready', 'failed')),
  attempts integer not null default 0 check (attempts >= 0),
  primary key (journal_id, kind, version)
);

create index follows_followed on curio.follows (followed_id);
create index journals_published on curio.journals (published_at desc, id desc);
create index journals_creator on curio.journals (creator_id);
create index contributions_author_journal on curio.contributions (author_id, journal_id);
create index canvas_member on curio.canvas_elements (journal_id, author_id);
create index canvas_anchor on curio.canvas_elements (journal_id, anchor_contribution_id);
create index canvas_live_order on curio.canvas_elements (journal_id, layer_order, id)
  where deleted_at is null;
create index render_ready on curio.render_jobs (run_after, journal_id, kind, version)
  where state = 'queued';

alter table curio.profiles enable row level security;
alter table curio.follows enable row level security;
alter table curio.journals enable row level security;
alter table curio.contributions enable row level security;
alter table curio.canvas_elements enable row level security;
alter table curio.journal_covers enable row level security;
alter table curio.journal_archives enable row level security;
alter table curio.operation_receipts enable row level security;
alter table curio.render_jobs enable row level security;

-- Deny direct client access. Public RPCs only expose scoped projections.
revoke all on all tables in schema curio from public, anon, authenticated;
grant select, insert, update on all tables in schema curio to service_role;

create function curio.profile_id()
returns uuid language sql stable security definer set search_path = ''
as $$
  select id from curio.profiles where auth_user_id = (select auth.uid())
$$;

create function curio.is_member(target uuid)
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from curio.contributions
    where journal_id = target and author_id = (select curio.profile_id())
  )
$$;

create function curio.invitation(target uuid)
returns table (id uuid, prompt text, appearance jsonb, closes_at timestamptz,
               remaining integer, invitation_path text)
language sql stable security definer set search_path = ''
as $$
  select j.id, j.prompt, j.appearance, j.closes_at, 9 - j.member_count, c.invitation_path
  from curio.journals j
  join curio.journal_covers c on j.id = c.journal_id
  where j.id = target and (
    curio.is_member(j.id) or (
      j.visibility = 'public' and statement_timestamp() < j.closes_at
    )
  )
$$;

create function curio.journal_interior(target uuid)
returns jsonb language sql stable security definer set search_path = ''
as $$
  select jsonb_build_object(
    'id', j.id, 'closes_at', j.closes_at, 'cover', c.member_collage_path,
    'photos', coalesce((select jsonb_agg(to_jsonb(p) order by p.position)
      from curio.contributions p where p.journal_id = j.id), '[]'::jsonb),
    'elements', coalesce((select jsonb_agg(to_jsonb(e) order by e.layer_order, e.id)
      from curio.canvas_elements e where e.journal_id = j.id and e.deleted_at is null), '[]'::jsonb),
    'archive', (select to_jsonb(a) from curio.journal_archives a where a.journal_id = j.id)
  )
  from curio.journals j
  join curio.journal_covers c on c.journal_id = j.id
  where j.id = target and curio.is_member(j.id)
$$;

create function public.curio_invitation(target uuid)
returns table (id uuid, prompt text, appearance jsonb, closes_at timestamptz,
               remaining integer, invitation_path text)
language sql stable security invoker set search_path = ''
as $$ select * from curio.invitation(target) $$;

create function public.curio_journal_interior(target uuid)
returns jsonb language sql stable security invoker set search_path = ''
as $$ select curio.journal_interior(target) $$;

insert into storage.buckets (id, name, public) values ('curio-media', 'curio-media', false);

create function curio.can_read_media(object_name text)
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from curio.journal_covers c
    join curio.journals j on j.id = c.journal_id
    where (c.invitation_path = object_name and (
      curio.is_member(j.id) or (j.visibility = 'public' and statement_timestamp() < j.closes_at)
    )) or (c.member_collage_path = object_name and curio.is_member(j.id))
  ) or exists (
    select 1 from curio.contributions p
    where p.image_path = object_name and curio.is_member(p.journal_id)
  ) or exists (
    select 1 from curio.journal_archives a
    where a.object_path = object_name and a.state = 'ready' and curio.is_member(a.journal_id)
  )
$$;

create policy curio_media_read on storage.objects
  for select to authenticated using (bucket_id = 'curio-media' and curio.can_read_media(name));

-- Hosted upload verification will call these server-only functions after media promotion.
create function curio.publish_journal(
  actor uuid, question text, audience text, theme jsonb, photo_path text, cover_path text
)
returns uuid language plpgsql security invoker set search_path = ''
as $$
declare
  accepted timestamptz := clock_timestamp();
  new_journal uuid;
begin
  if not exists (select 1 from curio.profiles where id = actor and auth_user_id is not null) then
    raise exception 'active_profile_required';
  end if;
  insert into curio.journals (creator_id, prompt, visibility, appearance, published_at, closes_at, activity_at)
    values (actor, question, audience, theme, accepted, accepted + interval '1 hour', accepted)
    returning id into new_journal;
  insert into curio.contributions (journal_id, author_id, author_label, accepted_at, position, image_path)
    select new_journal, actor, display_name, accepted, 1, photo_path from curio.profiles where id = actor;
  insert into curio.journal_covers (journal_id, invitation_path) values (new_journal, cover_path);
  insert into curio.render_jobs (journal_id, kind, version, run_after)
    values (new_journal, 'member_cover', 1, accepted),
           (new_journal, 'archive', 1, accepted + interval '1 hour');
  return new_journal;
end
$$;

create function curio.join_journal(target uuid, actor uuid, operation uuid, photo_path text)
returns uuid language plpgsql security invoker set search_path = ''
as $$
declare
  journal curio.journals%rowtype;
  receipt curio.operation_receipts%rowtype;
  fingerprint text := sha256(convert_to(jsonb_build_array(target, photo_path)::text, 'UTF8'))::text;
  accepted timestamptz;
  photo_id uuid;
begin
  -- Serialize retries before taking the journal row lock, including mismatched journal IDs.
  perform pg_advisory_xact_lock(hashtextextended(jsonb_build_array(actor, operation)::text, 0));
  select * into receipt from curio.operation_receipts where actor_id = actor and operation_id = operation;
  if found then
    if receipt.operation_kind <> 'join' or receipt.request_digest <> fingerprint then
      raise exception 'operation_mismatch';
    end if;
    return (receipt.result ->> 'contribution_id')::uuid;
  end if;

  select * into journal from curio.journals where id = target for update;
  if not found or journal.visibility <> 'public' then
    raise exception 'invitation_unavailable';
  end if;
  accepted := clock_timestamp();
  if accepted >= journal.closes_at then raise exception 'journal_closed'; end if;
  if exists (select 1 from curio.contributions where journal_id = target and author_id = actor) then
    raise exception 'already_joined';
  end if;
  if journal.member_count = 9 then raise exception 'journal_full'; end if;
  insert into curio.contributions (journal_id, author_id, author_label, accepted_at, position, image_path)
    select target, actor, display_name, accepted, journal.member_count + 1, photo_path
    from curio.profiles where id = actor and auth_user_id is not null
    returning id into photo_id;
  if photo_id is null then raise exception 'active_profile_required'; end if;

  update curio.journals set member_count = member_count + 1, activity_at = accepted where id = target;
  insert into curio.render_jobs (journal_id, kind, version)
    values (target, 'member_cover', journal.member_count + 1);
  insert into curio.operation_receipts (actor_id, operation_id, operation_kind, request_digest, result)
    values (actor, operation, 'join', fingerprint, jsonb_build_object('contribution_id', photo_id));
  return photo_id;
end
$$;

-- Shared cutoff for every canvas write, including future server-side writers.
create function curio.require_editable_canvas()
returns trigger language plpgsql security invoker set search_path = ''
as $$
declare
  cutoff timestamptz;
begin
  if tg_op = 'DELETE' then raise exception 'use_canvas_tombstone'; end if;
  if tg_op = 'UPDATE' and
    (new.journal_id, new.id, new.author_id, new.kind, new.anchor_contribution_id)
    is distinct from (old.journal_id, old.id, old.author_id, old.kind, old.anchor_contribution_id)
  then raise exception 'immutable_element_identity'; end if;
  select closes_at into cutoff from curio.journals where id = new.journal_id for update;
  if not found or clock_timestamp() >= cutoff then raise exception 'journal_closed'; end if;
  if not exists (select 1 from curio.profiles where id = new.author_id and auth_user_id is not null) then
    raise exception 'active_profile_required';
  end if;
  if new.kind = 'photo_presentation' and not exists (
    select 1 from curio.contributions
    where journal_id = new.journal_id and id = new.anchor_contribution_id and author_id = new.author_id
  ) then raise exception 'photo_owner_required'; end if;
  if tg_op = 'UPDATE' and (old.deleted_at is not null or new.revision <> old.revision + 1)
  then raise exception 'invalid_element_revision'; end if;
  return new;
end
$$;
create trigger canvas_cutoff before insert or update or delete on curio.canvas_elements
  for each row execute function curio.require_editable_canvas();

revoke execute on all functions in schema curio from public, anon, authenticated;
grant execute on function curio.invitation(uuid), curio.journal_interior(uuid),
  curio.can_read_media(text) to authenticated;
grant execute on function curio.publish_journal(uuid, text, text, jsonb, text, text),
  curio.join_journal(uuid, uuid, uuid, text), curio.require_editable_canvas() to service_role;
revoke execute on function public.curio_invitation(uuid), public.curio_journal_interior(uuid)
  from public, anon, authenticated;
grant execute on function public.curio_invitation(uuid), public.curio_journal_interior(uuid)
  to authenticated;
