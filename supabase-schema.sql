-- CAGE Quiz: Tabelle für den Lernstand pro Nutzer.
-- Einmalig im Supabase-Dashboard unter "SQL Editor" ausführen (siehe SETUP.md, Schritt 5).
-- Für Projekte, die schon existieren (Tabelle bereits angelegt): siehe leaderboard-upgrade.sql
-- für die kleine Ergänzung, die nachträglich hinzukommt (Avatar-Spalte + Lese-Rechte für die Bestenliste).

create table if not exists public.progress (
  user_id uuid primary key references auth.users (id) on delete cascade,
  discord_username text,
  avatar_url text,
  mastered text[] not null default '{}',
  updated_at timestamptz not null default now()
);

-- Row Level Security: jeder Nutzer darf nur seine eigene Zeile schreiben.
-- Lesen dürfen alle eingeloggten Nutzer alle Zeilen — Grundlage für die Bestenliste
-- (Name + XP sind hier keine sensiblen Daten, es gibt keine private Info in dieser Tabelle).
alter table public.progress enable row level security;

drop policy if exists "progress_select_own" on public.progress;
drop policy if exists "progress_select_all_authenticated" on public.progress;
create policy "progress_select_all_authenticated"
  on public.progress for select
  using (auth.role() = 'authenticated');

drop policy if exists "progress_insert_own" on public.progress;
create policy "progress_insert_own"
  on public.progress for insert
  with check (auth.uid() = user_id);

drop policy if exists "progress_update_own" on public.progress;
create policy "progress_update_own"
  on public.progress for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
