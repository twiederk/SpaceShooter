extends Node2D

const DURATION := 0.5

var age := 0.0
var radius_max := 36.0


func _process(delta: float) -> void:
	age += delta
	if age >= DURATION:
		queue_free()
	queue_redraw()


func _draw() -> void:
	var t := age / DURATION
	draw_circle(Vector2.ZERO, radius_max * t, Color(1.0, 0.6, 0.1, 1.0 - t))
	draw_circle(Vector2.ZERO, radius_max * t * 0.5, Color(1.0, 1.0, 0.6, 1.0 - t))
