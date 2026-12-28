-- 012_audit_is_append_only.sql
-- Two locks: the revoked privileges, and the trigger behind them. This
-- file tests both, so a privilege granted by accident still cannot
-- rewrite history.
begin;

-- a real audit row, written as the owner so the trigger fires
update public.app_settings set swap_limit = 3;

do $$
declare n bigint;
begin
  select count(*) into n from public.audit_events;
  if n < 1 then
    raise exception 'FAIL: no audit row to test against';
  end if;
end $$;

-- lock one: the grant, tested as an admin
set local role authenticated;
set local request.jwt.claims =
  '{"sub":"00000000-0000-0000-0000-00000000000a",
    "user_role":"admin"}';

do $$
begin
  begin
    update public.audit_events set reason = 'edited';
    raise exception 'FAIL: an admin updated an audit row';
  exception when insufficient_privilege then null;
  end;
end $$;

do $$
begin
  begin
    delete from public.audit_events;
    raise exception 'FAIL: an admin deleted audit rows';
  exception when insufficient_privilege then null;
  end;
end $$;

-- lock two: the trigger, tested as the table owner who has every grant
reset role;

do $$
begin
  begin
    update public.audit_events set reason = 'edited';
    raise exception 'FAIL: the trigger let an update through';
  exception when insufficient_privilege then null;
  end;
end $$;

do $$
begin
  begin
    delete from public.audit_events;
    raise exception 'FAIL: the trigger let a delete through';
  exception when insufficient_privilege then null;
  end;
end $$;

rollback;
