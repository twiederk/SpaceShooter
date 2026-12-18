extends Node2D

signal enemy_destroyed(points: int, pos: Vector2)
signal enemy_fired(pos: Vector2)
signal wave_cleared

const Layout := preload("res://scripts/formation_layout.gd")
const WaveClassic := preload("res://resources/wave_classic.tres")

const ORIGIN := Vector2(240, 90)
const SWAY := 60.0
const SWAY_SPEED := 0.8

var player: Node2D
var config: Resource = WaveClassic
var enemies_alive := 0
var dive_cooldown := 3.0
var time := 0.0


func _ready() -> void:
	position = ORIGIN


func start_wave(wave_config: Resource = WaveClassic) -> void:
	config = wave_config
	var slots := Layout.slots(config.rows, config.cols, config.spacing)
	for i in slots.size():
		var enemy: Area2D = config.enemy_scene.instantiate()
		enemy.formation = self
		enemy.slot = slots[i]
		enemy.delay = i * 0.15
		enemy.points = config.points
		enemy.dive_speed = config.dive_speed
		enemy.destroyed.connect(_on_enemy_destroyed)
		enemy.fired.connect(func(pos: Vector2) -> void: enemy_fired.emit(pos))
		add_child(enemy)
		enemy.global_position = Vector2(ORIGIN.x + slots[i].x, -40.0)
		enemies_alive += 1
	dive_cooldown = 3.0


func _process(delta: float) -> void:
	time += delta
	position.x = ORIGIN.x + sin(time * SWAY_SPEED) * SWAY
	dive_cooldown -= delta
	if dive_cooldown <= 0.0:
		dive_cooldown = randf_range(config.dive_interval_min, config.dive_interval_max)
		var ready_enemies := get_children().filter(func(e: Node) -> bool: return e.state == e.State.FORMATION and not e.dead)
		if not ready_enemies.is_empty() and is_instance_valid(player):
			ready_enemies.pick_random().start_dive(player.position.x)


func _on_enemy_destroyed(points: int, pos: Vector2) -> void:
	enemies_alive -= 1
	enemy_destroyed.emit(points, pos)
	if enemies_alive <= 0:
		wave_cleared.emit()
