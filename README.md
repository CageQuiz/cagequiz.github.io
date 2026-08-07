# CAGE — Memecoin Quiz Arena

Eine eigenständige Quiz-Seite für den CAGE-Discord: Memecoin-Trading-Vokabular in drei Stufen (Basic, Erweitert, Pro), mit Bestätigen-vor-Aufdecken-Mechanik, XP-Fortschritt pro Stufe und einem durchsuchbaren Lexikon.

## Was drinsteckt

- **354 Fragen** über drei Stufen (95 Basic, 163 Erweitert, 96 Pro), je 3 Antwortmöglichkeiten (1 richtig, 2 Ablenker). Deckt u.a. Grundlagen, Solana & Wallets, Trading, On-Chain-Analyse, Sicherheit, Community/CT-Slang, Krypto-Geschichte und Profi-Themen wie MEV ab (Themen stecken nur als internes Tag im Code, ohne eigenen Filter in der Oberfläche).
- **Fair-Play-Mechanik**: Antwort auswählen → bestätigen → erst dann wird aufgedeckt, was richtig war (kein Nachträgliches Ändern möglich).
- **XP & Fortschritt**: Jeder erstmals richtig beantwortete Begriff zählt als "gelernt" (10 XP). Fortschritt wird pro Stufe und insgesamt angezeigt.
- **Beliebig oft wiederholbar**: Fragen- und Antwortreihenfolge werden bei jedem Durchlauf neu gemischt — reines Üben ist jederzeit möglich, auch wenn schon alles "gelernt" ist.
- **Lexikon**: alle Begriffe durchsuchbar und filterbar nach Stufe, unabhängig vom eigenen Lernstand.
- **Lernstand zurücksetzen**: mit Sicherheitsabfrage, setzt nur die "gelernt"-Markierungen zurück, nicht das Quiz selbst.
- **Login mit Discord, Pflicht**: Ohne Anmeldung sieht man nur den Login-Bildschirm. Der Fortschritt hängt am Discord-Account, nicht am Gerät oder Browser — Login auf einem anderen Gerät zeigt sofort denselben Stand.
- **Bestenliste**: alle Mitglieder nach XP sortiert, mit Rang, Avatar und Name — die eigene Zeile ist hervorgehoben. Ehrlicher Hinweis: Ohne eigenen Server lässt sich XP-Manipulation über die Browser-Konsole technisch nicht hundertprozentig verhindern — für ein lockeres Übungs-Quiz im Discord ist das Risiko vertretbar.

## Wie Login & Speicherung funktionieren

Die Seite selbst bleibt eine reine HTML/JS-Datei ohne eigenen Server. Für Login und Speicherung übernimmt **Supabase** (kostenloser Cloud-Dienst) zwei Dinge:

- **Auth**: "Login mit Discord" — Supabase übernimmt den kompletten OAuth-Ablauf, kein eigener Login-Code, kein Passwort-Handling.
- **Datenbank**: eine Tabelle `progress` speichert pro Discord-Account, welche Begriffe schon gelernt wurden. Zugriffsregeln (Row Level Security) sorgen dafür, dass jeder Nutzer ausschließlich seinen eigenen Fortschritt sehen und ändern kann.

Das ist bewusst **kein** eigener Server (Render/Railway o.ä.): Auf den kostenlosen Stufen dieser Anbieter ist die Festplatte nicht dauerhaft — jedes Update der Seite hätte die gespeicherte Datenbank und damit den Fortschritt aller Nutzer gelöscht. Mit Supabase + einer statisch gehosteten Seite passiert das nicht, und niemand muss einen Server am Laufen halten.

**Einmalige Einrichtung nötig, bevor die Seite live geht:** eine Discord-App anlegen, ein kostenloses Supabase-Projekt einrichten, die Tabelle anlegen. Komplette Klick-für-Klick-Anleitung: **[SETUP.md](SETUP.md)**.

## Wie du die Seite an den Discord bringst

1. Zuerst **[SETUP.md](SETUP.md)** durchgehen (Discord-App, Supabase-Projekt, `config.js` ausfüllen).
2. **Eigenes, separates GitHub-Repo** anlegen, nur für CAGE-Quiz — **niemals das private CEO-GPT-Repo verwenden**, das enthält private Finanzdaten und Notizen.
3. Inhalt dieses Ordners (inkl. der neu erstellten `config.js`) in das neue Repo hochladen, **GitHub Pages** aktivieren (Settings → Pages → Branch `main`).
4. Du bekommst eine dauerhafte, kostenlose Adresse wie `https://deinname.github.io/cage-quiz/` — die postest du im CAGE-Discord.

Für einen schnellen lokalen Test ohne Login/Supabase-Anbindung: Doppelklick auf `index.html` zeigt zumindest den Login-Bildschirm (bzw. eine Fehlermeldung, solange `config.js` noch fehlt) — für den vollen Ablauf muss die Einrichtung aus `SETUP.md` stehen.

## Neue Fragen oder eine neue Stufe hinzufügen

Alle Fragen liegen in `index.html` im Array `QUESTIONS` (im `<script>`-Block). Ein Eintrag sieht so aus:

```js
{id:"neu1", tier:"basic", cat:"Grundlagen", term:"Begriff", q:"Frage-Text?", options:["richtige Antwort","Ablenker 1","Ablenker 2"], correct:0, note:"Kurze Erklärung, erscheint nach dem Bestätigen und im Lexikon."}
```

- `id` muss über das gesamte Array eindeutig sein — beim Ergänzen einfach ein neues, noch nicht genutztes Präfix wählen (bestehende: `b`/`a`/`p` = die ursprünglichen 54, `gr`/`sw`/`tr`/`oc`/`sec`/`cx`/`hi`/`pf` = die später ergänzten 300).
- `cat` ist optional — ein reines internes Themen-Tag (z.B. für spätere Filter), hat aktuell keinen Effekt auf Optik oder Bedienung.
- `correct` ist der Index der richtigen Antwort in `options` (0 = erste).
- Eine neue Stufe braucht zusätzlich einen Eintrag im `TIERS`-Array weiter oben.

Keine Build-Schritte, kein Kompilieren — Datei speichern, im GitHub-Repo aktualisieren, fertig. Der Fortschritt der Nutzer bleibt unberührt, weil er komplett in Supabase liegt, nicht im Code.
