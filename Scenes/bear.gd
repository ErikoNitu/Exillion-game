extends Area2D

## Folder of the Ren'Py build, relative to the project root (in the editor)
## or to the folder holding the game executable (in an exported build).
@export var renpy_dir: String = "Ren'Py/END_GAME-1.0-pc/END_GAME-1.0-pc"
@export var renpy_game_name: String = "END_GAME"

var _triggered := false

func _on_body_entered(body: Node2D) -> void:
	if _triggered or not body.is_in_group("player"):
		return
	_triggered = true
	_launch_renpy()
	# Reloading inside a physics callback is not allowed; do it after this frame.
	get_tree().reload_current_scene.call_deferred()

func _base_dir() -> String:
	if OS.has_feature("editor"):
		return ProjectSettings.globalize_path("res://")
	var exe_dir := OS.get_executable_path().get_base_dir()
	# On macOS the executable lives in Game.app/Contents/MacOS; step outside the bundle.
	if OS.get_name() == "macOS" and exe_dir.ends_with(".app/Contents/MacOS"):
		exe_dir = exe_dir.get_base_dir().get_base_dir().get_base_dir()
	return exe_dir

func _launch_renpy() -> void:
	var dir := _base_dir().path_join(renpy_dir)
	var pid := -1
	match OS.get_name():
		"Windows":
			var exe := dir.path_join(renpy_game_name + ".exe")
			if FileAccess.file_exists(exe):
				pid = OS.create_process(exe, [])
		"macOS":
			var app := dir.path_join(renpy_game_name + ".app")
			if DirAccess.dir_exists_absolute(app):
				pid = OS.create_process("open", [app])
		_:
			var sh := dir.path_join(renpy_game_name + ".sh")
			if FileAccess.file_exists(sh):
				pid = OS.create_process("sh", [sh])
	if pid == -1:
		push_error("Could not launch the Ren'Py game from: " + dir +
			" (is there a build for " + OS.get_name() + " in that folder?)")
