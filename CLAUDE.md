# Godot Master Engine

Du arbeitest in einem Godot-4-Projekt, das darauf ausgelegt ist, mit Claude Code
möglichst hochwertige 3D-Spiele (Richtung „AAA-Look“, realistisch: starker Indie-Titel)
für PC und/oder Handy zu bauen. Sprich mit dem Nutzer **Deutsch**.

## Technik-Stack (fest, nicht ohne Rückfrage ändern)

| Bereich | Baustein | Wo |
|---|---|---|
| Engine | Godot 4 (Zylann-Build mit **Voxel Tools** eingebaut) | `tools/godot/` |
| Physik | **Jolt Physics** (in Godot eingebaut, in `project.godot` aktiv) | – |
| Offenes Gelände | **Terrain3D** (GDExtension) | `game/addons/terrain_3d` |
| Zerstörbares Gelände / Höhlen | **Voxel Tools** (`VoxelTerrain`, `VoxelLodTerrain`) | im Engine-Build |
| Navigation / KI-Wege | **Recast** über Godots `NavigationServer3D` | – |
| Partikel-Effekte | **Effekseer** (`EffekseerEmitter3D`) | `game/addons/effekseer` |
| Vegetation / Streuen | **ProtonScatter** | `game/addons/proton_scatter` |
| Texturen | ambientCG / Poly Haven (CC0), Material Maker | `game/assets/textures` |
| Animationen | Mixamo → Blender → glTF, `AnimationTree` | `game/assets/characters` |
| 3D-Modelle | glTF 2.0 (`.glb`), optional verkleinert mit gltfpack | `game/assets/models` |

Prüfe die Engine-Version bei Bedarf in `tools/setup-state.json` (`godot_version`).
Schreibe nur API, die es in dieser Version gibt. Bei Unsicherheit: Doku per WebFetch prüfen.

## Projektstruktur

```
game/                  Godot-Projekt (res://)
  addons/              Plugins (vom Setup verwaltet, nicht von Hand ändern)
  assets/              models/ textures/ audio/ characters/ vfx/ (Effekseer .efkefc)
  scenes/              main/ levels/ player/ enemies/ ui/ test/
  scripts/             autoload/ components/ systems/
  tests/               Headless-Tests (run_tests.gd)
docs/                  GDD.md, ROADMAP.md, DECISIONS.md des aktuellen Spiels
planner/               Spieleplaner (ideas/*.json -> index.html)
tools/                 Setup, godot-test.ps1, planner.ps1, Logs
```

## Code-Regeln

- **GDScript mit statischen Typen** (`var speed: float = 5.0`, `func f(x: int) -> void`).
- Eine Aufgabe pro Skript, Komponenten statt riesiger Klassen. Signale statt harter Verweise.
- Globale Systeme als Autoload in `scripts/autoload/` (z. B. `GameState`, `AudioBus`, `Events`).
- Keine Magic Numbers: `@export`-Variablen oder `Resource`-Dateien für Balancing.
- Szenen klein und wiederverwendbar halten. `.tscn` lieber über den Godot-MCP oder per Skript erzeugen
  als riesige Szenendateien von Hand zu schreiben.
- Eingaben nur über Input-Aktionen, nie hart kodierte Tasten. Neue Aktionen in `scripts/autoload/input_setup.gd` ergänzen.
- Mobile mitdenken, wenn das Spiel aufs Handy soll: Touch-Steuerung, Renderer `mobile`, weniger Lichter.

## Arbeitsablauf (immer)

1. **Verstehen**: `docs/GDD.md` und `docs/ROADMAP.md` lesen, falls vorhanden.
2. **Planen**: Bei größeren Features kurz den Plan nennen, dann umsetzen.
3. **Umsetzen** in kleinen Schritten.
4. **Testen** nach jedem Schritt:
   - `powershell -NoProfile -ExecutionPolicy Bypass -File tools/godot-test.ps1` (Import + Parse-Fehler)
   - `... tools/godot-test.ps1 -Run -Seconds 10` (Szene laufen lassen)
   - oder die Godot-MCP-Tools (`run_project`, `get_debug_output`), wenn verfügbar.
   Fehler sofort beheben, bevor es weitergeht.
5. **Festhalten**: Wichtige Entscheidungen in `docs/DECISIONS.md`, Fortschritt in `docs/ROADMAP.md` abhaken.
6. Mit Git committen, wenn ein Meilenstein läuft.

## Skills (unter `.claude/skills/`)

- `/game-planner` – Recherche-Agenten finden und planen Spielideen → HTML-Übersicht
- `/build-game` – ausgewählte Idee bauen (stellt zuerst wichtige Fragen)
- `godot-core`, `terrain`, `physics`, `ai-navigation`, `vfx`, `lighting-graphics`,
  `ui-hud`, `audio`, `assets-pipeline`, `performance`, `mobile`, `new-feature`

Lade den passenden Skill, bevor du in dem Bereich arbeitest.

## Ehrliche Grenzen (dem Nutzer offen sagen)

Du schreibst Code, Shader, Systeme und Level-Logik. **Eigene 3D-Modelle, Animationen und Musik
erstellst du nicht.** Nutze Platzhalter (CSG/Primitive) und schlage passende CC0-Quellen vor.
Asset-Lizenzen in `game/assets/CREDITS.md` festhalten.
