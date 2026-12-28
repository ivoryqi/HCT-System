-- 0001_init.sql
-- The access spine: accounts, roles, settings, preferences, audit.
-- No business tables yet.

create type public.app_role as enum ('admin', 'employee');

create type public.audit_action as enum (
  'insert', 'update', 'archive', 'role_change'
);

create table public.profiles (
  id          uuid primary key
              references auth.users (id) on delete restrict,
  full_name   text not null check (length(btrim(full_name)) >= 2),
  phone       text,
  is_active   boolean not null default true,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

create table public.user_roles (
  user_id     uuid primary key
              references public.profiles (id) on delete cascade,
  role        public.app_role not null,
  granted_by  uuid references public.profiles (id),
  updated_at  timestamptz not null default now()
);

create table public.app_settings (
  id                    boolean primary key default true check (id),
  swap_limit            int not null default 3
                        check (swap_limit between 0 and 50),
  warranty_alert_days   int not null default 14
                        check (warranty_alert_days between 1 and 180),
  document_alert_days   int not null default 30
                        check (document_alert_days between 1 and 365),
  updated_at            timestamptz not null default now(),
  updated_by            uuid references public.profiles (id)
);

create table public.user_preferences (
  user_id     uuid primary key
              references public.profiles (id) on delete cascade,
  theme_mode  text not null default 'system'
              check (theme_mode in ('light', 'dark', 'system')),
  updated_at  timestamptz not null default now()
);

create table public.audit_events (
  id            bigint generated always as identity primary key,
  occurred_at   timestamptz not null default now(),
  actor_id      uuid,
  actor_role    public.app_role,
  action        public.audit_action not null,
  entity_table  text not null,
  entity_id     text not null,
  before        jsonb,
  after         jsonb,
  reason        text,
  request_id    text
);

create index audit_events_occurred_idx
  on public.audit_events (occurred_at desc);
create index audit_events_actor_idx
  on public.audit_events (actor_id, occurred_at desc);
create index audit_events_entity_idx
  on public.audit_events (entity_table, entity_id);
create index audit_events_action_idx
  on public.audit_events (action, occurred_at desc);
