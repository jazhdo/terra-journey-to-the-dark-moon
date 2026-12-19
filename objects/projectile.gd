class_name Projectile extends Area2D

@onready var level: Level = get_tree().current_scene

var tracking: bool = false
var target: Area2D
var direction: float
var speed: float = 10
var source: Node2D

func _ready() -> void:
	area_entered.connect(func(body: Node2D):
		if body == source: return
		
		if body is Obstacle or body is Player:
			queue_free()
	)

func set_source(source_to_set: Node2D) -> void:
	source = source_to_set

## Sets the projectile as a tracking one with a target
func set_tracking(set_target: Area2D) -> void:
	tracking = true
	target = set_target

## Sets the projectile as one with direction
func set_direction(direction_to_set: float) -> void:
	tracking = false
	direction = direction_to_set
	global_rotation = direction + (PI / 2)

func _physics_process(_delta: float) -> void:
	if level.paused: return
	
	if tracking:
		look_at(target.global_position)
		global_position += global_position.direction_to(target.global_position) * speed
	else:
		global_position += Vector2.from_angle(direction) * speed
