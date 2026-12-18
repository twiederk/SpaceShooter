extends GutTest

const Player := preload("res://scripts/player.gd")


func test_clamp_x_keeps_ship_on_screen() -> void:
	assert_eq(Player.clamp_x(-50.0, 480.0), Player.HALF_WIDTH)
	assert_eq(Player.clamp_x(1000.0, 480.0), 480.0 - Player.HALF_WIDTH)
	assert_eq(Player.clamp_x(240.0, 480.0), 240.0)


func test_shoot_respects_cooldown() -> void:
	var p: Area2D = add_child_autofree(Player.new())
	watch_signals(p)
	assert_true(p.try_shoot())
	assert_false(p.try_shoot())
	assert_signal_emit_count(p, "shot", 1)
	p.cooldown_left = 0.0
	assert_true(p.try_shoot())


func test_cannot_shoot_when_destroyed() -> void:
	var p: Area2D = add_child_autofree(Player.new())
	p.take_hit()
	assert_false(p.try_shoot())


func test_hit_emits_once_and_respawn_grants_invulnerability() -> void:
	var p: Area2D = add_child_autofree(Player.new())
	watch_signals(p)
	p.take_hit()
	p.take_hit()
	assert_signal_emit_count(p, "hit", 1)
	p.respawn()
	assert_true(p.alive)
	p.take_hit()
	assert_signal_emit_count(p, "hit", 1)
