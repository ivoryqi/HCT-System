-- 0010_fixtures.sql  (LOCAL ONLY)
-- Two accounts for the tests. The trigger creates the profile and the
-- preferences row; the roles are set here because the tests need a
-- starting point.

insert into auth.users (id, email, raw_user_meta_data) values
  ('00000000-0000-0000-0000-00000000000a', 'admin@hct.example',
   '{"full_name":"مدير المكتب","phone":"01000000001"}'),
  ('00000000-0000-0000-0000-00000000000e', 'employee@hct.example',
   '{"full_name":"موظف تجربة","phone":"01000000002"}')
on conflict (id) do nothing;

insert into public.user_roles (user_id, role) values
  ('00000000-0000-0000-0000-00000000000a', 'admin'),
  ('00000000-0000-0000-0000-00000000000e', 'employee')
on conflict (user_id) do update set role = excluded.role;
