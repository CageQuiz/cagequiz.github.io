# CAGE Quiz einrichten — Login mit Discord

Diese Anleitung führt einmalig durch die Einrichtung von Login und Speicherung. Danach läuft die Seite dauerhaft, ohne dass du etwas am Laufen halten musst. Rechne mit ca. 20–30 Minuten für den ersten Durchlauf.

Kurz zum Prinzip: **Supabase** speichert Accounts und Fortschritt (kostenlos), **Discord** ist der Login-Anbieter, **GitHub Pages** hostet die eigentliche Seite (auch kostenlos). Kein eigener Server, nichts, was auf deinem PC laufen muss.

---

## 1. Discord-App anlegen

1. Öffne https://discord.com/developers/applications und logg dich mit deinem Discord-Account ein.
2. "New Application" → Name z.B. "CAGE Quiz" → erstellen.
3. Links auf "OAuth2" klicken.
4. **Client ID** und **Client Secret** notieren (Secret erst per Klick sichtbar machen). Beides brauchst du gleich in Supabase — das Secret ist geheim, es landet nirgends im Code.

---

## 2. Supabase-Projekt anlegen

1. Öffne https://supabase.com und leg einen kostenlosen Account an.
2. "New Project" → Namen vergeben (z.B. "cage-quiz"), ein Datenbank-Passwort setzen (merken oder Passwort-Manager, brauchst du normalerweise nicht mehr), Region wählen (z.B. Frankfurt).
3. Warten, bis das Projekt fertig eingerichtet ist (dauert ein bis zwei Minuten).

---

## 3. Discord-Login in Supabase aktivieren

1. Im Supabase-Dashboard: **Authentication → Providers → Discord** → aktivieren.
2. **Client ID** und **Client Secret** aus Schritt 1 eintragen, speichern.
3. Supabase zeigt jetzt eine **Callback URL** an (sieht aus wie `https://xxxxx.supabase.co/auth/v1/callback`) — kopieren.

---

## 4. Redirect bei Discord eintragen

1. Zurück im Discord Developer Portal → deine App → **OAuth2 → Redirects**.
2. "Add Redirect" → die in Schritt 3 kopierte Supabase-Callback-URL einfügen → speichern.

---

## 5. Datenbank-Tabelle anlegen

1. Im Supabase-Dashboard: **SQL Editor** → "New query".
2. Öffne die Datei `supabase-schema.sql` aus diesem Ordner, kopiere den gesamten Inhalt, füg ihn in den SQL Editor ein.
3. "Run" klicken. Es sollte "Success" erscheinen — damit existiert die Tabelle `progress` inklusive der Zugriffsregeln (jeder sieht nur seinen eigenen Fortschritt).

---

## 6. Projekt-Werte eintragen

1. Im Supabase-Dashboard: **Project Settings → API**.
2. **Project URL** kopieren (sieht aus wie `https://xxxxx.supabase.co`).
3. Den Schlüssel unter **"anon" / "public"** kopieren (nicht den "service_role"-Schlüssel — der ist geheim und gehört hier nicht rein).
4. In diesem Ordner (`cage-quiz/`) eine neue Datei `config.js` anlegen (Kopie von `config.example.js`) und die beiden Werte eintragen:
   ```js
   const SUPABASE_URL = "https://xxxxx.supabase.co";
   const SUPABASE_ANON_KEY = "dein-anon-key";
   ```

---

## 7. Eigenes GitHub-Repo anlegen

**Wichtig:** Dafür **niemals** das private CEO-GPT-Repo verwenden — das enthält deine privaten Zahlen und Notizen. CAGE-Quiz braucht ein eigenes, sauberes Repo.

1. Auf github.com ein neues Repository anlegen, z.B. `cage-quiz` (öffentlich).
2. Den kompletten Inhalt dieses Ordners (`cage-quiz/`, inklusive der neuen `config.js`) in das neue Repo hochladen (per GitHub-Weboberfläche "Upload files" oder per Git, wenn du dich damit auskennst).

---

## 8. GitHub Pages aktivieren

1. Im neuen Repo: **Settings → Pages**.
2. Unter "Branch" den Branch `main` (Ordner `/root`) auswählen → Speichern.
3. Nach ein bis zwei Minuten ist die Seite erreichbar unter:
   `https://DEIN-GITHUB-NAME.github.io/cage-quiz/`

---

## 9. Erlaubte Adresse bei Supabase eintragen

1. Im Supabase-Dashboard: **Authentication → URL Configuration**.
2. Die GitHub-Pages-Adresse aus Schritt 8 als **Site URL** eintragen und zusätzlich unter **Redirect URLs** hinzufügen.
3. Speichern.

(Ohne diesen Schritt schlägt der Login fehl, weil Supabase den Rücksprung zur Seite sonst nicht erlaubt.)

---

## 10. Testen

1. Die GitHub-Pages-Adresse öffnen.
2. "Mit Discord anmelden" klicken, den Discord-Login-Dialog bestätigen.
3. Eine Frage richtig beantworten und bestätigen.
4. Die Seite in einem anderen Browser (oder Inkognito-Fenster) öffnen, erneut mit demselben Discord-Account anmelden.
5. Der Fortschritt sollte sofort da sein.

Wenn Schritt 4 den Fortschritt nicht zeigt: am wahrscheinlichsten ist Schritt 9 (Redirect URLs) noch offen, oder `config.js` hat noch die Platzhalter-Werte.

---

## Ehrlicher Hinweis

Supabase-Projekte auf der kostenlosen Stufe **pausieren automatisch**, wenn eine Woche lang niemand die Seite nutzt. Das merkst du daran, dass der Login plötzlich nicht mehr reagiert. Lösung: im Supabase-Dashboard erscheint dann ein "Restore"-Knopf — einmal klicken, nach kurzer Zeit läuft alles wieder normal. Bei einer aktiven Discord-Community kommt das in der Praxis kaum vor.

---

## Später: neue Fragen ergänzen

Das ändert nichts an diesem Setup — neue Fragen kommen weiterhin direkt in die `QUESTIONS`-Liste in `index.html` (siehe `README.md`). Nach einer Änderung einfach die Datei im GitHub-Repo aktualisieren (ersetzen/hochladen), GitHub Pages baut automatisch neu. Der Fortschritt der Nutzer bleibt davon unberührt, weil er komplett in Supabase liegt, nicht im Code.
