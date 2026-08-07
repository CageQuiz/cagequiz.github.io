-- CAGE Quiz: Nachtrag für die Bestenliste.
-- Nur einmalig nötig, wenn dein Supabase-Projekt schon vor der Bestenliste
-- eingerichtet wurde (supabase-schema.sql lief schon einmal).
-- Im Supabase-Dashboard unter "SQL Editor" -> "New query" einfügen und ausführen.

-- Neue Spalte für den Discord-Avatar (fehlt in älteren Projekten noch).
alter table public.progress add column if not exists avatar_url text;

-- Lese-Recht öffnen: bisher durfte jeder nur seine eigene Zeile lesen.
-- Für die Bestenliste müssen alle eingeloggten Nutzer Name + XP aller
-- anderen sehen können. Schreiben (insert/update) bleibt weiterhin nur
-- für die eigene Zeile erlaubt -- das ändert dieses Skript nicht.
drop policy if exists "progress_select_own" on public.progress;
drop policy if exists "progress_select_all_authenticated" on public.progress;
create policy "progress_select_all_authenticated"
  on public.progress for select
  using (auth.role() = 'authenticated');
