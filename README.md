# Game Master Engine (Godot + Claude Code)

Ein Startpaket, mit dem du per Doppelklick ein komplettes Godot-4-Setup bekommst und mit **Claude Code**
Spielideen recherchieren, durchplanen und bauen lässt.

## Schnellstart (Windows)

1. Repo herunterladen: `git clone https://github.com/Roiizzza/GameMasterEngine.git` oder ZIP von GitHub.
2. **`start.bat` doppelklicken.** Beim ersten Start installiert das Setup automatisch:
   - Git, Node.js (falls nötig, über winget)
   - **Godot 4 mit Voxel Tools** (Zylann-Build) nach `tools/godot/`
   - Godot-Addons: **Terrain3D**, **Effekseer**, **ProtonScatter** nach `game/addons/`
   - **Claude Code** (offizieller Installer)
3. Danach erscheint das Menü:

```
[1] Spieleplaner   - Agenten recherchieren und planen neue Spielideen
[2] Ideen ansehen  - Planer-Webseite im Browser öffnen
[3] Spiel bauen    - ausgewählte Idee umsetzen (Claude stellt erst Fragen)
[4] Weiterarbeiten - letzte Claude-Sitzung fortsetzen
[5] Nur Claude Code öffnen
[6] Godot-Editor öffnen
[7] Setup erneut ausführen (Updates)
```

Beim ersten Claude-Start meldest du dich mit deinem Claude-Konto an (Pro/Max oder API).

## So arbeitest du

1. **[1] Spieleplaner**: Claude fragt kurz nach Plattform, Genre und Anzahl. Danach recherchieren
   3 Agenten parallel Trends, ein Agent erfindet Ideen, je ein Designer-Agent plant jede Idee komplett
   (Mechaniken, HUD, Licht, Audio, Technik, Assets, Roadmap) und ein Tech-Reviewer prüft die Machbarkeit.
2. Die **Übersicht** öffnet sich im Browser (`planner/index.html`). Dort klickst du eine Idee an,
   schreibst rechts deine Änderungen und klickst
   - **Plan überarbeiten lassen**: Befehl wird kopiert, in Claude einfügen, der Plan wird angepasst.
   - **Dieses Spiel bauen**: Befehl wird kopiert, in Claude einfügen. Claude stellt erst die wichtigen
     Fragen und baut dann Meilenstein für Meilenstein, inklusive Tests.

## Was drin ist

| Bereich | Baustein |
|---|---|
| Engine | Godot 4 + Voxel Tools (Zylann/godot_voxel) |
| Physik | Jolt Physics (in Godot eingebaut, aktiviert) |
| Gelände | Terrain3D (TokisanGames/Terrain3D) |
| Navigation | Recast (in Godots NavigationServer3D) |
| Effekte | Effekseer (effekseer/EffekseerForGodot4) |
| Vegetation | ProtonScatter (HungryProton/scatter) |
| Texturen | Material Maker, ambientCG, Poly Haven (Anleitung im Skill) |
| Animation | Mixamo + AnimationTree (Anleitung im Skill) |
| Modelle | gltfpack/meshoptimizer, optional Hunyuan3D-2 |
| Claude | `CLAUDE.md`, 14 Skills, 4 Agenten, Godot-MCP-Server |

Optionale Programme stehen in `addons.json` unter `tools_optional` (Effekseer-Editor, Blender, Material Maker …).

## Ordner

```
start.bat / setup.ps1   Start und Installation
addons.json             Liste aller Bausteine
CLAUDE.md               Regeln und Wissen für Claude
.claude/skills/         Skills (game-planner, build-game, terrain, physics, …)
.claude/agents/         trend-scout, idea-generator, game-designer, tech-reviewer
.mcp.json               Godot-MCP (Claude kann Godot starten und Fehler lesen)
planner/                Spielideen (JSON) + HTML-Übersicht
game/                   Das Godot-Projekt
tools/                  Godot, Downloads, Test- und Planer-Skripte
docs/                   GDD, Roadmap, Entscheidungen des aktuellen Spiels
```

## Ehrlich gesagt

Claude Code schreibt Code, Shader, Systeme und Level-Logik. **3D-Modelle, Animationen und Musik
erstellt es nicht selbst.** Für einen hochwertigen Look braucht es gute CC0-Assets und starkes Licht.
Ein AAA-Studio ersetzt das nicht, aber ein optisch starker Indie-Titel ist realistisch.

## Probleme?

- Setup-Hinweise (gelb) lesen. Fehlgeschlagene Downloads kannst du manuell von der angegebenen Release-Seite laden.
- `start.bat setup` führt das Setup erneut aus. `powershell -File setup.ps1 -Force` lädt alles neu.
- Bei GitHub-Limit (zu viele Anfragen): Umgebungsvariable `GITHUB_TOKEN` setzen.
