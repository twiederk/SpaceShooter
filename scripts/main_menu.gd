extends Control


@onready var _start_button: Button = %StartButton
@onready var _quit_button: Button = %QuitButton


func _ready() -> void:
	_start_button.pressed.connect(func() -> void: get_tree().change_scene_to_file("res://scenes/game.tscn"))
	_quit_button.pressed.connect(func() -> void: get_tree().quit())
	if OS.has_feature("web"):
		_quit_button.queue_free()
	_start_button.grab_focus()
