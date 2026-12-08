extends Node
## Legt die Standard-Steuerung per Code an (Tastatur, Maus, Gamepad).
## Vorteil: keine fehleranfaellige Input-Map in project.godot. Neue Aktionen hier ergaenzen.

const KEYS: Dictionary = {
	"move_forward": [KEY_W, KEY_UP],
	"move_back": [KEY_S, KEY_DOWN],
	"move_left": [KEY_A, KEY_LEFT],
	"move_right": [KEY_D, KEY_RIGHT],
	"jump": [KEY_SPACE],
	"sprint": [KEY_SHIFT],
	"interact": [KEY_E],
	"pause": [KEY_ESCAPE],
}

const PAD_BUTTONS: Dictionary = {
	"jump": JOY_BUTTON_A,
	"interact": JOY_BUTTON_X,
	"sprint": JOY_BUTTON_LEFT_STICK,
	"pause": JOY_BUTTON_START,
}

const PAD_AXES: Dictionary = {
	"move_forward": [JOY_AXIS_LEFT_Y, -1.0],
	"move_back": [JOY_AXIS_LEFT_Y, 1.0],
	"move_left": [JOY_AXIS_LEFT_X, -1.0],
	"move_right": [JOY_AXIS_LEFT_X, 1.0],
	"look_up": [JOY_AXIS_RIGHT_Y, -1.0],
	"look_down": [JOY_AXIS_RIGHT_Y, 1.0],
	"look_left": [JOY_AXIS_RIGHT_X, -1.0],
	"look_right": [JOY_AXIS_RIGHT_X, 1.0],
}


func _ready() -> void:
	for action: String in KEYS:
		_ensure(action)
		for key: int in KEYS[action]:
			var ev := InputEventKey.new()
			ev.physical_keycode = key as Key
			InputMap.action_add_event(action, ev)
	for action: String in PAD_BUTTONS:
		_ensure(action)
		var jb := InputEventJoypadButton.new()
		jb.button_index = PAD_BUTTONS[action] as JoyButton
		InputMap.action_add_event(action, jb)
	for action: String in PAD_AXES:
		_ensure(action)
		var jm := InputEventJoypadMotion.new()
		jm.axis = PAD_AXES[action][0] as JoyAxis
		jm.axis_value = PAD_AXES[action][1]
		InputMap.action_add_event(action, jm)
	_ensure("attack")
	var mb := InputEventMouseButton.new()
	mb.button_index = MOUSE_BUTTON_LEFT
	InputMap.action_add_event("attack", mb)


func _ensure(action: String) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action, 0.2)
