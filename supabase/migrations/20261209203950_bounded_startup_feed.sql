begin;

create policy curio_thumbnail_upload on storage.objects for insert to authenticated
with check (bucket_id='curio-media' and name ~ ('^thumb/' || (select auth.uid())::text || '/[a-f0-9-]{36}\.jpg$'));

create policy curio_thumbnail_read on storage.objects for select to authenticated
using (bucket_id='curio-media' and name like 'thumb/%' and curio.can_read_media(substr(name, length('thumb/')+1)));

-- Each group has its own keyset. A refresh keeps already paged-in items current.
create or replace function curio.bounded_feed(seed uuid, section text, after_key text, retained uuid[])
returns jsonb language plpgsql security definer set search_path = '' as $$
declare viewer_id uuid := curio.sync_profile();
begin
  if seed is null or section not in ('home','discovery','archive') then
    raise exception 'invalid_feed';
  end if;
  return (
    with eligible as (
      select j.*, case when own.id is null then 'discovery'
                       when j.closes_at <= statement_timestamp() then 'archive'
                       else 'ongoing' end as shelf
      from curio.journals j
      left join curio.contributions own on own.journal_id=j.id and own.author_id=viewer_id
      where own.id is not null or
        (j.visibility='public' and j.closes_at > statement_timestamp() and j.member_count < 9)
    ), keyed as (
      select e.*, (case when shelf='discovery' then md5(seed::text || id::text)
                       else to_char(closes_at at time zone 'UTC','YYYYMMDDHH24MISSUS') end
                    || id::text) collate "C" as sort_key
      from eligible e where section='home' or shelf=section
    ), ranked as (
      select k.*, row_number() over(partition by shelf order by sort_key desc) as n
      from keyed k where after_key is null or sort_key < after_key collate "C"
    ), cards as (
      select r.*, (select jsonb_agg(jsonb_build_object('id',p.id,'author_id',p.author_id,
        'author_label',p.author_label,'accepted_at',p.accepted_at,'image_path',p.image_path, 'thumbnail_path', thumb.name)
        order by p.position) from curio.contributions p
        left join storage.objects thumb on thumb.bucket_id='curio-media' and thumb.name='thumb/' || p.image_path
        where p.journal_id=r.id
        and (r.shelf <> 'discovery' or p.position=1)) as photos
      from ranked r where shelf='ongoing' or n<=10 or (section='home' and id=any(retained))
    )
    select jsonb_build_object('viewer',viewer_id,'entries',coalesce(jsonb_agg(
      jsonb_build_object('id',id,'creator',creator_id,'prompt',prompt,'appearance',appearance,
      'closes_at',closes_at,'count',member_count,'member',shelf<>'discovery','shelf',shelf,
      'following',exists(select 1 from curio.follows f where f.follower_id=viewer_id and f.followed_id=creator_id),
      'cover',photos->0,'photos',photos,'key',sort_key) order by sort_key desc),'[]'::jsonb),
      'moreDiscovery',exists(select 1 from ranked where shelf='discovery' and n>10 and not(id=any(retained))),
      'moreArchive',exists(select 1 from ranked where shelf='archive' and n>10 and not(id=any(retained))))
    from cards
  );
end;
$$;
create or replace function public.curio_bounded_feed(seed uuid, section text, after_key text, retained uuid[])
returns jsonb language sql security invoker set search_path='' as $$
  select curio.bounded_feed(seed,section,after_key,retained)
$$;
revoke all on function curio.bounded_feed(uuid,text,text,uuid[]), public.curio_bounded_feed(uuid,text,text,uuid[]) from public,anon;
grant execute on function curio.bounded_feed(uuid,text,text,uuid[]), public.curio_bounded_feed(uuid,text,text,uuid[]) to authenticated;
commit;
