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
