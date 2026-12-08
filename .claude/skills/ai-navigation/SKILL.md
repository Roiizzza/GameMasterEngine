---
name: ai-navigation
description: Gegner-KI und Wegfindung mit Godot NavigationServer3D (Recast) - Navmesh backen, NavigationAgent3D, Ausweichen, Navmesh zur Laufzeit neu bauen (z. B. nach Voxel-Graben), State Machines und Wahrnehmung. Laden bei Gegnern, NPCs, Begleitern, Wegfindung.
---

# KI & Navigation (Recast über NavigationServer3D)

## Statisches Level
1. `NavigationRegion3D` mit `NavigationMesh` als Elternteil der Level-Geometrie.
2. Agent-Werte im NavigationMesh passend zum Gegner: `agent_radius`, `agent_height`, `agent_max_climb`, `agent_max_slope`.
3. Backen: im Editor oder `region.bake_navigation_mesh()` (läuft im Hintergrund, Signal `bake_finished`).

## Gegner bewegen
```gdscript
@onready var agent: NavigationAgent3D = $NavigationAgent3D
func _physics_process(delta: float) -> void:
	if agent.is_navigation_finished(): return
	var next := agent.get_next_path_position()
	var dir := (next - global_position).normalized()
	velocity = velocity.lerp(dir * speed, 8.0 * delta)
	move_and_slide()
# Ziel setzen (nicht jeden Frame, z. B. alle 0.2 s):  agent.target_position = player.global_position
```
Ausweichen untereinander: `agent.avoidance_enabled = true`, dann `velocity_computed`-Signal nutzen.

## Navmesh zur Laufzeit (veränderliches Gelände, Voxel)
- Welt in Kacheln/Regionen aufteilen (z. B. 32×32 m), je eine `NavigationRegion3D`.
- Nach Gelände-Änderung nur betroffene Region neu bauen, gedrosselt (max. 1 Rebake pro Region alle ~0.5 s):
```gdscript
var src := NavigationMeshSourceGeometryData3D.new()
NavigationServer3D.parse_source_geometry_data(nav_mesh, src, region_root)
NavigationServer3D.bake_from_source_geometry_data_async(nav_mesh, src, func(): region.navigation_mesh = nav_mesh)
```
- Für Voxel-Gelände: Kollisions- oder Mesh-Geometrie der Region muss als Quelle lesbar sein (`geometry_parsed_geometry_type`).
  Alternative bei vielen Änderungen: Gegner mit Steering + Raycasts plus grober Navmesh-Grundstruktur.

## Verhalten
- State Machine: Idle → Patrol → Alert → Chase → Attack → Flee/Search.
- Wahrnehmung: Sichtkegel (Winkel + Raycast gegen Welt-Ebene), Hören (Events mit Lautstärke/Radius).
- Gruppen-KI: einfacher Koordinator (max. N Angreifer gleichzeitig, Rest umkreist).
- Ziel-Updates und Wahrnehmung zeitlich staffeln (Timer mit Zufalls-Offset), nicht jeden Frame für alle Gegner.
