extends Control


@onready var _start_button: Button = %StartButton
@onready var _quit_button: Button = %QuitButton
@onready var _version_label: Label = %VersionLabel


func _ready() -> void:
	_version_label.text = "Version %s" % ProjectSettings.get_setting("application/config/version", "")
	_start_button.pressed.connect(func() -> void: get_tree().change_scene_to_file("res://scenes/game.tscn"))
	_quit_button.pressed.connect(func() -> void: get_tree().quit())
	if OS.has_feature("web"):
		_quit_button.queue_free()
	_start_button.grab_focus()
