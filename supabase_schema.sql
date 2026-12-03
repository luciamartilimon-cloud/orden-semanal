-- ============================================================================
-- ESQUEMA RELACIONAL PARA "SEMANA DE ENFOQUE" (SUPABASE / POSTGRESQL)
-- Script idempotente: puedes ejecutarlo varias veces sin errores.
-- ============================================================================

grant usage on schema public to anon, authenticated;

-- 1. PERFILES DE USUARIO
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  name text not null,
  emoji text not null default '🌱',
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.profiles enable row level security;
grant select, insert, update, delete on public.profiles to authenticated;

drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own" on public.profiles for select using (auth.uid() = id);

drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own" on public.profiles for insert with check (auth.uid() = id);

drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own" on public.profiles for update using (auth.uid() = id);


-- 2. ÁREAS VITALES POR PERFIL
create table if not exists public.areas (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  name text not null,
  emoji text not null default '📌',
  bg_color text not null default '#EFF6FF',
  border_color text not null default '#BFDBFE',
  sort_order integer not null default 0,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

create index if not exists idx_areas_user_id on public.areas(user_id);
alter table public.areas enable row level security;
grant select, insert, update, delete on public.areas to authenticated;

drop policy if exists "areas_all_own" on public.areas;
create policy "areas_all_own" on public.areas
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);


-- 3. HÁBITOS POR PERFIL (CON VIGENCIA POR FECHAS Y ARCHIVADO)
create table if not exists public.habits (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  name text not null,
  emoji text not null default '⭐',
  color text not null default '#2A9D8F',
  start_date date not null default current_date,
  archived_at date null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

create index if not exists idx_habits_user_id on public.habits(user_id);
alter table public.habits enable row level security;
grant select, insert, update, delete on public.habits to authenticated;

drop policy if exists "habits_all_own" on public.habits;
create policy "habits_all_own" on public.habits
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);


-- 4. REGISTRO DIARIO DE HÁBITOS (POR FECHA REAL)
create table if not exists public.habit_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  habit_id uuid not null references public.habits(id) on delete cascade,
  log_date date not null,
  completed boolean not null default true,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null,
  unique (habit_id, log_date)
);

create index if not exists idx_habit_logs_user_date on public.habit_logs(user_id, log_date);
alter table public.habit_logs enable row level security;
grant select, insert, update, delete on public.habit_logs to authenticated;

drop policy if exists "habit_logs_all_own" on public.habit_logs;
create policy "habit_logs_all_own" on public.habit_logs
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);


-- 5. TAREAS Y METAS (FECHADAS, BACKLOG SIN FECHA O EN LA NUBE CON FOTO)
create table if not exists public.tasks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  area_id uuid null references public.areas(id) on delete set null,
  title text not null,
  note text not null default '',
  image_url text null,
  scheduled_date date null,
  is_cloud boolean not null default false,
  done boolean not null default false,
  completed_at timestamp with time zone null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.tasks add column if not exists image_url text null;
create index if not exists idx_tasks_user_id on public.tasks(user_id);
create index if not exists idx_tasks_user_date on public.tasks(user_id, scheduled_date);
alter table public.tasks enable row level security;
grant select, insert, update, delete on public.tasks to authenticated;

drop policy if exists "tasks_all_own" on public.tasks;
create policy "tasks_all_own" on public.tasks
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);


-- 6. LISTA DE LA COMPRA
create table if not exists public.shopping_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  name text not null,
  checked boolean not null default false,
  checked_at timestamp with time zone null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

create index if not exists idx_shopping_user_id on public.shopping_items(user_id);
alter table public.shopping_items enable row level security;
grant select, insert, update, delete on public.shopping_items to authenticated;

drop policy if exists "shopping_items_all_own" on public.shopping_items;
create policy "shopping_items_all_own" on public.shopping_items
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);


-- 7. DEPORTE Y GIMNASIO (ENTRENOS POR DÍA CON EJERCICIOS, SERIES Y PESOS)
create table if not exists public.workouts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  workout_date date not null,
  title text not null,
  notes text not null default '',
  exercises jsonb not null default '[]'::jsonb,
  done boolean not null default false,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

create index if not exists idx_workouts_user_date on public.workouts(user_id, workout_date);
alter table public.workouts enable row level security;
grant select, insert, update, delete on public.workouts to authenticated;

drop policy if exists "workouts_all_own" on public.workouts;
create policy "workouts_all_own" on public.workouts
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
