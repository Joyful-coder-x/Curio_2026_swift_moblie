-- Run against the local Supabase database after the account profile migration.
begin;
insert into auth.users(id, email) values
 ('c0000000-0000-4000-8000-000000000031', 'curio-profile-a@example.test'),
 ('c0000000-0000-4000-8000-000000000032', 'curio-profile-b@example.test');

set local role authenticated;
set local request.jwt.claim.sub = 'c0000000-0000-4000-8000-000000000031';
do $$ begin
  if public.curio_account_profile()->>'name' is null then raise exception 'first profile missing'; end if;
  perform public.curio_update_account_profile('  A tester  ', '/9j/4A==', true);
  if public.curio_account_profile()->>'name' is distinct from 'A tester' then raise exception 'name not saved'; end if;
  begin
    perform public.curio_update_account_profile('A tester', 'invalid', true);
    raise exception 'invalid avatar accepted';
  exception when check_violation then null;
  end;
  if public.curio_update_account_profile('Name only', null, false)->>'avatar' is distinct from '/9j/4A==' then
    raise exception 'name edit removed avatar';
  end if;
end $$;

set local request.jwt.claim.sub = 'c0000000-0000-4000-8000-000000000032';
do $$ begin
  if public.curio_account_profile()->>'name' = 'Name only'
     or public.curio_account_profile()->>'avatar' is not null then raise exception 'another profile was exposed'; end if;
  perform public.curio_update_account_profile('Second tester', null, true);
end $$;

set local request.jwt.claim.sub = 'c0000000-0000-4000-8000-000000000031';
do $$ begin
  if public.curio_account_profile()->>'name' is distinct from 'Name only' then raise exception 'another profile was modified'; end if;
  if public.curio_update_account_profile('Name only', null, true)->>'avatar' is not null then raise exception 'avatar not cleared'; end if;
end $$;

reset role;
do $$ begin
  if has_function_privilege('anon', 'public.curio_account_profile()', 'execute')
    or has_function_privilege('anon', 'public.curio_update_account_profile(text,text,boolean)', 'execute') then
    raise exception 'public profile RPC access';
  end if;
end $$;
rollback;
