-- 0008_audit_page.sql
-- One call returns the page and the total that matches the same
-- filters, so the number under the list cannot drift from the list.

create or replace function public.audit_page(
  p_actor        uuid                default null,
  p_action       public.audit_action default null,
  p_entity_table text                default null,
  p_from         timestamptz         default null,
  p_to           timestamptz         default null,
  p_limit        int                 default 50,
  p_offset       int                 default 0
)
returns jsonb
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  with filtered as (
    select e.*
    from public.audit_events e
    where public.is_admin()
      and (p_actor is null or e.actor_id = p_actor)
      and (p_action is null or e.action = p_action)
      and (p_entity_table is null or e.entity_table = p_entity_table)
      and (p_from is null or e.occurred_at >= p_from)
      and (p_to is null or e.occurred_at < p_to)
  ),
  page as (
    select *
    from filtered
    order by occurred_at desc, id desc
    limit least(greatest(coalesce(p_limit, 50), 1), 200)
    offset greatest(coalesce(p_offset, 0), 0)
  )
  select jsonb_build_object(
    'total', (select count(*) from filtered),
    'rows', coalesce(
      (select jsonb_agg(to_jsonb(page) order by occurred_at desc, id desc)
       from page),
      '[]'::jsonb)
  );
$$;

revoke execute on function public.audit_page(
  uuid, public.audit_action, text, timestamptz, timestamptz, int, int)
  from public, anon;
grant execute on function public.audit_page(
  uuid, public.audit_action, text, timestamptz, timestamptz, int, int)
  to authenticated;
