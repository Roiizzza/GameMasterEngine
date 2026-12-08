---
name: lighting-graphics
description: Licht, Schatten, Global Illumination, Nebel, Himmel, Post-Processing und Materialien in Godot 4 für einen hochwertigen Look auf PC und Handy. Laden bei Grafik, Beleuchtung, Stimmung, Atmosphäre, Look-Verbesserung.
---

# Licht & Grafik

## Renderer
- PC: **Forward+** (alle Features). Handy: **Mobile** (kein SDFGI, kein volumetrischer Nebel, wenige Echtzeit-Lichter).

## Global Illumination (eine wählen)
| Technik | Wann |
|---|---|
| **SDFGI** | Große, offene Welten, dynamisch, nur Forward+ |
| **VoxelGI** | Innenräume/abgegrenzte Bereiche, gute Qualität, backen nötig |
| **LightmapGI** | Statische Level, beste Qualität und Leistung, auch Handy |
| Nur Ambient + SSAO/SSIL | Prozedurale/zerstörbare Welten, schwache Geräte |
Zerstörbare Voxel-Welten: kein Lightmap, lieber SDFGI (PC) oder Ambient + SSIL.

## Environment (WorldEnvironment)
- Tonemap **AgX** oder **ACES**, Weißwert anpassen. Exposure bewusst setzen.
- Himmel: `ProceduralSkyMaterial` oder HDRI von Poly Haven (`PanoramaSkyMaterial`).
- SSAO + SSIL für Tiefe, Glow nur auf hellen Stellen (Threshold > 1).
- **Volumetrischer Nebel** (Forward+): `volumetric_fog_enabled`, Dichte niedrig (0.01–0.03), Lichtstrahlen über `light_volumetric_fog_energy` am Licht.
- Farbstimmung über `adjustment_*` oder eine Color-Correction-LUT.

## Lichter
- Eine `DirectionalLight3D` als Sonne/Mond mit Schatten. `directional_shadow_max_distance` so klein wie möglich.
- Tag-Nacht: Sonne rotieren, Himmelsfarben und Energie per `Curve`/`Gradient` animieren.
- Punkt-/Spotlichter: Schatten nur, wo nötig. Reichweite begrenzen. Emissive Materialien + Glow für viele „Lichtquellen“ ohne Kosten.
- `ReflectionProbe` in Innenräumen gegen falsche Himmelsspiegelung.

## Materialien
- PBR-Texturen (ambientCG/Poly Haven) mit Albedo, Normal, Roughness, AO. Triplanar für Gelände/Felsen ohne UVs.
- Detail-Normal-Maps und leichte Farbvariation verhindern „Plastik-Look“.
- Anisotrope Filterung ist im Projekt auf 4× gesetzt.

## Qualitätsstufen
Ein `GraphicsSettings`-Autoload mit Niedrig/Mittel/Hoch/Ultra (Schattenauflösung, GI an/aus, SSAO, Sichtweite, Render-Scale/FSR 2).
