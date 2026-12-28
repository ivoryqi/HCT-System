-- 0003_grants_and_policies.sql
-- Grants first, policies second. Neither is enough alone.

alter table public.profiles          enable row level security;
alter table public.user_roles        enable row level security;
alter table public.app_settings      enable row level security;
alter table public.user_preferences  enable row level security;
alter table public.audit_events      enable row level security;

grant usage on schema public to anon, authenticated;

revoke all on public.profiles, public.user_roles,
  public.app_settings, public.user_preferences,
  public.audit_events
  from anon;

revoke insert, update, delete on public.profiles,
  public.user_roles, public.app_settings,
  public.user_preferences, public.audit_events
  from authenticated;

grant select on public.profiles, public.user_roles,
  public.app_settings, public.user_preferences,
  public.audit_events
  to authenticated;

-- The one column-level update: an admin may edit these three fields
-- and nothing else. The id and the timestamps cannot be rewritten.
grant update (full_name, phone, is_active)
  on public.profiles to authenticated;

-- profiles: your own row, or everything if you are admin
create policy profiles_select on public.profiles
  for select to authenticated
  using (id = (select auth.uid()) or public.is_admin());

create policy profiles_admin_update on public.profiles
  for update to authenticated
  using (public.is_admin())
  with check (public.is_admin());

-- user_roles: your own role, so the app knows what to draw
create policy user_roles_select on public.user_roles
  for select to authenticated
  using (user_id = (select auth.uid()) or public.is_admin());

-- the auth hook reads as supabase_auth_admin
create policy user_roles_auth_admin on public.user_roles
  for select to supabase_auth_admin using (true);

create policy profiles_auth_admin on public.profiles
  for select to supabase_auth_admin using (true);

-- settings: readable by everyone signed in, written by nobody
create policy app_settings_select on public.app_settings
  for select to authenticated using (true);

-- preferences: your own row, and only your own
create policy user_preferences_select on public.user_preferences
  for select to authenticated
  using (user_id = (select auth.uid()));

-- the audit log: admin only
create policy audit_events_admin on public.audit_events
  for select to authenticated using (public.is_admin());
