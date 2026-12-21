extends Node2D

const GameState := preload("res://scripts/game_state.gd")
const BackgroundScript := preload("res://scripts/background.gd")
const PlayerScene := preload("res://scenes/player.tscn")
const BulletScene := preload("res://scenes/bullet.tscn")
const ExplosionScene := preload("res://scenes/explosion.tscn")
const FormationScene := preload("res://scenes/formation.tscn")
const WaveCycle := preload("res://scripts/wave_cycle.gd")

var state := GameState.new()
var waves := WaveCycle.new([
	preload("res://resources/wave_classic.tres"),
	preload("res://resources/wave_yellow.tres"),
])
var player: Area2D
var current_wave: Resource
var formation: Node2D
var score_label: Label
var lives_label: Label
var game_over_box: Control
var final_score_label: Label
# Replaceable so tests can observe the scene change without leaving the test scene.
var scene_changer: Callable = func(path: String) -> void: get_tree().change_scene_to_file(path)


func _ready() -> void:
	var background := Node2D.new()
	background.set_script(BackgroundScript)
	add_child(background)

	player = PlayerScene.instantiate()
	add_child(player)
	player.shot.connect(_on_player_shot)
	player.hit.connect(_on_player_hit)

	formation = FormationScene.instantiate()
	formation.player = player
	add_child(formation)
	formation.enemy_destroyed.connect(_on_enemy_destroyed)
	formation.enemy_fired.connect(_spawn_bullet.bind(true))
	formation.wave_cleared.connect(_on_wave_cleared)
	_start_next_wave()

	_build_hud()
	state.score_changed.connect(func(s: int) -> void: score_label.text = "Score: %d" % s)
	state.lives_changed.connect(func(l: int) -> void: lives_label.text = "Ships: %d" % l)
	state.game_over.connect(_on_game_over)


func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	score_label = Label.new()
	score_label.text = "Score: 0"
	score_label.position = Vector2(12, 8)
	layer.add_child(score_label)
	lives_label = Label.new()
	lives_label.text = "Ships: %d" % state.lives
	lives_label.position = Vector2(380, 8)
	layer.add_child(lives_label)

	game_over_box = VBoxContainer.new()
	game_over_box.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	game_over_box.alignment = BoxContainer.ALIGNMENT_CENTER
	game_over_box.visible = false
	layer.add_child(game_over_box)
	var title := Label.new()
	title.text = "GAME OVER"
	title.add_theme_font_size_override("font_size", 48)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	game_over_box.add_child(title)
	final_score_label = Label.new()
	final_score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	game_over_box.add_child(final_score_label)
	var back := Button.new()
	back.text = "Main Menu"
	back.pressed.connect(_return_to_menu)
	game_over_box.add_child(back)
	game_over_box.set_meta("button", back)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_return_to_menu()


func _return_to_menu() -> void:
	scene_changer.call("res://scenes/main_menu.tscn")


func _start_next_wave() -> void:
	current_wave = waves.next_config()
	formation.start_wave(current_wave)


func _spawn_bullet(pos: Vector2, hostile: bool) -> void:
	var bullet := BulletScene.instantiate()
	bullet.hostile = hostile
	if hostile:
		bullet.velocity = Vector2(0, current_wave.shot_speed)
		bullet.color = current_wave.shot_color
	bullet.position = pos
	add_child(bullet)


func _spawn_explosion(pos: Vector2) -> void:
	var explosion := ExplosionScene.instantiate()
	explosion.position = pos
	add_child(explosion)


func _on_player_shot(pos: Vector2) -> void:
	_spawn_bullet(pos, false)


func _on_enemy_destroyed(points: int, pos: Vector2) -> void:
	state.add_score(points)
	_spawn_explosion(pos)


func _on_player_hit() -> void:
	_spawn_explosion(player.position)
	state.lose_life()
	if state.lives > 0:
		get_tree().create_timer(1.0).timeout.connect(player.respawn)


func _on_wave_cleared() -> void:
	await get_tree().create_timer(1.5).timeout
	if state.lives > 0:
		_start_next_wave()


func _on_game_over() -> void:
	formation.process_mode = Node.PROCESS_MODE_DISABLED
	final_score_label.text = "Final score: %d" % state.score
	game_over_box.visible = true
	(game_over_box.get_meta("button") as Button).grab_focus()
