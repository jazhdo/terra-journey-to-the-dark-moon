class_name Projectile extends Area2D

@onready var level: Level = Global.get_current_level()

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
	global_position = source.global_position

## Sets the projectile as a tracking one with a target
func set_tracking(set_target: Area2D) -> void:
	tracking = true
	target = set_target
	look_at(target.global_position)
	global_rotation = global_rotation + (PI / 2)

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
		global_rotation = global_rotation + (PI / 2)
	else:
		global_position += Vector2.from_angle(direction) * speed
	
	if global_position.x < -100 or global_position.x > Global.SCREEN_WIDTH + 100 or global_position.y > Global.SCREEN_HEIGHT + 100:
		queue_free()
