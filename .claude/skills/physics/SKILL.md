---
name: physics
description: Physik mit Jolt in Godot 4 - Rigidbodies, Trümmer und Zerstörung, Fahrzeuge, Ragdolls, Joints, Kollisionsebenen und Performance. Laden bei allem, was fällt, rollt, kracht, fährt oder umgeworfen wird.
---

# Physik (Jolt)

Jolt ist aktiv über `physics/3d/physics_engine="Jolt Physics"` in `project.godot`. Prüfen mit dem Test `test_physics_engine_is_jolt`.

## Grundregeln
- **Kollisionsebenen** zentral festlegen und in `docs/DECISIONS.md` notieren, z. B. 1 Welt, 2 Spieler, 3 Gegner, 4 Trümmer, 5 Projektile, 6 Trigger.
- Bewegliche Körper nur mit konvexen Formen (Box, Kugel, Kapsel, `ConvexPolygonShape3D`). `ConcavePolygonShape3D` nur für statische Welt.
- Masse realistisch setzen (kg). Kleine schnelle Objekte: `continuous_cd = true`.
- Kräfte in `_physics_process` oder `_integrate_forces`, nie in `_process`.
- Impulse: `apply_central_impulse()`, Explosion: Körper in Radius sammeln (`PhysicsShapeQueryParameters3D` + `intersect_shape`) und Impuls mit Abfall nach Distanz.

## Trümmer und Zerstörung
- Vorab zerbrochene Meshes (Blender Cell Fracture) als Szene mit vielen `RigidBody3D`, beim Zerstören austauschen.
- Trümmer nach X Sekunden einschlafen lassen oder ausblenden und entfernen. Höchstzahl begrenzen (Pool, z. B. 200).
- Für Voxel-Einstürze: entfernte Voxel-Masse als wenige grobe Brocken spawnen, nicht pro Voxel.

## Ragdolls
- Skeleton3D → im Editor „Create Physical Skeleton“ → `PhysicalBoneSimulator3D` mit `PhysicalBone3D`.
- Aktivieren: `simulator.physical_bones_start_simulation()`. Für Treffer-Reaktionen nur Teilknochen simulieren.

## Fahrzeuge
- Einfach: `VehicleBody3D` + `VehicleWheel3D`.
- Arcade-Gefühl: eigener Raycast-Fahrzeug-Controller auf `RigidBody3D` (Federn pro Rad).

## Joints
`HingeJoint3D` (Türen), `SliderJoint3D`, `Generic6DOFJoint3D` (Ketten, Seile), `PinJoint3D`.

## Performance
- Physik-Ticks 60. Bei vielen Objekten: sleeping erlauben, einfache Formen, Ebenen-Masken eng setzen.
- Prüfen im Profiler (Physik-Zeit) und Anzahl aktiver Körper.
