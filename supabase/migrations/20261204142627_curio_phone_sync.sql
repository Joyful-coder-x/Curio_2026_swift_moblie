begin;

update storage.buckets
set file_size_limit = 5242880, allowed_mime_types = array['image/jpeg']
where id = 'curio-media';

create policy curio_photo_upload on storage.objects
for insert to authenticated
with check (
  bucket_id = 'curio-media'
  and name ~ ('^' || (select auth.uid())::text || '/[a-f0-9-]{36}\.jpg$')
);

create function curio.sync_profile()
returns uuid language plpgsql security definer set search_path = ''
as $$
declare identity uuid := auth.uid(); profile uuid;
begin
  if identity is null then raise exception 'login_required'; end if;
  insert into curio.profiles (auth_user_id, display_name)
  values (identity, 'tester-' || left(identity::text, 8))
  on conflict (auth_user_id) do nothing;
  select id into profile from curio.profiles where auth_user_id = identity;
  return profile;
end;
$$;

create function curio.require_uploaded_photo(photo_path text)
returns void language plpgsql security definer set search_path = ''
as $$
begin
  if not exists (
    select 1 from storage.objects where bucket_id = 'curio-media' and name = photo_path
    and owner_id = auth.uid()::text
    and name ~ ('^' || auth.uid()::text || '/[a-f0-9-]{36}\.jpg$')
  ) then raise exception 'photo_upload_required'; end if;
end;
$$;

create function curio.phone_publish(operation uuid, question text, theme jsonb, photo text)
returns uuid language plpgsql security definer set search_path = ''
as $$
declare actor uuid := curio.sync_profile(); journal uuid; receipt curio.operation_receipts%rowtype;
        fingerprint text := sha256(convert_to(jsonb_build_array(question, theme, photo)::text, 'UTF8'))::text;
begin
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
  journal := curio.publish_journal(actor, trim(question), 'public', theme, photo, photo);
  insert into curio.operation_receipts (actor_id, operation_id, operation_kind, request_digest, result)
  values (actor, operation, 'publish', fingerprint, jsonb_build_object('journal_id', journal));
  return journal;
end;
$$;

create function curio.phone_join(target uuid, operation uuid, photo text)
returns uuid language plpgsql security definer set search_path = ''
as $$
begin
  if operation is null then raise exception 'operation_required'; end if;
  perform curio.require_uploaded_photo(photo);
  return curio.join_journal(target, curio.sync_profile(), operation, photo);
end;
$$;

create function curio.phone_feed()
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare actor uuid := curio.sync_profile();
begin
  return jsonb_build_object('viewer', actor, 'entries', coalesce((
    select jsonb_agg(jsonb_build_object(
      'id', j.id, 'creator', j.creator_id, 'prompt', j.prompt, 'appearance', j.appearance,
      'closes_at', j.closes_at, 'count', j.member_count, 'member', own.id is not null,
      'following', exists(select 1 from curio.follows f where f.follower_id = actor and f.followed_id = j.creator_id),
      'cover', jsonb_build_object('id', cover.id, 'author_id', cover.author_id,
        'author_label', cover.author_label, 'accepted_at', cover.accepted_at, 'image_path', c.invitation_path)
    ) order by j.published_at desc, j.id desc)
    from curio.journals j
    join curio.journal_covers c on c.journal_id = j.id
    join curio.contributions cover on cover.journal_id = j.id and cover.position = 1
    left join curio.contributions own on own.journal_id = j.id and own.author_id = actor
    where own.id is not null or (j.visibility = 'public' and j.closes_at > statement_timestamp())
  ), '[]'::jsonb));
end;
$$;

create function curio.phone_edit(
  target uuid, element uuid, anchor uuid, element_kind text,
  expected integer, mark jsonb, action text
)
returns integer language plpgsql security definer set search_path = ''
as $$
declare actor uuid := curio.profile_id(); current_mark curio.canvas_elements%rowtype;
        cutoff timestamptz; position bigint; next_revision integer;
