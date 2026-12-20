class_name Obstacle extends Area2D

@export var spinning: bool = false
@export var track_player: bool = false

@export_group("Projectiles")
@export var attack_player: bool = false
@export var projectile: PackedScene
@export var ticks_per_projectile: int = 1
@export var tracking_projectile: bool = false
@export_group("")

@export var follow_player: bool = false
@export var speed: int = 0
@export var starting_health: int = 100

@export_group("Fly To")
@export var fly_to: bool = false
@export var fly_to_target: Vector2
@export_group("")

@onready var level: Level = Global.get_current_level()
@onready var health: int = starting_health

var projectile_tick: int = 0

func _physics_process(_delta: float) -> void:
	if level.paused: return
	
	var player = level.player
	if spinning:
		rotation_degrees += 1
	if track_player:
		look_at(player.global_position)
	if attack_player and projectile:
		if projectile_tick == ticks_per_projectile:
			var sprite: Projectile = projectile.instantiate()
			if tracking_projectile:
				sprite.set_tracking(player)
			else:
				sprite.set_direction(global_position.angle_to_point(player.global_position))
			sprite.set_source(self)
			get_parent().add_child(sprite)
			projectile_tick = 0
		projectile_tick += 1
	if follow_player:
		move_towards(player.global_position)
	if fly_to:
		move_towards(fly_to_target)

func move_towards(to: Vector2) -> void:
	if global_position.x - to.x > speed:
		global_position.x -= speed
	elif to.x - global_position.x > speed:
		global_position.x += speed
	if global_position.y - to.y > speed:
		global_position.y -= speed
	elif to.y - global_position.y > speed:
		global_position.y += speed
