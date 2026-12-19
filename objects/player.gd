class_name Player extends Node2D

const speed: int = 10

func _ready() -> void:
	$Camera2D.visible = true
	$Camera2D/UI.visible = true

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("left") and global_position.x > speed:
		global_position.x -= speed
	if Input.is_action_pressed("right") and global_position.x < Global.SCREEN_WIDTH - speed:
		global_position.x += speed
	
	global_position.y -= 10
