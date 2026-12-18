extends Node2D

const HEIGHT := 800.0
const SPEED := 60.0

var stars: Array[Vector3] = []
var scroll := 0.0


func _ready() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 42
	for i in 70:
		stars.append(Vector3(rng.randf_range(0, 480), rng.randf_range(0, HEIGHT), rng.randf_range(1, 2.5)))


func _process(delta: float) -> void:
	scroll = fmod(scroll + SPEED * delta, HEIGHT)
	queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(0, 0, 480, HEIGHT), Color(0.03, 0.03, 0.1))
	for star in stars:
		var y := fmod(star.y + scroll, HEIGHT)
		draw_circle(Vector2(star.x, y), star.z, Color(1, 1, 1, 0.8))
