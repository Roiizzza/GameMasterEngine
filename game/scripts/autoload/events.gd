extends Node
## Globaler Signal-Bus. Systeme kommunizieren ueber diese Signale statt ueber harte Verweise.

signal player_spawned(player: Node3D)
signal player_died
signal health_changed(current: float, maximum: float)
signal item_collected(item_id: StringName, amount: int)
signal objective_updated(text: String)
signal game_paused(paused: bool)
