-- 013_theme_preference.sql
-- Your own preference or nothing, and no write that skips the function.
begin;
set local role authenticated;
set local request.jwt.claims =
  '{"sub":"00000000-0000-0000-0000-00000000000e",
    "user_role":"employee"}';

do $$
declare n bigint;
begin
  select count(*) into n
  from public.user_preferences
  where user_id <> auth.uid();
  if n <> 0 then
    raise exception 'FAIL: saw % rows belonging to another account', n;
  end if;
end $$;

do $$
begin
  begin
    update public.user_preferences set theme_mode = 'dark'
    where user_id = auth.uid();
    raise exception 'FAIL: a client wrote the table directly';
  exception when insufficient_privilege then null;
  end;
end $$;

select public.set_theme_mode('dark');

do $$
declare m text;
begin
  select theme_mode into m
  from public.user_preferences where user_id = auth.uid();
  if m <> 'dark' then
    raise exception 'FAIL: theme mode is %', m;
  end if;
end $$;

do $$
begin
  begin
    perform public.set_theme_mode('sepia');
    raise exception 'FAIL: an unknown mode was accepted';
  exception when invalid_parameter_value then null;
  end;
end $$;

rollback;
