---
name: mobile
description: Spiele fürs Handy (Android, iOS) mit Godot 4 - Mobile-Renderer, Touch-Steuerung, Leistung und Akku, Bildschirmformate und Export. Laden, wenn das Spiel aufs Handy soll oder für beide Plattformen gebaut wird.
---

# Handy

## Projekt
- Renderer: `rendering/renderer/rendering_method="mobile"` (bei PC+Handy: Forward+ für PC, Mobile per Feature-Tag-Override `rendering/renderer/rendering_method.mobile`).
- Ausrichtung im Plan festlegen (`display/window/handheld/orientation`).
- Stretch: `canvas_items` + `expand`, UI mit Ankern (siehe Skill `ui-hud`).

## Grafik-Budget (Mittelklasse-Handy, 30–60 FPS)
- Keine SDFGI/volumetrischen Nebel. Licht über LightmapGI oder einfaches Ambient + 1 Sonne.
- Wenige Echtzeit-Lichter, kleine Schatten-Distanz, MSAA 2x statt teurer Post-Effekte.
- Texturen 1K, Draw Calls < 300, Dreiecke im Bild < 300k.
- `Engine.max_fps = 60` oder 30 für Akku. Hitze testen (10 Minuten Dauerlauf).

## Steuerung
- Virtueller Stick + Buttons (Skill `ui-hud`), Gyro optional (`Input.get_gyroscope()`).
- Kurze Sessions, Pause bei `NOTIFICATION_APPLICATION_PAUSED`, automatisch speichern.

## Export Android (Anleitung für den Nutzer)
1. In Godot: Editor → Export-Vorlagen herunterladen (beim Zylann-Build: passende Vorlagen von dessen Release-Seite).
2. Android: Android-SDK + JDK 17 installieren, Pfade in den Editor-Einstellungen eintragen, Debug-Keystore erzeugen lassen.
3. Projekt → Export → Android hinzufügen → per USB auf das Handy (Entwickleroptionen + USB-Debugging an).
Hinweis: GDExtensions (Terrain3D, Effekseer) brauchen Android-Binaries. Terrain3D und Effekseer liefern sie mit,
Voxel Tools braucht passende Export-Vorlagen des Zylann-Builds. Vor dem Bau prüfen und dem Nutzer sagen.
