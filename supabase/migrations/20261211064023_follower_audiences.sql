begin;

-- Existing private journals remain member-only. Follow status is evaluated at
-- read/join time. Membership, once granted, survives either person unfollowing.
alter table curio.journals drop constraint journals_visibility_check;
alter table curio.journals add constraint journals_visibility_check
  check (visibility in ('public','private','followers','mutuals'));

create function curio.audience_allows(audience text, creator uuid, viewer uuid)
returns boolean language sql stable security invoker set search_path = ''
as $$
  select audience = 'public' or (
    audience in ('followers','mutuals')
    and exists (select 1 from curio.follows where follower_id = viewer and followed_id = creator)
    and (audience = 'followers' or exists (
      select 1 from curio.follows where follower_id = creator and followed_id = viewer
    ))
  )
$$;
revoke execute on function curio.audience_allows(text,uuid,uuid) from public, anon, authenticated;
grant execute on function curio.audience_allows(text,uuid,uuid) to service_role;

-- Only expose relationships involving the caller. Empty lists are not
-- truncated by the people search limit.
create function curio.connections(term text, incoming boolean)
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare actor uuid := curio.sync_profile(); search text := lower(trim(coalesce(term,'')));
begin
  if char_length(search) > 80 then raise exception 'search_too_long'; end if;
  return coalesce((
    select jsonb_agg(to_jsonb(person) order by lower(person.name), person.id)
    from (
      select p.id, p.display_name as name, outgoing.followed_id is not null as following,
             inbound.follower_id is not null as follower
      from curio.profiles p
      left join curio.follows outgoing on outgoing.follower_id = actor and outgoing.followed_id = p.id
      left join curio.follows inbound on inbound.followed_id = actor and inbound.follower_id = p.id
      where p.id <> actor and p.auth_user_id is not null
        and (not incoming or inbound.follower_id is not null)
        and ((search = '' and (incoming or outgoing.followed_id is not null))
          or (char_length(search) >= 2 and (position(search in lower(p.display_name)) > 0 or p.id::text = search)))
      order by lower(p.display_name), p.id
      limit case when search <> '' then 50 end
    ) person
  ), '[]'::jsonb);
end;
$$;

create function public.curio_connections(term text, incoming boolean)
returns jsonb language sql security invoker set search_path = ''
as $$ select curio.connections(term,incoming) $$;

create or replace function curio.invitation(target uuid)
returns table (id uuid, prompt text, appearance jsonb, closes_at timestamptz,
               remaining integer, invitation_path text)
language sql stable security definer set search_path = ''
as $$
  select j.id, j.prompt, j.appearance, j.closes_at, 9 - j.member_count, c.invitation_path
  from curio.journals j
  join curio.journal_covers c on j.id = c.journal_id
  where j.id = target and (
    curio.is_member(j.id) or (
      curio.audience_allows(j.visibility, j.creator_id, curio.profile_id()) and statement_timestamp() < j.closes_at
    )
  )
$$;

create or replace function curio.can_read_media(object_name text)
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from curio.journal_covers c
    join curio.journals j on j.id = c.journal_id
    where (c.invitation_path = object_name and (
      curio.is_member(j.id) or (curio.audience_allows(j.visibility, j.creator_id, curio.profile_id()) and statement_timestamp() < j.closes_at)
    )) or (c.member_collage_path = object_name and curio.is_member(j.id))
  ) or exists (
    select 1 from curio.contributions p
    where p.image_path = object_name and curio.is_member(p.journal_id)
  ) or exists (
    select 1 from curio.journal_archives a
    where a.object_path = object_name and a.state = 'ready' and curio.is_member(a.journal_id)
  )
$$;

create or replace function curio.join_journal(target uuid, actor uuid, operation uuid, photo_path text)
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
  if not found or not curio.audience_allows(journal.visibility, journal.creator_id, actor) then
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

create or replace function curio.phone_feed()
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare actor uuid := curio.sync_profile();
begin
  return jsonb_build_object('viewer', actor,
    'followingCount', (select count(*) from curio.follows f join curio.profiles p on p.id = f.followed_id
                       where f.follower_id = actor and p.auth_user_id is not null),
    'followerCount', (select count(*) from curio.follows f join curio.profiles p on p.id = f.follower_id
                      where f.followed_id = actor and p.auth_user_id is not null),
    'entries', coalesce((
    select jsonb_agg(jsonb_build_object(
      'id', j.id, 'audience', j.visibility, 'creator', j.creator_id, 'prompt', j.prompt, 'appearance', j.appearance,
      'closes_at', j.closes_at, 'count', j.member_count, 'member', own.id is not null,
      'following', exists(select 1 from curio.follows f where f.follower_id = actor and f.followed_id = j.creator_id),
      'cover', jsonb_build_object('id', cover.id, 'author_id', cover.author_id,
        'author_label', cover.author_label, 'accepted_at', cover.accepted_at, 'image_path', c.invitation_path)
    ) order by j.published_at desc, j.id desc)
    from curio.journals j
    join curio.journal_covers c on c.journal_id = j.id
    join curio.contributions cover on cover.journal_id = j.id and cover.position = 1
    left join curio.contributions own on own.journal_id = j.id and own.author_id = actor
    where own.id is not null or (curio.audience_allows(j.visibility, j.creator_id, actor) and j.closes_at > statement_timestamp())
  ), '[]'::jsonb));
end;
$$;

create or replace function curio.publish_restricted(operation uuid, question text, theme jsonb, photo text, audience text)
returns uuid language plpgsql security definer set search_path = ''
as $$
declare actor uuid := curio.sync_profile(); journal uuid; receipt curio.operation_receipts%rowtype;
        fingerprint text := sha256(convert_to(jsonb_build_array(question, theme, photo, audience)::text, 'UTF8'))::text;
begin
  if audience is null or audience not in ('followers','mutuals') then raise exception 'invalid_audience'; end if;
  if operation is null or length(trim(question)) not between 1 and 500
    or jsonb_typeof(theme) is distinct from 'object' or pg_column_size(theme) > 16384
  then raise exception 'invalid_invitation'; end if;
  perform pg_advisory_xact_lock(hashtextextended(jsonb_build_array(actor, operation)::text, 0));
  select * into receipt from curio.operation_receipts where actor_id = actor and operation_id = operation;
  if found then
    if receipt.operation_kind <> 'publish' or receipt.request_digest <> fingerprint then
      raise exception 'operation_mismatch';
    end if;
    return (receipt.result ->> 'journal_id')::uuid;
  end if;
  perform curio.require_uploaded_photo(photo);
  journal := curio.publish_journal(actor, trim(question), audience, theme, photo, photo);
  insert into curio.operation_receipts (actor_id, operation_id, operation_kind, request_digest, result)
  values (actor, operation, 'publish', fingerprint, jsonb_build_object('journal_id', journal));
  return journal;
end;
$$;

create function public.curio_publish_restricted(operation uuid, question text, theme jsonb, photo text, audience text)
returns uuid language sql security invoker set search_path = ''
as $$ select curio.publish_restricted(operation,question,theme,photo,audience) $$;

revoke execute on function curio.connections(text,boolean), public.curio_connections(text,boolean),
  curio.publish_restricted(uuid,text,jsonb,text,text), public.curio_publish_restricted(uuid,text,jsonb,text,text)
  from public, anon, authenticated;
grant execute on function curio.connections(text,boolean), public.curio_connections(text,boolean),
  curio.publish_restricted(uuid,text,jsonb,text,text), public.curio_publish_restricted(uuid,text,jsonb,text,text)
  to authenticated;

commit;
