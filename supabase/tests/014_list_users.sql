-- 014_list_users.sql
-- The users list is admin only, and it carries the role and the last
-- sign-in in one row.
begin;
set local role authenticated;
set local request.jwt.claims =
  '{"sub":"00000000-0000-0000-0000-00000000000e",
    "user_role":"employee"}';

do $$
declare n bigint;
begin
  select count(*) into n from public.list_users();
  if n <> 0 then
    raise exception 'FAIL: an employee listed % users', n;
  end if;
end $$;

reset role;
set local role authenticated;
set local request.jwt.claims =
  '{"sub":"00000000-0000-0000-0000-00000000000a",
    "user_role":"admin"}';

do $$
declare n bigint; r public.app_role;
begin
  select count(*) into n from public.list_users();
  if n <> 2 then
    raise exception 'FAIL: admin listed % users, expected 2', n;
  end if;

  select role into r from public.list_users()
  where id = '00000000-0000-0000-0000-00000000000e';
  if r <> 'employee' then
    raise exception 'FAIL: employee row has role %', r;
  end if;
end $$;

rollback;
