---
name: performance
description: Performance messen und verbessern in Godot 4 - Profiler, Draw Calls, LOD, Sichtweiten, Occlusion Culling, MultiMesh, Pools, Physik- und Skript-Kosten. Laden bei Rucklern, niedriger FPS, großen Welten oder vor einem Release.
---

# Performance

## Erst messen
- Debugger → Profiler und Monitore (FPS, Frame Time, Draw Calls, Objekte, Physik-Zeit, Video-Speicher).
- Im Code: `Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)`.
- Ziel aus dem Plan (`tech.performance_targets`) einhalten. Immer im Release-Export auf Zielhardware testen.

## Rendering
- Gleiche Objekte vielfach: `MultiMeshInstance3D` (Gras, Felsen, Trümmer) statt vieler Nodes.
- Automatische Mesh-LODs (Import) + `visibility_range_end` für kleine Objekte.
- Occlusion Culling: `OccluderInstance3D` backen (Projekt-Einstellung aktivieren) für Städte/Innenräume.
- Schatten: wenige schattenwerfende Lichter, kleine Schatten-Distanz, Schattenatlas passend.
- Render-Scale + FSR 2 (`scaling_3d_mode`) als Qualitätsoption.
- Materialien teilen statt kopieren, Texturen komprimiert (VRAM-Komprimierung im Import).

## Skripte
- Teure Arbeit nicht jeden Frame: Timer, Staffelung, `set_physics_process(false)` für Schlafende.
- Objekt-Pools für Projektile, Effekte, Gegner (kein ständiges `instantiate`/`queue_free`).
- Schwere Berechnungen in `WorkerThreadPool` auslagern.
- Typisierte GDScript-Variablen sind schneller.

## Welt
- Streaming: Level in Abschnitte teilen, mit `ResourceLoader.load_threaded_request` nachladen.
- Terrain3D: LOD/Clipmap ist eingebaut, Sichtweite über Kamera-`far` und Nebel kaschieren.
- Voxel Tools: `view_distance` am `VoxelViewer`, LOD-Anzahl am `VoxelLodTerrain`.
