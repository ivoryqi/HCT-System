-- 0002_role_claim.sql
-- The role reaches the database as a token claim, never as a table read.

create or replace function public.is_admin()
returns boolean
language sql
stable
set search_path = public, pg_temp
as $$
  select coalesce(
    nullif(current_setting('request.jwt.claims', true), '')::jsonb
      ->> 'user_role',
    ''
  ) = 'admin';
$$;

create or replace function public.is_employee()
returns boolean
language sql
stable
set search_path = public, pg_temp
as $$
  select coalesce(
    nullif(current_setting('request.jwt.claims', true), '')::jsonb
      ->> 'user_role',
    ''
  ) = 'employee';
$$;

-- Runs inside GoTrue before the token is signed. No role, or an
-- inactive profile, means the event goes back untouched: the user is
-- signed in and every policy says no.
create or replace function public.custom_access_token_hook(event jsonb)
returns jsonb
language plpgsql
stable
set search_path = public, pg_temp
as $$
declare
  v_user   uuid := (event ->> 'user_id')::uuid;
  v_role   public.app_role;
  v_active boolean;
begin
  select p.is_active, r.role
    into v_active, v_role
  from public.profiles p
  left join public.user_roles r on r.user_id = p.id
  where p.id = v_user;

  if v_active is not true or v_role is null then
    return event;
  end if;

  return jsonb_set(
    event,
    '{claims,user_role}',
    to_jsonb(v_role::text),
    true
  );
end $$;

grant usage on schema public to supabase_auth_admin;
grant select on public.profiles, public.user_roles
  to supabase_auth_admin;
grant execute on function public.custom_access_token_hook(jsonb)
  to supabase_auth_admin;
revoke execute on function public.custom_access_token_hook(jsonb)
  from public, anon, authenticated;
