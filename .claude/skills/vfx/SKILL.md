---
name: vfx
description: Visuelle Effekte - Effekseer-Partikel, GPUParticles3D, Decals, Shader-Effekte, Treffer-Feedback und Screen-Shake. Laden bei Explosionen, Magie, Staub, Feuer, Funken, Trefferwirkung oder "Game Feel".
---

# Effekte

## Effekseer (addons/effekseer)
- Effekte werden im **Effekseer-Editor** (kostenlos, https://effekseer.github.io) erstellt und als `.efkefc` gespeichert.
  Ablage: `game/assets/vfx/<name>/` inkl. Texturen.
- Abspielen in 3D:
```gdscript
var fx := EffekseerEmitter3D.new()
fx.effect = preload("res://assets/vfx/explosion/explosion.efkefc")
fx.autoplay = false
add_child(fx)
fx.global_position = pos
fx.play()
fx.finished.connect(fx.queue_free)
```
- Für häufige Effekte einen `VFX`-Autoload mit Pool und Funktion `spawn(name, pos, rot)` anlegen.
- Fehlen fertige Effekte: Effekseer-Beispiel-Effekte als Startpunkt nennen und bis dahin GPUParticles3D-Platzhalter nutzen.

## Godot-eigene Werkzeuge
- `GPUParticles3D` + `ParticleProcessMaterial`: Staub, Funken, Regen. `one_shot` für Einschläge.
- `Decal`: Einschusslöcher, Brandflecken, Fußspuren (Anzahl begrenzen).
- Shader: Auflösen (Dissolve mit Noise), Treffer-Blinken (`emission`), Schild-Fresnel.

## Game Feel (macht den „AAA“-Unterschied)
- Hit-Stop: 40–80 ms `Engine.time_scale = 0.05`, danach zurück.
- Screen-Shake mit Trauma-Wert (abklingend, Noise-basiert) auf der Kamera.
- Rückstoß, Treffer-Blinken, Partikel und Sound immer zusammen auslösen.
- Kamera-FOV beim Sprinten leicht erhöhen.
