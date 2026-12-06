begin;

create function curio.following_directory(term text)
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare
  actor uuid := curio.sync_profile();
  search text := lower(trim(coalesce(term, '')));
begin
  if char_length(search) > 80 then raise exception 'search_too_long'; end if;
  return coalesce((
    select jsonb_agg(to_jsonb(match) order by lower(match.name), match.id)
    from (
      select p.id, p.display_name as name, f.followed_id is not null as following
      from curio.profiles p
      left join curio.follows f on f.follower_id = actor and f.followed_id = p.id
      where p.id <> actor and p.auth_user_id is not null
        and (
          (search = '' and f.followed_id is not null)
          or (char_length(search) >= 2 and (position(search in lower(p.display_name)) > 0 or p.id::text = search))
        )
      order by lower(p.display_name), p.id
      limit 50
    ) match
  ), '[]'::jsonb);
end;
$$;

create function curio.set_following(target uuid, enabled boolean)
returns boolean language plpgsql security definer set search_path = ''
as $$
declare actor uuid := curio.sync_profile();
begin
  if target = actor or not exists (
    select 1 from curio.profiles where id = target and auth_user_id is not null
  ) then raise exception 'invalid_follow_target'; end if;
  if enabled then
    insert into curio.follows(follower_id, followed_id) values (actor, target)
    on conflict do nothing;
  else
    delete from curio.follows where follower_id = actor and followed_id = target;
  end if;
  return enabled;
end;
$$;

create function public.curio_following_directory(term text)
returns jsonb language sql security invoker set search_path = ''
as $$ select curio.following_directory(term) $$;

create function public.curio_set_following(target uuid, enabled boolean)
returns boolean language sql security invoker set search_path = ''
as $$ select curio.set_following(target, enabled) $$;

revoke execute on function curio.following_directory(text), curio.set_following(uuid, boolean),
  public.curio_following_directory(text), public.curio_set_following(uuid, boolean)
from public, anon, authenticated;
grant execute on function curio.following_directory(text), curio.set_following(uuid, boolean),
  public.curio_following_directory(text), public.curio_set_following(uuid, boolean)
to authenticated;

commit;
