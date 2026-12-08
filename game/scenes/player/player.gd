extends CharacterBody3D
## Third-Person-Spieler: Maus/Gamepad-Kamera, Laufen, Sprinten, Springen, schubst Physik-Objekte (Jolt).

@export_group("Bewegung")
@export var walk_speed: float = 5.0
@export var sprint_speed: float = 9.0
@export var acceleration: float = 12.0
@export var air_control: float = 0.3
@export var jump_velocity: float = 5.5
@export var push_force: float = 1.5

@export_group("Kamera")
@export var mouse_sensitivity: float = 0.0025
@export var pad_look_speed: float = 2.5
@export var min_pitch: float = deg_to_rad(-70.0)
@export var max_pitch: float = deg_to_rad(40.0)

@onready var _pivot: Node3D = $CameraPivot
@onready var _arm: SpringArm3D = $CameraPivot/SpringArm3D
@onready var _body: Node3D = $Body

var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")


func _ready() -> void:
	_arm.add_excluded_object(get_rid())
	if DisplayServer.get_name() != "headless":
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	Events.player_spawned.emit(self)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var motion := event as InputEventMouseMotion
		_rotate_camera(-motion.relative.x * mouse_sensitivity, -motion.relative.y * mouse_sensitivity)


func _rotate_camera(yaw: float, pitch: float) -> void:
	_pivot.rotation.y += yaw
	_pivot.rotation.x = clampf(_pivot.rotation.x + pitch, min_pitch, max_pitch)


func _physics_process(delta: float) -> void:
	var look := Input.get_vector("look_left", "look_right", "look_up", "look_down")
	if look != Vector2.ZERO:
		_rotate_camera(-look.x * pad_look_speed * delta, -look.y * pad_look_speed * delta)

	if not is_on_floor():
		velocity.y -= _gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity

	var input := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var basis_yaw := Basis(Vector3.UP, _pivot.rotation.y)
	var dir := (basis_yaw * Vector3(input.x, 0.0, input.y)).normalized()
	var speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	var control := 1.0 if is_on_floor() else air_control

	var target := dir * speed
	velocity.x = lerpf(velocity.x, target.x, acceleration * control * delta)
	velocity.z = lerpf(velocity.z, target.z, acceleration * control * delta)

	if dir.length_squared() > 0.01:
		var target_yaw := atan2(-dir.x, -dir.z)
		_body.rotation.y = lerp_angle(_body.rotation.y, target_yaw, 10.0 * delta)

	move_and_slide()
	_push_bodies()


func _push_bodies() -> void:
	for i in get_slide_collision_count():
		var col := get_slide_collision(i)
		var rb := col.get_collider() as RigidBody3D
		if rb:
			var push_dir := -col.get_normal()
			push_dir.y = 0.0
			rb.apply_central_impulse(push_dir.normalized() * push_force)
