-- 011_admin_can_read_audit.sql
-- An admin reads the log, and a role change writes exactly one row
-- with the old role, the new role and the reason.
begin;
set local role authenticated;
set local request.jwt.claims =
  '{"sub":"00000000-0000-0000-0000-00000000000a",
    "user_role":"admin"}';

do $$
declare n bigint;
begin
  select count(*) into n from public.audit_events;
  if n < 1 then
    raise exception 'FAIL: admin saw no audit rows';
  end if;
end $$;

select public.set_user_role(
  '00000000-0000-0000-0000-00000000000e', 'employee', 'تثبيت الصلاحية');

do $$
declare
  v_count  int;
  v_reason text;
  v_after  jsonb;
begin
  select count(*) into v_count
  from public.audit_events
  where action = 'role_change' and entity_table = 'user_roles';

  if v_count <> 1 then
    raise exception 'FAIL: expected 1 role_change row, got %', v_count;
  end if;

  select reason, after into v_reason, v_after
  from public.audit_events
  where action = 'role_change'
  order by id desc limit 1;

  if v_reason is null or length(btrim(v_reason)) < 3 then
    raise exception 'FAIL: role_change row has no reason';
  end if;

  if v_after ->> 'role' <> 'employee' then
    raise exception 'FAIL: role_change row records %', v_after ->> 'role';
  end if;

  if v_after ->> 'user_id' <> '00000000-0000-0000-0000-00000000000e' then
    raise exception 'FAIL: role_change row has the wrong entity id';
  end if;
end $$;

do $$
begin
  begin
    perform public.set_user_role(
      '00000000-0000-0000-0000-00000000000e', 'admin', '');
    raise exception 'FAIL: an empty reason was accepted';
  exception when invalid_parameter_value then null;
  end;
end $$;

rollback;
