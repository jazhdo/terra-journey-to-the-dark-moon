class_name Player extends Area2D

const speed: int = 10

var health: float = 1
signal on_hurt

var won: bool = false

@onready var level: Level = Global.get_current_level()

func _ready() -> void:
	$Camera2D.visible = true
	$Camera2D/UI.visible = true
	
	area_entered.connect(func(body: Node2D):
		if body is Obstacle:
			level.pause()
			$Camera2D/UI.show_death_screen("You Crashed")
		elif body is Projectile:
			hurt()
		elif body is Goal and won:
			pass
	)

func hurt() -> void:
	health -= 0.01
	on_hurt.emit()
	if is_equal_approx(health, 0.0) or health < 0.0:
		$Camera2D/UI.show_death_screen("You Died")

func _physics_process(_delta: float) -> void:
	if level.paused: return
	
	var half_size: float = ($Sprite2D.get_rect().size.x * $Sprite2D.global_scale.x) / 2.0
	if Input.is_action_pressed("left") and roundf(global_position.x) > max(speed, roundf(half_size)):
		global_position.x -= speed
	if Input.is_action_pressed("right") and roundf(global_position.x) < Global.SCREEN_WIDTH - max(speed, roundf(half_size)):
		global_position.x += speed
	
	global_position.y -= 10
	
	if global_position.y <= -level.get_length():
		won = true
		level.pause()
		
		var tween: Tween = create_tween()
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_LINEAR)
		tween.tween_property(self, "global_position", Vector2(Global.SCREEN_WIDTH / 2.0, -level.get_length() - 650), 5.0)
		tween.tween_property(self, "scale", Vector2(0.1, 0.1), 5.0)
		tween.set_trans(Tween.TRANS_LINEAR)
		tween.parallel().tween_property(self, "global_position:y", -level.get_length() - 600, 5.0)
		
		await tween.finished
		
		$Sprite2D.texture = load("res://assets/spaceship_off.svg")
		
		# TODO: Sublevel type thing entering here
		level.enter_sublevel()
