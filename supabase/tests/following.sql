-- Run after the following migration against the disposable local database.
begin;

insert into auth.users(id, email) values
  ('c0000000-0000-4000-8000-000000000011', 'curio-follow-a@example.test'),
  ('c0000000-0000-4000-8000-000000000012', 'curio-follow-b@example.test');
insert into curio.profiles(id, auth_user_id, display_name) values
  ('c0000000-0000-4000-8000-000000000021', 'c0000000-0000-4000-8000-000000000011', 'Curio first fixture'),
  ('c0000000-0000-4000-8000-000000000022', 'c0000000-0000-4000-8000-000000000012', 'Curio second fixture');

set local role authenticated;
set local request.jwt.claim.sub = 'c0000000-0000-4000-8000-000000000011';
do $$
declare
  result jsonb;
  target uuid := 'c0000000-0000-4000-8000-000000000022';
begin
  result := public.curio_following_directory('SECOND FIXTURE');
  if jsonb_array_length(result) <> 1 or result->0->>'id' <> target::text
     or result->0->>'following' <> 'false' then
    raise exception 'name search failed';
  end if;
  if public.curio_following_directory(target::text)->0->>'name' is distinct from 'Curio second fixture' then
    raise exception 'profile ID search failed';
  end if;
  perform public.curio_set_following(target, true);
  perform public.curio_set_following(target, true);
  if public.curio_following_directory('')->0->>'id' is distinct from target::text then
    raise exception 'follow did not persist';
  end if;
  begin
    perform public.curio_set_following('c0000000-0000-4000-8000-000000000021', true);
    raise exception 'self follow succeeded';
  exception when raise_exception then
    if sqlerrm <> 'invalid_follow_target' then raise; end if;
  end;
end;
$$;

set local request.jwt.claim.sub = 'c0000000-0000-4000-8000-000000000012';
do $$ begin
  if public.curio_following_directory('') <> '[]'::jsonb then
    raise exception 'another account can see the first account’s following list';
  end if;
end $$;

set local request.jwt.claim.sub = 'c0000000-0000-4000-8000-000000000011';
do $$ begin
  perform public.curio_set_following('c0000000-0000-4000-8000-000000000022', false);
  if public.curio_following_directory('') <> '[]'::jsonb then raise exception 'unfollow failed'; end if;
end $$;

reset role;
do $$ begin
  if has_function_privilege('anon', 'public.curio_following_directory(text)', 'execute')
    or has_function_privilege('anon', 'public.curio_set_following(uuid,boolean)', 'execute') then
    raise exception 'anon has following access';
  end if;
end $$;

rollback;
