---
name: terrain
description: Gelände mit Terrain3D (große Heightmap-Welten) und Voxel Tools (zerstörbares Gelände, Höhlen, Graben) sowie prozedurale Vegetation mit ProtonScatter. Laden bei Welt, Landschaft, Insel, Höhlen, Graben, Zerstörung, prozeduralem Gelände.
---

# Gelände

## Was wofür
| Bedarf | Werkzeug |
|---|---|
| Große offene Landschaft, bis 65 km, schnelles Rendering | **Terrain3D** |
| Überhänge, Höhlen, Graben, Explosionskrater, Minecraft-artig | **Voxel Tools** |
| Bäume, Gras, Felsen verteilen | **ProtonScatter** oder Terrain3D-Instancer |
Kombination: Terrain3D für die Oberfläche, Voxel Tools in abgegrenzten Bereichen (Höhlen, Minen) mit Übergang über Eingänge/Schächte.

## Terrain3D (GDExtension, `addons/terrain_3d`)
- Node `Terrain3D` in die Szene, `data_directory` auf einen Ordner setzen (z. B. `res://levels/island_terrain/`).
- Texturen: `Terrain3DAssets` mit `Terrain3DTextureAsset` (Albedo+Height, Normal+Roughness gepackt, siehe Terrain3D-Doku „Texture Prep“).
- Höhe abfragen: `terrain.data.get_height(global_pos)` (gibt NaN in Löchern).
- Kollision ist eingebaut (Einstellung `collision_mode`).
- Sculpting und Malen macht der Nutzer im Editor. Prozedural: Heightmap-Bild erzeugen und importieren (`data.import_images`).
- Doku bei Unsicherheit: https://terrain3d.readthedocs.io

## Voxel Tools (im Zylann-Engine-Build)
Grundgerüst:
- `VoxelLodTerrain` (große, glatte Welten mit LOD) oder `VoxelTerrain` (kleiner, auch blocky).
- Mesher: `VoxelMesherTransvoxel` (glatt) oder `VoxelMesherBlocky` (Würfel).
- Generator: `VoxelGeneratorGraph` (Höhlen mit Noise, im Editor als Graph) oder `VoxelGeneratorNoise`.
- **`VoxelViewer`** als Kind des Spielers/der Kamera, sonst wird nichts geladen.
- Kollision: `generate_collisions = true` am Terrain.

Graben/Bauen:
```gdscript
@onready var terrain: VoxelLodTerrain = $VoxelLodTerrain
func dig(at: Vector3, radius: float) -> void:
	var vt := terrain.get_voxel_tool()
	vt.channel = VoxelBuffer.CHANNEL_SDF
	vt.mode = VoxelTool.MODE_REMOVE
	vt.do_sphere(at, radius)
```
Treffer: `vt.raycast(origin, direction, max_distance)` → `VoxelRaycastResult` (`position`, `previous_position`).
Nach Änderungen: Signal/Event senden, damit Navigation (Skill `ai-navigation`) und Stabilitäts-Logik reagieren.
Persistenz: `VoxelStreamSQLite` am Terrain für gespeicherte Änderungen.
Doku: https://voxel-tools.readthedocs.io (API je nach Build-Version prüfen).

## ProtonScatter
`ProtonScatter`-Node + `ScatterItem` (Mesh/Szene) + `ScatterShape` (Bereich). Modifier: zufällig, Projektion auf Boden, Abstand.
Für viele Objekte im Spiel MultiMesh-Ausgabe nutzen.
