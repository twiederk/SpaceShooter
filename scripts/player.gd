extends Area2D

signal shot(pos: Vector2)
signal hit

const SPEED := 320.0
const COOLDOWN := 0.25
const HALF_WIDTH := 20.0
const START_Y := 720.0
const INVULNERABLE_TIME := 2.0

var cooldown_left := 0.0
var invulnerable_left := 0.0
var alive := true


static func clamp_x(x: float, viewport_width: float) -> float:
	return clampf(x, HALF_WIDTH, viewport_width - HALF_WIDTH)


func _ready() -> void:
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(36, 40)
	shape.shape = rect
	add_child(shape)
	area_entered.connect(_on_area_entered)
	position = Vector2(240, START_Y)


func _process(delta: float) -> void:
	if not alive:
		return
	cooldown_left = maxf(cooldown_left - delta, 0.0)
	invulnerable_left = maxf(invulnerable_left - delta, 0.0)
	visible = invulnerable_left <= 0.0 or int(invulnerable_left * 10.0) % 2 == 0
	var dir := Input.get_axis("move_left", "move_right")
	position.x = clamp_x(position.x + dir * SPEED * delta, get_viewport_rect().size.x)
	if Input.is_action_pressed("shoot"):
		try_shoot()


func try_shoot() -> bool:
	if not alive or cooldown_left > 0.0:
		return false
	cooldown_left = COOLDOWN
	shot.emit(position + Vector2(0, -28))
	return true


func take_hit() -> void:
	if not alive or invulnerable_left > 0.0:
		return
	alive = false
	visible = false
	set_deferred("monitorable", false)
	hit.emit()


func respawn() -> void:
	position = Vector2(240, START_Y)
	alive = true
	visible = true
	invulnerable_left = INVULNERABLE_TIME
	monitorable = true


func _on_area_entered(area: Area2D) -> void:
	if not alive or invulnerable_left > 0.0:
		return
	if area.is_in_group("enemy"):
		area.explode(false)
		take_hit()
	elif area.is_in_group("enemy_bullet"):
		area.queue_free()
		take_hit()


func _draw() -> void:
	draw_colored_polygon(PackedVector2Array([Vector2(0, -22), Vector2(18, 18), Vector2(0, 8), Vector2(-18, 18)]), Color(0.4, 0.8, 1.0))
	draw_circle(Vector2(0, 0), 4, Color.WHITE)
