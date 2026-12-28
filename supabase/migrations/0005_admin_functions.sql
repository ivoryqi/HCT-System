-- 0005_admin_functions.sql
-- Security definer is the only place a caller writes a table it cannot
-- select. Each function is short and checks who is calling first.

create or replace function public.set_user_role(
  p_user_id uuid,
  p_role    public.app_role,
  p_reason  text
) returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
  if not public.is_admin() then
    raise exception 'not allowed' using errcode = '42501';
  end if;

  if p_reason is null or length(btrim(p_reason)) < 3 then
    raise exception 'a reason of at least 3 characters is required'
      using errcode = '22023';
  end if;

  perform set_config('hct.reason', btrim(p_reason), true);

  insert into public.user_roles (user_id, role, granted_by)
  values (p_user_id, p_role, auth.uid())
  on conflict (user_id) do update
    set role = excluded.role,
        granted_by = excluded.granted_by,
        updated_at = now();
end $$;

create or replace function public.update_settings(
  p_swap_limit          int,
  p_warranty_alert_days int,
  p_document_alert_days int,
  p_reason              text
) returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
  if not public.is_admin() then
    raise exception 'not allowed' using errcode = '42501';
  end if;

  if p_reason is null or length(btrim(p_reason)) < 3 then
    raise exception 'a reason of at least 3 characters is required'
      using errcode = '22023';
  end if;

  perform set_config('hct.reason', btrim(p_reason), true);

  update public.app_settings
  set swap_limit = p_swap_limit,
      warranty_alert_days = p_warranty_alert_days,
      document_alert_days = p_document_alert_days,
      updated_at = now(),
      updated_by = auth.uid()
  where id;
end $$;

-- the caller's own display preference, and nobody else's
create or replace function public.set_theme_mode(p_mode text)
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
  if auth.uid() is null then
    raise exception 'not allowed' using errcode = '42501';
  end if;

  if p_mode not in ('light', 'dark', 'system') then
    raise exception 'unknown theme mode: %', p_mode
      using errcode = '22023';
  end if;

  insert into public.user_preferences (user_id, theme_mode)
  values (auth.uid(), p_mode)
  on conflict (user_id) do update
    set theme_mode = excluded.theme_mode,
        updated_at = now();
end $$;

revoke execute on function public.set_user_role(
  uuid, public.app_role, text) from public, anon;
revoke execute on function public.update_settings(
  int, int, int, text) from public, anon;
revoke execute on function public.set_theme_mode(text)
  from public, anon;

grant execute on function public.set_user_role(
  uuid, public.app_role, text) to authenticated;
grant execute on function public.update_settings(
  int, int, int, text) to authenticated;
grant execute on function public.set_theme_mode(text)
  to authenticated;
