-- 015_audit_page.sql
-- The page and the total come from one call, and the total follows the
-- filters. An employee gets an empty page, not an error.
begin;

-- two audit rows to filter over
update public.app_settings set swap_limit = 3;
update public.app_settings set swap_limit = 4;

set local role authenticated;
set local request.jwt.claims =
  '{"sub":"00000000-0000-0000-0000-00000000000e",
    "user_role":"employee"}';

do $$
declare r jsonb;
begin
  r := public.audit_page();
  if (r ->> 'total')::int <> 0 then
    raise exception 'FAIL: an employee saw a total of %', r ->> 'total';
  end if;
  if jsonb_array_length(r -> 'rows') <> 0 then
    raise exception 'FAIL: an employee saw rows';
  end if;
end $$;

reset role;
set local role authenticated;
set local request.jwt.claims =
  '{"sub":"00000000-0000-0000-0000-00000000000a",
    "user_role":"admin"}';

do $$
declare
  r       jsonb;
  all_n   int;
  filt_n  int;
  page_n  int;
begin
  r := public.audit_page(p_limit => 100);
  all_n := (r ->> 'total')::int;
  if all_n < 2 then
    raise exception 'FAIL: admin total is %', all_n;
  end if;

  -- the filter narrows the total as well as the page
  r := public.audit_page(p_entity_table => 'app_settings');
  filt_n := (r ->> 'total')::int;
  if filt_n <> 2 then
    raise exception 'FAIL: filtered total is %, expected 2', filt_n;
  end if;

  -- the page respects the limit, the total does not
  r := public.audit_page(p_limit => 1);
  page_n := jsonb_array_length(r -> 'rows');
  if page_n <> 1 then
    raise exception 'FAIL: page returned % rows', page_n;
  end if;
  if (r ->> 'total')::int <> all_n then
    raise exception 'FAIL: a limited page changed the total';
  end if;

  -- a date window that excludes everything
  r := public.audit_page(p_from => now() + interval '1 day');
  if (r ->> 'total')::int <> 0 then
    raise exception 'FAIL: a future window returned %', r ->> 'total';
  end if;
end $$;

rollback;
