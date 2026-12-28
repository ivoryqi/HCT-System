-- 0007_list_users.sql
-- The users screen needs role, status and last sign-in in one row.
-- auth.users is not exposed through the API, so the join happens in one
-- security definer function that refuses anyone who is not an admin.

create or replace function public.list_users()
returns table (
  id               uuid,
  full_name        text,
  phone            text,
  role             public.app_role,
  is_active        boolean,
  last_sign_in_at  timestamptz,
  created_at       timestamptz
)
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select p.id,
         p.full_name,
         p.phone,
         r.role,
         p.is_active,
         u.last_sign_in_at,
         p.created_at
  from public.profiles p
  left join public.user_roles r on r.user_id = p.id
  left join auth.users u on u.id = p.id
  where public.is_admin()
  order by p.full_name;
$$;

revoke execute on function public.list_users() from public, anon;
grant execute on function public.list_users() to authenticated;
