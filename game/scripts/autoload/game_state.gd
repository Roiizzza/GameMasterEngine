extends Node
## Spielzustand + einfaches Speichern/Laden (user://save.json).

const SAVE_PATH := "user://save.json"

var data: Dictionary = {
	"version": 1,
	"inventory": {},
	"flags": {},
}

var paused: bool = false:
	set(value):
		paused = value
		get_tree().paused = value
		Events.game_paused.emit(value)


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		paused = not paused
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if paused else Input.MOUSE_MODE_CAPTURED


func add_item(item_id: StringName, amount: int = 1) -> void:
	var inv: Dictionary = data["inventory"]
	inv[item_id] = int(inv.get(item_id, 0)) + amount
	Events.item_collected.emit(item_id, amount)


func save_game() -> void:
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(data, "\t"))


func load_game() -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		return false
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(SAVE_PATH))
	if parsed is Dictionary:
		data = parsed
		return true
	return false
