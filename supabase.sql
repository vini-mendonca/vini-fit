-- Execute no SQL Editor do seu projeto Supabase.
create table if not exists public.fitness_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.fitness_data enable row level security;
create policy "Users can read own fitness data" on public.fitness_data for select using (auth.uid() = user_id);
create policy "Users can insert own fitness data" on public.fitness_data for insert with check (auth.uid() = user_id);
create policy "Users can update own fitness data" on public.fitness_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
