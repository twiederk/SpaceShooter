extends GutTest

const GameScene := preload("res://scenes/game.tscn")


func test_bullet_destroys_enemy_and_awards_points() -> void:
	var game: Node2D = add_child_autofree(GameScene.instantiate())
	await wait_physics_frames(2)
	var enemy: Area2D = game.formation.get_child(0)
	enemy.delay = 0.0
	enemy.global_position = Vector2(240, 300)
	enemy.state = enemy.State.DIVING
	enemy.dive_dir = Vector2.ZERO
	game._spawn_bullet(Vector2(240, 300), false)
	await wait_physics_frames(3)
	assert_eq(game.state.score, 100)
	assert_false(is_instance_valid(enemy))


func test_enemy_ramming_player_costs_a_life_then_game_over() -> void:
	var game: Node2D = add_child_autofree(GameScene.instantiate())
	await wait_physics_frames(2)
	for i in 3:
		var enemy: Area2D = game.formation.get_child(i)
		enemy.delay = 0.0
		enemy.global_position = game.player.global_position
		enemy.state = enemy.State.DIVING
		enemy.dive_dir = Vector2.ZERO
		await wait_physics_frames(3)
		assert_eq(game.state.lives, 2 - i)
		game.player.respawn()
		game.player.invulnerable_left = 0.0
	assert_true(game.game_over_box.visible)
	assert_eq(game.state.score, 0)


func test_escape_returns_to_main_menu() -> void:
	var game: Node2D = add_child_autofree(GameScene.instantiate())
	await wait_physics_frames(2)
	var requested: Array[String] = []
	game.scene_changer = func(path: String) -> void: requested.append(path)
	var event := InputEventAction.new()
	event.action = "ui_cancel"
	event.pressed = true
	Input.parse_input_event(event)
	await wait_physics_frames(2)
	assert_eq(requested, ["res://scenes/main_menu.tscn"])


func _fire_enemy_shot(game: Node2D) -> Area2D:
	var before := game.get_child_count()
	game._spawn_bullet(Vector2(100, 100), true)
	return game.get_child(before)


func test_yellow_wave_shots_are_yellow_and_faster_than_classic() -> void:
	var game: Node2D = add_child_autofree(GameScene.instantiate())
	await wait_physics_frames(2)
	var classic := _fire_enemy_shot(game)
	game.current_wave = preload("res://resources/wave_yellow.tres")
	var yellow := _fire_enemy_shot(game)
	assert_eq(classic.color, Color(1.0, 0.4, 0.3))
	assert_eq(classic.velocity.y, 350.0)
	assert_eq(yellow.color, Color(1, 0.9, 0.2, 1))
	assert_gt(yellow.velocity.y, classic.velocity.y)
