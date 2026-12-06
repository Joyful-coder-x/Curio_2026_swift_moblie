begin;

alter table curio.profiles add column avatar_jpeg text
  check (char_length(avatar_jpeg) <= 65536 and avatar_jpeg ~ '^/9j/[A-Za-z0-9+/]*={0,2}$');

create function curio.account_profile()
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare actor uuid := curio.sync_profile();
begin
  return (select jsonb_build_object('name', p.display_name, 'avatar', p.avatar_jpeg)
          from curio.profiles p where p.id = actor);
end;
$$;

create function curio.update_account_profile(username text, avatar text, replace_avatar boolean)
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare actor uuid := curio.sync_profile(); result jsonb;
begin
  if username is null or char_length(trim(username)) not between 1 and 40 then
    raise exception 'invalid_display_name';
  end if;
  update curio.profiles p
    set display_name = trim(username),
        avatar_jpeg = case when replace_avatar then avatar else p.avatar_jpeg end
    where p.id = actor
    returning jsonb_build_object('name', p.display_name, 'avatar', p.avatar_jpeg) into result;
  return result;
end;
$$;

create function public.curio_account_profile() returns jsonb
language sql security invoker set search_path = ''
as $$ select curio.account_profile() $$;
create function public.curio_update_account_profile(username text, avatar text, replace_avatar boolean)
returns jsonb language sql security invoker set search_path = ''
as $$ select curio.update_account_profile(username, avatar, replace_avatar) $$;

revoke execute on function curio.account_profile(), curio.update_account_profile(text,text,boolean),
  public.curio_account_profile(), public.curio_update_account_profile(text,text,boolean)
from public, anon, authenticated;
grant execute on function curio.account_profile(), curio.update_account_profile(text,text,boolean),
  public.curio_account_profile(), public.curio_update_account_profile(text,text,boolean)
to authenticated;

commit;
