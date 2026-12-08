extends SceneTree
## Headless-Tests. Start: tools/godot-test.ps1 -Script res://tests/run_tests.gd
## Neue Tests als Methoden "test_*" ergaenzen. Exit-Code 0 = alles gruen.

var _failed: int = 0
var _passed: int = 0


func _init() -> void:
	for m in get_method_list():
		var name: String = m["name"]
		if name.begins_with("test_"):
			call(name)
	print("TESTS: %d ok, %d fehlgeschlagen" % [_passed, _failed])
	quit(1 if _failed > 0 else 0)


func check(cond: bool, msg: String) -> void:
	if cond:
		_passed += 1
	else:
		_failed += 1
		push_error("TEST FEHLGESCHLAGEN: " + msg)


func test_main_scene_loads() -> void:
	var path: String = ProjectSettings.get_setting("application/run/main_scene")
	var packed := load(path) as PackedScene
	check(packed != null, "Hauptszene laedt: " + path)
	if packed:
		var inst := packed.instantiate()
		check(inst != null, "Hauptszene instanziierbar")
		inst.free()


func test_physics_engine_is_jolt() -> void:
	var engine := str(ProjectSettings.get_setting("physics/3d/physics_engine"))
	check(engine.to_lower().contains("jolt"), "Jolt Physics aktiv (ist: %s)" % engine)


func test_voxel_tools_available() -> void:
	check(ClassDB.class_exists("VoxelTerrain"), "Voxel Tools im Engine-Build vorhanden")


func test_terrain3d_available() -> void:
	check(ClassDB.class_exists("Terrain3D"), "Terrain3D-Extension geladen")
