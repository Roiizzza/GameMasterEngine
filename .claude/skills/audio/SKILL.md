---
name: audio
description: Sound und Musik in Godot 4 - Audio-Busse, 3D-Sound, Musik-Übergänge, Sound-Varianten und freie Quellen. Laden bei Sound, Musik, Atmosphäre, Audio-Einstellungen.
---

# Audio

- Busse: `Master` → `Music`, `SFX`, `Ambience`, `UI`, `Voice`. Lautstärke-Regler in den Einstellungen pro Bus (`AudioServer.set_bus_volume_db`, Werte linear → `linear_to_db`).
- 3D-Sounds: `AudioStreamPlayer3D` mit `max_distance`, `unit_size`, `attenuation_model`. Höhlen/Räume: Bus mit `AudioEffectReverb`.
- Varianten gegen Wiederholung: `AudioStreamRandomizer` (Pitch ±5 %, mehrere Samples).
- Musik: `Music`-Autoload mit zwei Playern und Crossfade per Tween; dynamische Musik über `AudioStreamInteractive` (Godot 4.3+) oder Lagen-Lautstärke nach Spannung.
- Formate: Musik/Ambience als `.ogg`, kurze SFX als `.wav`.
- Freie Quellen: Freesound.org (Lizenz je Datei prüfen, CC0 bevorzugen), Sonniss GDC Bundles, Kenney Audio, OpenGameArt.
  Jede Quelle in `game/assets/CREDITS.md` eintragen.
- Claude erzeugt keine Musik. Platzhalter: kurze generierte Töne (`AudioStreamGenerator`) oder stille Slots mit klaren Dateinamen.
