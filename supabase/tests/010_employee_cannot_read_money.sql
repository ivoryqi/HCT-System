-- 010_employee_cannot_read_money.sql
-- An employee token sees no audit rows, cannot write one, and cannot
-- execute an admin function. Run with ON_ERROR_STOP=1.
begin;
set local role authenticated;
set local request.jwt.claims =
  '{"sub":"00000000-0000-0000-0000-00000000000e",
    "user_role":"employee"}';

do $$
declare n bigint;
begin
  select count(*) into n from public.audit_events;
  if n <> 0 then
    raise exception 'FAIL: employee saw % audit rows', n;
  end if;
end $$;

do $$
begin
  begin
    insert into public.audit_events (action, entity_table, entity_id)
    values ('insert', 'x', 'y');
    raise exception 'FAIL: employee inserted an audit row';
  exception when insufficient_privilege then null;
  end;
end $$;

do $$
begin
  begin
    perform public.set_user_role(
      '00000000-0000-0000-0000-00000000000e', 'admin', 'trying');
    raise exception 'FAIL: employee executed set_user_role';
  exception when insufficient_privilege then null;
  end;
end $$;

do $$
declare n bigint;
begin
  -- the employee sees only their own profile row
  select count(*) into n from public.profiles;
  if n <> 1 then
    raise exception 'FAIL: employee saw % profile rows', n;
  end if;
end $$;

rollback;
