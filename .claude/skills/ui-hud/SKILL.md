---
name: ui-hud
description: HUD, Menüs und Touch-Steuerung in Godot 4 - Control-Layout, Themes, Skalierung, Datenbindung über Signale, Hauptmenü, Pause, Einstellungen und virtuelle Joysticks fürs Handy. Laden bei Interface, HUD, Menü, Buttons, Touch.
---

# HUD & UI

## Aufbau
- `scenes/ui/hud.tscn` als `CanvasLayer` (layer 10), darin `Control` mit Ankern (Full Rect).
- Positionen über Anker/Container (`MarginContainer`, `HBoxContainer`), nie feste Pixel. Die HUD-Positionen kommen aus dem Plan (top-left …).
- Ein gemeinsames `Theme` (`assets/ui/theme.tres`): Schrift, Farben aus der Plan-Palette, StyleBoxes. Schrift: frei lizenziert (Google Fonts, OFL).
- Daten nur über Signale (`Events.health_changed`), das HUD fragt nicht selbst den Spieler ab.

## Menüs
- Hauptmenü, Pause (`process_mode = PROCESS_MODE_WHEN_PAUSED`), Einstellungen (Grafik, Audio, Steuerung, Sprache), Ladebildschirm (`ResourceLoader.load_threaded_request`).
- Gamepad-Bedienung: `focus_neighbor_*` setzen, ersten Button `grab_focus()`.
- Übergänge mit `Tween` (Fade, Slide), 0.15–0.3 s.

## Handy / Touch
- Virtueller Joystick als eigene `Control`-Szene (linke Hälfte), Kamera-Wischen rechte Hälfte, Buttons rechts unten im Daumenbereich.
- Mindestgröße für Touch-Ziele ca. 48 dp (`DisplayServer.screen_get_scale()` beachten).
- Safe Area: `DisplayServer.get_display_safe_area()` für Notch/Rundungen.
- Touch-UI nur zeigen, wenn `DisplayServer.is_touchscreen_available()`.

## Lesbarkeit
- Kontrast: Textschatten oder Hintergrund-Panels über hellen Szenen.
- Barrierefreiheit: UI-Skalierung, Untertitel, Farbenblind-Optionen, Tastenbelegung ändern.
