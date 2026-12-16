-- Supabase SQL Editorで実行してください
create table if not exists public.daily_entries (
  user_id uuid not null references auth.users(id) on delete cascade,
  entry_date date not null,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, entry_date)
);

alter table public.daily_entries enable row level security;

create policy "Users can read their own daily entries"
on public.daily_entries for select
using (auth.uid() = user_id);

create policy "Users can insert their own daily entries"
on public.daily_entries for insert
with check (auth.uid() = user_id);

create policy "Users can update their own daily entries"
on public.daily_entries for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "Users can delete their own daily entries"
on public.daily_entries for delete
using (auth.uid() = user_id);

create index if not exists daily_entries_user_date_idx
on public.daily_entries(user_id, entry_date desc);
