-- 0004_audit.sql
-- The audit row is written by a trigger, not by the application.

create or replace function public.audit_row()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_actor  uuid := auth.uid();
  v_role   public.app_role;
  v_action public.audit_action;
  v_reason text := nullif(current_setting('hct.reason', true), '');
  v_row    jsonb;
  v_id     text;
begin
  if v_actor is not null then
    select role into v_role
    from public.user_roles where user_id = v_actor;
  end if;

  if tg_op = 'INSERT' then
    v_row := to_jsonb(new);
  elsif tg_op = 'UPDATE' then
    v_row := to_jsonb(new);
  end if;

  -- user_roles and user_preferences are keyed by user_id, the rest by id
  v_id := coalesce(v_row ->> 'id', v_row ->> 'user_id');

  if tg_op = 'INSERT' then
    v_action := 'insert';
    insert into public.audit_events (
      actor_id, actor_role, action, entity_table, entity_id, after, reason
    ) values (
      v_actor, v_role, v_action, tg_table_name, v_id, v_row, v_reason
    );
  elsif tg_op = 'UPDATE' then
    v_action := case
      when tg_table_name = 'user_roles' then 'role_change'::public.audit_action
      when (to_jsonb(old) ->> 'archived_at') is null
       and (to_jsonb(new) ->> 'archived_at') is not null
        then 'archive'::public.audit_action
      else 'update'::public.audit_action
    end;
    insert into public.audit_events (
      actor_id, actor_role, action, entity_table, entity_id,
      before, after, reason
    ) values (
      v_actor, v_role, v_action, tg_table_name, v_id,
      to_jsonb(old), v_row, v_reason
    );
  end if;

  return null;
end $$;

-- user_preferences is deliberately not audited: a theme toggle is not
-- a record, and logging it would bury the ones that are.

create trigger profiles_audit
  after insert or update on public.profiles
  for each row execute function public.audit_row();

create trigger user_roles_audit
  after insert or update on public.user_roles
  for each row execute function public.audit_row();

create trigger app_settings_audit
  after update on public.app_settings
  for each row execute function public.audit_row();

-- append only, for every role that reaches the API
create or replace function public.audit_is_append_only()
returns trigger
language plpgsql
as $$
begin
  raise exception 'audit_events is append-only'
    using errcode = '42501';
end $$;

create trigger audit_events_no_update
  before update or delete on public.audit_events
  for each row execute function public.audit_is_append_only();

-- a profile and a preferences row for every auth user, whoever creates it
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
  insert into public.profiles (id, full_name, phone)
  values (
    new.id,
    coalesce(
      new.raw_user_meta_data ->> 'full_name',
      split_part(new.email, '@', 1)
    ),
    new.raw_user_meta_data ->> 'phone'
  )
  on conflict (id) do nothing;

  insert into public.user_preferences (user_id)
  values (new.id)
  on conflict (user_id) do nothing;

  return new;
end $$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();
