class_name Planet3Enemy extends Area2D

var target = Vector2(640, 658.313)

func _ready() -> void:
	area_entered.connect(func(body: Node2D):
		if body is not Planet3Enemy:
			move_towards(body.global_position, -100)
			if off_screen(global_position):
				queue_free()
	)

func off_screen(p: Vector2) -> bool:
	return p.x < -10 or p.y < -10 or p.x > Global.SCREEN_WIDTH + 10 or p.y > Global.SCREEN_HEIGHT + 10

func _physics_process(_delta: float) -> void:
	move_towards(target, 2)

# Copied from obstacle.gd
func move_towards(to: Vector2, speed: float) -> void:
	if global_position.x - to.x > speed:
		global_position.x -= speed
	elif to.x - global_position.x > speed:
		global_position.x += speed
	if global_position.y - to.y > speed:
		global_position.y -= speed
	elif to.y - global_position.y > speed:
		global_position.y += speed
