extends RefCounted

signal score_changed(score: int)
signal lives_changed(lives: int)
signal game_over

const START_LIVES := 3

var score := 0
var lives := START_LIVES


func add_score(points: int) -> void:
	if lives <= 0 or points <= 0:
		return
	score += points
	score_changed.emit(score)


func lose_life() -> void:
	if lives <= 0:
		return
	lives -= 1
	lives_changed.emit(lives)
	if lives == 0:
		game_over.emit()
