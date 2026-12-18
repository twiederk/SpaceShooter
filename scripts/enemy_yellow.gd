extends "res://scripts/enemy.gd"


func _draw() -> void:
	draw_colored_polygon(PackedVector2Array([Vector2(0, -14), Vector2(18, 0), Vector2(12, 14), Vector2(0, 8), Vector2(-12, 14), Vector2(-18, 0)]), Color(1.0, 0.9, 0.2))
	draw_circle(Vector2(0, 0), 4, Color.BLACK)
