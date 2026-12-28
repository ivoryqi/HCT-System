-- 0006_seed.sql
-- One settings row, and the first admin promoted by email. Run once
-- against a fresh database; every other account is created through the
-- users screen so it has a real audit trail.

insert into public.app_settings (id) values (true)
on conflict (id) do nothing;

insert into public.user_roles (user_id, role)
select id, 'admin'::public.app_role
from auth.users
where email = 'admin@hct.example'
on conflict (user_id) do update set role = 'admin';
