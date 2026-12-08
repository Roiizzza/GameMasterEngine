extends CanvasLayer
## Kleine Debug-Anzeige: FPS, Physik-Engine, Steuerungshinweise. F3 blendet sie ein/aus.

@onready var _label: Label = $Label


func _process(_delta: float) -> void:
	_label.text = "FPS: %d   Physik: %s\nWASD laufen · Shift sprinten · Leertaste springen · Esc Pause · F3 HUD" % [
		Engine.get_frames_per_second(),
		ProjectSettings.get_setting("physics/3d/physics_engine"),
	]


func _unhandled_key_input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if key and key.pressed and key.physical_keycode == KEY_F3:
		visible = not visible
