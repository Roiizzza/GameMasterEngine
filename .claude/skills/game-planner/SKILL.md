---
name: game-planner
description: Spieleplaner mit mehreren Agenten. Recherchiert Trends, erfindet Spielideen (PC, Handy oder beides), plant jede Idee komplett durch (Mechaniken, HUD, Licht, Audio, Technik, Roadmap) und zeigt alles auf einer lokalen HTML-Seite. Auch zum Überarbeiten bestehender Pläne. Nutzen bei "/game-planner", "neue Spielideen", "plane ein Spiel", "überarbeite den Plan".
---

# Spieleplaner

Ziel: Der Nutzer bekommt eine Auswahl **komplett durchgeplanter** Spielideen in `planner/index.html`,
wählt eine aus, passt sie an und baut sie danach mit `/build-game <id>`.

## Modus erkennen
- Argument enthält „Überarbeite den Plan "<id>"“ oder der Nutzer will einen Plan ändern → **Überarbeiten** (unten).
- Sonst → **Neue Ideen**.

## Neue Ideen

### Schritt 1 – Kurz nachfragen (ein einziger AskUserQuestion-Aufruf)
Frage, falls nicht schon gesagt:
1. Plattform: PC · Handy · beides · egal (Mehrfachauswahl)
2. Richtung/Genres: z. B. Action, Horror, Koop, Strategie, Cozy, Racing, „überrasch mich“ (Mehrfachauswahl)
3. Anzahl Ideen: 3 · 5 · 8
4. Zeitrahmen pro Spiel: Wochenende-Projekt · 1–3 Monate · 6+ Monate
Wenn der Nutzer nicht antwortet oder „egal“ sagt: beides, überrasch mich, 5, 1–3 Monate.

### Schritt 2 – Recherche (parallel)
Starte **3 `trend-scout`-Agenten gleichzeitig** (ein Nachrichtenblock, mehrere Agent-Aufrufe), jeweils mit eigenem Fokus,
angepasst an die Antworten, z. B.:
- A: „Steam/PC-Indie-Hits und Wachstums-Genres der letzten 12 Monate“
- B: „Mobile-Spiele: Top-Charts, gut bewertete Premium- und F2P-Spiele, was auf dem Handy funktioniert“
- C: „Virale Spielmomente, Koop/Social-Spiele, Game-Jam-Trends, unterbediente Nischen“
Ausgabe: `planner/research/<YYYY-MM-DD>-<fokus>.md`.

### Schritt 3 – Ideen
Starte **einen `idea-generator`** mit allen Report-Pfaden, den Nutzerwünschen und N.
Ausgabe: `planner/research/<YYYY-MM-DD>-ideen.md`. Er liefert die ausgewählten ids.

### Schritt 4 – Ausplanen (parallel)
Starte **pro ausgewählter Idee einen `game-designer`** gleichzeitig. Gib jedem die Rohidee (Text aus der Ideen-Datei),
die Nutzerwünsche und den Zielpfad `planner/ideas/<id>.json`.

### Schritt 5 – Prüfen
Starte **einen `tech-reviewer`** mit allen neuen JSON-Pfaden.

### Schritt 6 – Anzeigen
- Prüfe, dass jede Datei gültiges JSON ist (sonst reparieren).
- Baue und öffne die Seite: `powershell -NoProfile -ExecutionPolicy Bypass -File tools/planner.ps1`
- Antworte dem Nutzer kurz: Tabelle mit Titel | Plattform | Hook | Ø-Wertung | Scope.
  Dann: „Die Übersicht ist im Browser offen. Wähle eine Idee, schreib Anpassungen ins Feld rechts und klick
  **Dieses Spiel bauen**. Den kopierten Befehl hier einfügen.“

## Überarbeiten
1. Lies `planner/ideas/<id>.json` und die Änderungswünsche.
2. Bei kleinen Änderungen direkt selbst bearbeiten, bei großen einen `game-designer` (Modus Überarbeiten) starten,
   danach `tech-reviewer` für diese Datei.
3. `changes` ergänzen, `tools/planner.ps1` ausführen, kurz zusammenfassen, was sich geändert hat.

## Regeln
- Alles auf Deutsch.
- Keine erfundenen Zahlen oder Quellen. Recherche-Quellen in `research.sources` übernehmen.
- Bestehende Ideen nie überschreiben, außer beim Überarbeiten.
- Falls Agenten nicht verfügbar sind, dieselben Schritte nacheinander selbst ausführen.
