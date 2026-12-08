---
name: godot-core
description: Grundlagen für sauberen Godot-4-Code in diesem Projekt - Szenenaufbau, GDScript-Stil, Signale, Autoloads, State Machines, Testen ohne Fenster und Godot-MCP. Laden, bevor Code oder Szenen erstellt werden.
---

# Godot 4 Grundlagen

## Godot 4 statt Godot 3 (häufige Fehlerquelle)
| Falsch (Godot 3) | Richtig (Godot 4) |
|---|---|
| `export var x` | `@export var x: int` |
| `onready var n = $N` | `@onready var n: Node3D = $N` |
| `instance()` | `instantiate()` |
| `connect("sig", self, "_on")` | `sig.connect(_on)` |
| `yield(...)` | `await ...` |
| `KinematicBody` / `Spatial` | `CharacterBody3D` / `Node3D` |
| `move_and_slide(vel)` | `velocity = vel; move_and_slide()` |
| `tool` | `@tool` |

## Aufbau
- Szene = wiederverwendbare Einheit (Spieler, Gegner, Waffe, UI-Element). Wurzel-Node bekommt das Skript.
- Komponenten als Kind-Nodes mit eigenem Skript (`HealthComponent`, `HitboxComponent`), verbunden über Signale.
- Zustände über eine einfache State Machine (`scripts/components/state_machine.gd` + `State`-Kinder) statt `if`-Ketten.
- Globale Kommunikation: `Events` (Autoload, Signal-Bus). Spielstand: `GameState`.
- Daten (Waffen, Gegnerwerte, Items) als eigene `Resource`-Klassen (`class_name WeaponData extends Resource`) in `.tres`.
- Gruppen für Abfragen (`add_to_group("enemies")`, `get_tree().get_nodes_in_group(...)`).

## Szenen erzeugen
Kleine `.tscn` darfst du von Hand schreiben (Format 3, ohne `uid`, ohne `load_steps`).
Für komplexe Szenen: per Skript bauen (`@tool`-Skript oder Godot-MCP `create_scene`/`add_node`/`save_scene`).

## Testen (nach jeder Änderung)
```
powershell -NoProfile -ExecutionPolicy Bypass -File tools/godot-test.ps1                 # Import + Parse
powershell -NoProfile -ExecutionPolicy Bypass -File tools/godot-test.ps1 -Run -Seconds 10
powershell -NoProfile -ExecutionPolicy Bypass -File tools/godot-test.ps1 -Script res://tests/run_tests.gd
```
Mit Godot-MCP (falls verbunden): `run_project` starten, `get_debug_output` lesen, `stop_project`.
Eine Szene gezielt testen: `tools/godot-test.ps1 -Run -Scene res://scenes/test/<name>.tscn`.
Für Features eine kleine Testszene in `scenes/test/` anlegen.

## Debug-Tipps
- `print_debug()`, `push_warning()`, `push_error()` landen im Log (`tools/logs/last.log`).
- `assert()` nur im Debug aktiv.
- Bei „Identifier not declared“: Autoload-Name/`class_name` prüfen, Projekt neu importieren (`godot-test.ps1`).
