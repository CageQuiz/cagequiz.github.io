-- CAGE Quiz: Tabelle für den Lernstand pro Nutzer.
-- Einmalig im Supabase-Dashboard unter "SQL Editor" ausführen (siehe SETUP.md, Schritt 5).

create table if not exists public.progress (
  user_id uuid primary key references auth.users (id) on delete cascade,
  discord_username text,
  mastered text[] not null default '{}',
  updated_at timestamptz not null default now()
);

-- Row Level Security: jeder Nutzer darf ausschließlich seine eigene Zeile lesen und schreiben.
alter table public.progress enable row level security;

drop policy if exists "progress_select_own" on public.progress;
create policy "progress_select_own"
  on public.progress for select
  using (auth.uid() = user_id);

drop policy if exists "progress_insert_own" on public.progress;
create policy "progress_insert_own"
  on public.progress for insert
  with check (auth.uid() = user_id);

drop policy if exists "progress_update_own" on public.progress;
create policy "progress_update_own"
  on public.progress for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
