# Familienplaner

Selbst gebauter Familienplaner für Kalender, Aufgaben, Einkaufszettel und Essensplan.
Läuft als Web-App im Browser (Smartphone, Tablet, Computer).

## Aufbau

| Teil | Wo | Wofür |
| --- | --- | --- |
| App | `index.html`, `manifest.webmanifest`, `icon.svg` | Oberfläche, wird über GitHub Pages ausgeliefert |
| Daten und Login | Supabase (Projekt "Familienplaner", Region Frankfurt) | Datenbank, Anmeldung, Live-Sync |
| Datenbank-Stand | `supabase/migrations/` | nummerierte SQL-Dateien, die zeigen, wie die Datenbank entstanden ist |

## Funktionen

- Start: Tagesübersicht (Termine, Essen, Aufgaben, Einkauf, Schule)
- Kalender: Wochenansicht mit Personenfarben und Filter, wiederkehrende Termine
- Aufgaben: nach Person filtern, wiederkehrende Aufgaben
- Einkauf: nach Abteilung sortiert, Live-Sync
- Essen: Wochenplan
- Einstellungen: Farbdesign (Blau, Gelb, Grün, Violett, Rot), pro Gerät gespeichert

## Veröffentlichen

GitHub Pages ist auf den Branch `main` und den Ordner `/ (root)` eingestellt.
Jede Änderung auf `main` ist nach ein bis zwei Minuten online.

## Lokal arbeiten (VS Code)

1. Repository klonen und vor jeder Sitzung `git pull` ausführen.
2. `index.html` im Browser öffnen oder mit der Erweiterung "Live Server" starten.
3. Änderungen committen und mit `git push` hochladen.

## Datenbank ändern

Jede Änderung wird eine neue Datei in `supabase/migrations/` mit der nächsten Nummer
(zum Beispiel `0003_punkte.sql`) und dann im Supabase-Projekt ausgeführt.

## Sicherheit

- In der App steht nur der **Publishable Key**. Er darf öffentlich sein, der Schutz kommt
  von der Anmeldung und den Zugriffsregeln (RLS) in Supabase.
- **Secret-Key, service_role-Key und Datenbank-Passwort** gehören nie ins Repository.
- Neue Familienmitglieder werden in Supabase unter Authentication angelegt. Die
  Selbstregistrierung muss ausgeschaltet sein
  (Authentication, Sign-In-Einstellungen), sonst kann sich jeder ein Konto anlegen.
