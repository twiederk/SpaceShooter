extends GutTest

const WaveCycle := preload("res://scripts/wave_cycle.gd")
const Layout := preload("res://scripts/formation_layout.gd")
const Classic := preload("res://resources/wave_classic.tres")
const Yellow := preload("res://resources/wave_yellow.tres")
const GameScene := preload("res://scenes/game.tscn")


func test_classic_config_matches_original_wave() -> void:
	assert_eq(Classic.rows, 3)
	assert_eq(Classic.cols, 6)
	assert_eq(Classic.spacing, Vector2(56, 48))
	assert_eq(Classic.dive_speed, 280.0)
	assert_eq(Classic.points, 100)


func test_cycle_alternates_and_wraps() -> void:
	var cycle := WaveCycle.new([Classic, Yellow])
	assert_eq(cycle.next_config(), Classic)
	assert_eq(cycle.next_config(), Yellow)
	assert_eq(cycle.next_config(), Classic)
	assert_eq(cycle.next_config(), Yellow)


func test_yellow_wave_differs_from_classic() -> void:
	assert_ne(Layout.slots(Yellow.rows, Yellow.cols, Yellow.spacing), Layout.slots(Classic.rows, Classic.cols, Classic.spacing))
	assert_gt(Yellow.dive_speed, Classic.dive_speed)
	assert_ne(Yellow.points, Classic.points)
	assert_ne(Yellow.enemy_scene, Classic.enemy_scene)


func test_yellow_formation_fits_screen_with_sway() -> void:
	var slots := Layout.slots(Yellow.rows, Yellow.cols, Yellow.spacing)
	var max_x := 0.0
	for s in slots:
		max_x = maxf(max_x, absf(s.x))
	assert_lt(240.0 + 0.0 + max_x + 60.0 + 18.0, 480.0)


func test_second_wave_spawns_yellow_and_awards_its_points() -> void:
	var game: Node2D = add_child_autofree(GameScene.instantiate())
	await wait_physics_frames(2)
	assert_eq(game.formation.get_child_count(), 18)
	for e in game.formation.get_children():
		e.explode(true)
	assert_eq(game.state.score, 1800)
	await wait_seconds(1.7)
	assert_eq(game.formation.get_child_count(), 14)
	var enemy: Area2D = game.formation.get_child(0)
	assert_eq(enemy.points, 200)
	assert_eq(enemy.dive_speed, 380.0)
	enemy.explode(true)
	assert_eq(game.state.score, 2000)
