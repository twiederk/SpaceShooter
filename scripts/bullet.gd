extends Area2D

var hostile := false
var velocity := Vector2(0, -600)
var color := Color(1.0, 0.4, 0.3)


func _ready() -> void:
	add_to_group("enemy_bullet" if hostile else "player_bullet")
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(6, 16)
	shape.shape = rect
	add_child(shape)
	area_entered.connect(_on_area_entered)


func _process(delta: float) -> void:
	position += velocity * delta
	if position.y < -30 or position.y > 830:
		queue_free()


func _on_area_entered(area: Area2D) -> void:
	if not hostile and area.is_in_group("enemy"):
		area.explode(true)
		queue_free()


func _draw() -> void:
	var draw_color := color if hostile else Color(1.0, 1.0, 0.4)
	draw_rect(Rect2(-3, -8, 6, 16), draw_color)
