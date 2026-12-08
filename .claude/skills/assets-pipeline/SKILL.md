---
name: assets-pipeline
description: Wie 3D-Modelle, Texturen, Charaktere und Animationen ins Projekt kommen - glTF-Import, Mixamo-Animationen, PBR-Texturen, Material Maker, Modelle optimieren mit gltfpack, KI-3D-Modelle mit Hunyuan3D, Lizenzen. Laden bei Modellen, Texturen, Charakteren, Animationen, Assets.
---

# Asset-Pipeline

Die 5 zusätzlichen Werkzeuge (Ersatz für die im Reel nur angedeuteten Repos):
| Bereich | Werkzeug | Rolle |
|---|---|---|
| Texturen | **Material Maker** (RodZill4/material-maker) + ambientCG/Poly Haven | Prozedurale PBR-Texturen bzw. fertige CC0-Texturen |
| Charakter-Animation | **Mixamo** + Godot `AnimationTree` | Fertige Animationen, Blend-Trees, State Machines |
| Schnellere 3D-Modelle | **gltfpack / meshoptimizer** (zeux/meshoptimizer) + **Hunyuan3D-2** (optional) | Modelle verkleinern; KI-Modelle aus Bildern |
| Prozedurales Terrain | **ProtonScatter** (HungryProton/scatter) + Voxel-Generatoren | Vegetation und Felsen verteilen |
| „Custom Engine“ | entfällt | Godot ist die Engine. Eigene C++-Teile nur bei Bedarf als GDExtension |

## Modelle
- Format **glTF 2.0 Binary (`.glb`)** in `game/assets/models/<name>/`.
- Import-Suffixe aus Blender: `-col` (Kollision), `-convcol` (konvex), `-navmesh`, `-noimp`.
- LODs erzeugt Godot beim Import automatisch (meshoptimizer ist intern). Für sehr große Dateien vorher: `gltfpack -i in.glb -o out.glb -cc -tc`.
- Freie Modelle: Kenney, Quaternius (CC0, stilisiert), Poly Haven (realistisch), Sketchfab (Lizenz prüfen).
- KI-Modelle (Hunyuan3D-2, braucht NVIDIA-GPU mit viel VRAM) nur für Props, immer nachbearbeiten (Retopo/Decimate in Blender).

## Charaktere & Animation
1. Charakter in Mixamo laden (oder Mixamo-Charakter nehmen), Animationen „In Place“ herunterladen (FBX).
2. In Blender zusammenführen → als `.glb` exportieren (oder FBX direkt, Godot importiert FBX über ufbx).
3. In Godot: Import-Dialog → Animationen loopen, Root Motion bei Bedarf über `AnimationTree.root_motion_track`.
4. `AnimationTree` mit `AnimationNodeStateMachine` (Idle/Walk/Run/Jump/Attack), Bewegung über `BlendSpace1D/2D`.
5. Retargeting auf ein gemeinsames Skelett: `BoneMap` + `SkeletonProfileHumanoid` im Import-Dialog.

## Texturen
- PBR-Sets (Albedo, Normal OpenGL-Format, Roughness, AO) aus ambientCG/Poly Haven in 2K, für Handy 1K.
- Material Maker für eigene, kachelbare Materialien (Export für Godot).
- Normal Maps: Godot erwartet OpenGL (Y+). DirectX-Normals beim Import invertieren.

## Lizenzen
Jedes fremde Asset in `game/assets/CREDITS.md`: Name, Quelle (URL), Lizenz, Autor.
