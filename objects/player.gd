class_name Player extends Area2D

const speed: int = 10

var health: float = 1
signal on_hurt

@onready var level: Level = get_tree().current_scene

func _ready() -> void:
	$Camera2D.visible = true
	$Camera2D/UI.visible = true
	
	area_entered.connect(func(body: Node2D):
		if body is Obstacle:
			level.pause()
			# TODO: death screen/win screen
		if body is Projectile:
			hurt()
	)

func hurt() -> void:
	health -= 0.01
	on_hurt.emit()
	if is_equal_approx(health, 0.0) or health < 0.0:
		pass
		# TODO: Show death screen

func _physics_process(_delta: float) -> void:
	if level.paused: return
	
	var half_size: float = ($Sprite2D.get_rect().size.x * $Sprite2D.global_scale.x) / 2.0
	if Input.is_action_pressed("left") and roundf(global_position.x) > max(speed, roundf(half_size)):
		global_position.x -= speed
	if Input.is_action_pressed("right") and roundf(global_position.x) < Global.SCREEN_WIDTH - max(speed, roundf(half_size)):
		global_position.x += speed
	
	#global_position.y -= 10
