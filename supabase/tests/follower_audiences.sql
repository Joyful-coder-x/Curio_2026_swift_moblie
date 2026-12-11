-- Disposable local cluster only. Keep fixture changes inside this transaction.
begin;
do $$
declare
  ids uuid[] := '{}'; actors uuid[] := '{}'; paths text[] := '{}';
  j uuid; m uuid; op uuid := gen_random_uuid(); data jsonb; identity uuid; actor uuid;
begin
  for i in 1..54 loop
    identity := gen_random_uuid();
    insert into auth.users(id) values(identity);
    insert into curio.profiles(auth_user_id,display_name) values(identity,'person '||i) returning id into actor;
    ids := array_append(ids,identity);
    actors := array_append(actors,actor);
    paths := array_append(paths,identity::text||'/'||gen_random_uuid()::text||'.jpg');
    insert into storage.objects(bucket_id,name,owner_id) values ('curio-media', paths[i],identity::text);
  end loop;
  perform set_config('test.ids',ids::text,true);
  perform set_config('test.actors',actors::text,true);
  perform set_config('test.paths',paths::text,true);
end $$;

set local role authenticated;
do $$
declare
  ids uuid[] := current_setting('test.ids')::uuid[];
  actors uuid[] := current_setting('test.actors')::uuid[];
  paths text[] := current_setting('test.paths')::text[];
  j uuid; m uuid; op uuid := gen_random_uuid(); data jsonb;
begin
  perform set_config('request.jwt.claim.sub',ids[1]::text,true);
  j := public.curio_publish_restricted(op,'circle','{}',paths[1],'followers');
  assert j = public.curio_publish_restricted(op,'circle','{}',paths[1],'followers');
  begin
    perform public.curio_publish_restricted(op,'circle','{}',paths[1],'mutuals');
    raise exception 'changed audience on retry';
  exception when raise_exception then if sqlerrm <> 'operation_mismatch' then raise; end if; end;
  perform set_config('request.jwt.claim.sub',ids[2]::text,true);
  m := public.curio_publish_restricted(gen_random_uuid(),'both','{}',paths[2],'mutuals');
  perform set_config('request.jwt.claim.sub',ids[3]::text,true);
  assert not exists(select from public.curio_invitation(j));
  assert not curio.can_read_media(paths[1]);
  assert jsonb_array_length(public.curio_phone_feed()->'entries') = 0;
  begin
    perform public.curio_phone_join(j,gen_random_uuid(),paths[3]);
    raise exception 'stranger joined';
  exception when raise_exception then if sqlerrm <> 'invitation_unavailable' then raise; end if; end;
  perform public.curio_set_following(actors[1],true);
  perform public.curio_set_following(actors[2],true);
  assert curio.can_read_media(paths[1]) and not curio.can_read_media(paths[2]);
  assert public.curio_journal_interior(j) is null;
  assert jsonb_array_length(public.curio_phone_feed()->'entries') = 1;
  assert exists(select from public.curio_invitation(j));
  assert not exists(select from public.curio_invitation(m));
  perform set_config('request.jwt.claim.sub',ids[2]::text,true);
  data := public.curio_connections('',true);
  assert jsonb_array_length(data) = 1 and data->0->>'following' = 'false' and data->0->>'follower' = 'true';
  perform public.curio_set_following(actors[3],true);
  assert public.curio_connections('person 3',true)->0->>'following' = 'true';
  perform set_config('request.jwt.claim.sub',ids[3]::text,true);
  assert curio.can_read_media(paths[2]) and exists(select from public.curio_invitation(m));
  perform public.curio_phone_join(m,gen_random_uuid(),paths[3]);
  perform public.curio_set_following(actors[2],false);
  perform public.curio_set_following(actors[1],false);
  assert not curio.can_read_media(paths[1]);
  assert public.curio_journal_interior(m) is not null and curio.can_read_media(paths[2]);
  assert jsonb_array_length(public.curio_phone_feed()->'entries') = 1;
  for i in 2..54 loop
    perform set_config('request.jwt.claim.sub',ids[i]::text,true);
    perform public.curio_set_following(actors[1],true);
  end loop;
  perform set_config('request.jwt.claim.sub',ids[1]::text,true);
  assert jsonb_array_length(public.curio_connections('',true)) = 53;
  assert public.curio_phone_feed()->>'followerCount' = '53';
  assert public.curio_phone_feed()->>'followingCount' = '0';
  assert not has_function_privilege('anon','public.curio_connections(text,boolean)','execute');
  assert not has_function_privilege('anon','public.curio_publish_restricted(uuid,text,jsonb,text,text)','execute');
end $$;
rollback;
