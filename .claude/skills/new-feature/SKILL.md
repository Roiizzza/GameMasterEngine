---
name: new-feature
description: Fester Ablauf für jedes neue Feature oder jeden Bugfix im Spiel - verstehen, planen, umsetzen, testen, festhalten. Laden bei "bau X ein", "füge X hinzu", "fix X".
---

# Feature-Ablauf

1. **Verstehen** – `docs/GDD.md`, `docs/ROADMAP.md` und betroffene Skripte lesen. Unklar und teuer zu raten? Eine kurze Frage stellen.
2. **Plan in 3–6 Punkten** nennen: neue Dateien, geänderte Dateien, Signale, Testidee.
3. **Fachskill laden** (terrain, physics, ai-navigation, vfx, lighting-graphics, ui-hud, audio, assets-pipeline, performance, mobile).
4. **Testszene** in `game/scenes/test/` anlegen, wenn das Feature isoliert prüfbar ist.
5. **Umsetzen** in kleinen Schritten. Werte als `@export` oder `Resource`.
6. **Testen**:
   - `tools/godot-test.ps1` (keine Parse-/Ladefehler),
   - `tools/godot-test.ps1 -Run -Scene <testszene> -Seconds 8`,
   - Logik-Test in `game/tests/run_tests.gd` ergänzen und `-Script res://tests/run_tests.gd` laufen lassen.
   Fehler beheben und erneut testen, bis alles grün ist.
7. **Festhalten** – Roadmap abhaken, Entscheidungen in `docs/DECISIONS.md`, Git-Commit mit klarer Nachricht.
8. **Melden** – 2–3 Sätze: was neu ist, wie man es ausprobiert (Taste/Szene), was noch fehlt.