begin
  select closes_at into cutoff from curio.journals where id = target for update;
  if not found or clock_timestamp() >= cutoff then raise exception 'journal_closed'; end if;
  if not curio.is_member(target) then raise exception 'membership_required'; end if;
  if action is null or action not in ('save', 'delete', 'front', 'back')
    or expected is null or expected < 0
  then raise exception 'invalid_edit'; end if;
  select * into current_mark from curio.canvas_elements where id = element;
  if found and (current_mark.journal_id <> target or current_mark.author_id <> actor
    or current_mark.deleted_at is not null) then raise exception 'element_unavailable'; end if;
  if coalesce(current_mark.revision, 0) <> expected then raise exception 'revision_conflict'; end if;

  if action = 'delete' then
    if expected = 0 or current_mark.kind = 'photo_presentation' then raise exception 'element_unavailable'; end if;
    update curio.canvas_elements set revision = revision + 1, deleted_at = clock_timestamp()
    where id = element returning revision into next_revision;
    return next_revision;
  end if;

  if action = 'save' or expected = 0 then
    if jsonb_typeof(mark) is distinct from 'object' or pg_column_size(mark) > 1048576
      or (mark->>'id')::uuid is distinct from element or (mark->>'author')::uuid is distinct from actor
      or not exists (select 1 from curio.contributions p where p.journal_id = target and p.id = anchor
        and p.author_id = (mark->>'photoOwner')::uuid)
    then raise exception 'invalid_element'; end if;
  end if;

  position := current_mark.layer_order;
  if action = 'back' then
    select least(coalesce(min(layer_order), 0), 0) - 1024 into position
    from curio.canvas_elements where journal_id = target and deleted_at is null;
  elsif action = 'front' or position is null then
    select greatest(coalesce(max(layer_order), 0), 0) + 1024 into position
    from curio.canvas_elements where journal_id = target and deleted_at is null;
  end if;
  if expected = 0 then
    insert into curio.canvas_elements (id, journal_id, author_id, kind, anchor_contribution_id, layer_order, payload)
    values (element, target, actor, element_kind, anchor, position, mark)
    returning revision into next_revision;
  else
    update curio.canvas_elements
    set revision = revision + 1, layer_order = position,
        payload = case when action = 'save' then mark else payload end
    where id = element returning revision into next_revision;
  end if;
  update curio.journals set activity_at = clock_timestamp() where id = target;
  return next_revision;
end;
$$;

create function public.curio_phone_feed() returns jsonb
language sql security invoker set search_path = '' as $$ select curio.phone_feed() $$;
create function public.curio_phone_publish(operation uuid, question text, theme jsonb, photo text) returns uuid
language sql security invoker set search_path = '' as $$ select curio.phone_publish(operation, question, theme, photo) $$;
create function public.curio_phone_join(target uuid, operation uuid, photo text) returns uuid
language sql security invoker set search_path = '' as $$ select curio.phone_join(target, operation, photo) $$;
create function public.curio_phone_edit(target uuid, element uuid, anchor uuid, element_kind text,
  expected integer, mark jsonb, action text) returns integer
language sql security invoker set search_path = '' as $$
  select curio.phone_edit(target, element, anchor, element_kind, expected, mark, action)
$$;

revoke execute on function curio.sync_profile(), curio.require_uploaded_photo(text),
  curio.phone_feed(), curio.phone_publish(uuid,text,jsonb,text), curio.phone_join(uuid,uuid,text),
  curio.phone_edit(uuid,uuid,uuid,text,integer,jsonb,text),
  public.curio_phone_feed(), public.curio_phone_publish(uuid,text,jsonb,text),
  public.curio_phone_join(uuid,uuid,text), public.curio_phone_edit(uuid,uuid,uuid,text,integer,jsonb,text)
from public, anon, authenticated;
grant execute on function curio.phone_feed(), curio.phone_publish(uuid,text,jsonb,text),
  curio.phone_join(uuid,uuid,text), curio.phone_edit(uuid,uuid,uuid,text,integer,jsonb,text),
  public.curio_phone_feed(), public.curio_phone_publish(uuid,text,jsonb,text),
  public.curio_phone_join(uuid,uuid,text), public.curio_phone_edit(uuid,uuid,uuid,text,integer,jsonb,text)
to authenticated;
commit;
