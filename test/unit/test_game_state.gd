extends GutTest

const GameState := preload("res://scripts/game_state.gd")


func test_starts_with_three_lives_and_zero_score() -> void:
	var s := GameState.new()
	assert_eq(s.lives, 3)
	assert_eq(s.score, 0)


func test_add_score_accumulates_and_emits() -> void:
	var s := GameState.new()
	watch_signals(s)
	s.add_score(100)
	s.add_score(100)
	assert_eq(s.score, 200)
	assert_signal_emit_count(s, "score_changed", 2)


func test_lose_life_decrements() -> void:
	var s := GameState.new()
	watch_signals(s)
	s.lose_life()
	assert_eq(s.lives, 2)
	assert_signal_not_emitted(s, "game_over")


func test_game_over_after_third_life() -> void:
	var s := GameState.new()
	watch_signals(s)
	for i in 3:
		s.lose_life()
	assert_eq(s.lives, 0)
	assert_signal_emit_count(s, "game_over", 1)
	s.lose_life()
	assert_eq(s.lives, 0)
	assert_signal_emit_count(s, "game_over", 1)


func test_no_score_after_game_over() -> void:
	var s := GameState.new()
	for i in 3:
		s.lose_life()
	s.add_score(100)
	assert_eq(s.score, 0)
