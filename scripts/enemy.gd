extends Area2D

signal destroyed(points: int, pos: Vector2)
signal fired(pos: Vector2)

enum State { ENTERING, FORMATION, DIVING, RETURNING }

const POINTS := 100
const ENTER_SPEED := 300.0
const DIVE_SPEED := 280.0

var state := State.ENTERING
var slot := Vector2.ZERO
var formation: Node2D
var delay := 0.0
var dive_dir := Vector2.DOWN
var has_fired := false
var dead := false


func _ready() -> void:
	add_to_group("enemy")
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(32, 28)
	shape.shape = rect
	add_child(shape)


func _process(delta: float) -> void:
	if delay > 0.0:
		delay -= delta
		return
	var target := formation.global_position + slot
	match state:
		State.ENTERING, State.RETURNING:
			global_position = global_position.move_toward(target, ENTER_SPEED * delta)
			if global_position.is_equal_approx(target):
				state = State.FORMATION
		State.FORMATION:
			global_position = target
		State.DIVING:
			global_position += dive_dir * DIVE_SPEED * delta
			if not has_fired and global_position.y > 250.0:
				has_fired = true
				fired.emit(global_position + Vector2(0, 18))
			if global_position.y > 840.0:
				global_position = Vector2(target.x, -40.0)
				state = State.RETURNING


func start_dive(player_x: float) -> void:
	state = State.DIVING
	has_fired = false
	dive_dir = Vector2(player_x - global_position.x, 600.0).normalized()


func explode(award_points: bool) -> void:
	if dead:
		return
	dead = true
	destroyed.emit(POINTS if award_points else 0, global_position)
	queue_free()


func _draw() -> void:
	draw_colored_polygon(PackedVector2Array([Vector2(-16, -10), Vector2(16, -10), Vector2(10, 12), Vector2(0, 6), Vector2(-10, 12)]), Color(0.9, 0.3, 0.4))
	draw_circle(Vector2(0, -2), 4, Color.BLACK)
