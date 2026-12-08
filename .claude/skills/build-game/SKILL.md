---
name: build-game
description: Baut eine ausgewählte Spielidee aus planner/ideas/<id>.json als Godot-Spiel. Stellt vor dem Bau gezielt die wichtigsten Fragen, schreibt GDD und Roadmap und setzt dann Meilenstein für Meilenstein mit Tests um. Nutzen bei "/build-game", "bau das Spiel", "setz Idee X um", "mach weiter mit dem Spiel".
---

# Spiel bauen

## 0. Idee bestimmen
- Argument = id → `planner/ideas/<id>.json` lesen. Zusätzliche Zeilen im Argument („Meine Anpassungen …“) sind Nutzerwünsche
  und haben Vorrang vor dem Plan.
- Kein Argument → wenn `docs/GDD.md` existiert: **Weiterbauen** (Schritt 4). Sonst Ideen mit Status
  „ausgewählt“/„favorit“ auflisten und per AskUserQuestion wählen lassen.

## 1. Wichtige Fragen VOR dem Bau (Pflicht)
Lies den Plan und alle `open_questions`. Stelle dann in **2–3 AskUserQuestion-Runden mit je bis zu 4 Fragen** nur Fragen,
deren Antwort den Bau wirklich verändert. Schlage pro Frage eine empfohlene Option zuerst vor. Typische Fragen:

Runde 1 – Rahmen
- Ziel dieser Bauphase: spielbarer Prototyp (M1) · Vertical Slice · komplettes Spiel
- Zielplattform zuerst: PC · Handy (Android) · beides (dann PC zuerst, Handy-Steuerung parallel)
- Grafikanspruch vs. Leistung: maximale Optik (Forward+, SDFGI) · ausgewogen · läuft auch auf schwachen Geräten
- Multiplayer jetzt schon: nein, später · lokal · online

Runde 2 – Inhalt & Stil
- Kunststil-Richtung bestätigen oder ändern (realistisch PBR · stilisiert · Low-Poly · Toon)
- Assets: Platzhalter jetzt, Assets später · ich besorge CC0-Assets selbst · ich habe eigene Modelle
- Kamera/Steuerung bestätigen (aus dem Plan)
- Sprache im Spiel: Deutsch · Englisch · beides (Übersetzungssystem)

Runde 3 – nur wenn der Plan offene Punkte hat
- Die `open_questions` des Plans als Fragen mit sinnvollen Optionen.

Danach keine weiteren Fragen ohne echten Grund. Wenn der Nutzer nicht antwortet: Empfehlungen nehmen und das oben im GDD notieren.

## 2. Dokumente schreiben
- `docs/GDD.md`: Plan + Antworten als lesbares Game Design Document (Ziel, Core Loop, Mechaniken mit Zahlen, Steuerung,
  HUD, Licht/Grafik, Audio, Welt, Technik). Quelle: JSON.
- `docs/ROADMAP.md`: Meilensteine als Checklisten (`- [ ]`). M1 so klein wie möglich, aber spielbar.
- `docs/DECISIONS.md`: Antworten aus Schritt 1 mit Datum.
- In der JSON `status` auf `in-arbeit` setzen, `changes` ergänzen, `tools/planner.ps1 -NoOpen` ausführen.

## 3. Projekt vorbereiten
- `application/config/name` in `game/project.godot` setzen. Renderer passend wählen (Handy-Fokus → `mobile`).
- Ordner anlegen: `scenes/levels`, `scenes/enemies`, `scenes/ui`, `scripts/systems`, `scripts/components`, `assets/...`.
- Die Demo-Szene `scenes/main/main.tscn` darf ersetzt werden. Spieler-Controller wiederverwenden, wenn er passt.
- Git: `git init` falls nötig, erster Commit „Projektstart <Titel>“.

## 4. Meilenstein-Schleife
Für jeden offenen Punkt der aktuellen Roadmap:
1. Passenden Skill laden (`godot-core`, `terrain`, `physics`, `ai-navigation`, `vfx`, `lighting-graphics`, `ui-hud`,
   `audio`, `assets-pipeline`, `performance`, `mobile`, `new-feature`).
2. Umsetzen in kleinen Schritten.
3. Testen: `tools/godot-test.ps1`, danach `-Run -Seconds 10`, Tests in `game/tests/run_tests.gd` ergänzen. Fehler sofort beheben.
4. Abhaken in `docs/ROADMAP.md`, committen.
Nach jedem Meilenstein: kurze Zusammenfassung an den Nutzer und die Frage, ob er es im Editor anspielen will
(`start.bat` → [6]) und ob es weitergehen soll. Feedback in den Plan übernehmen.

## Regeln
- Immer spielbar halten: lieber ein kleiner, polierter Loop als viele halbe Features.
- Platzhalter-Grafik (CSG, Primitive mit guten Materialien) ist okay, das Licht trotzdem ordentlich einstellen.
- Nichts als „fertig“ melden, was nicht getestet ist.
