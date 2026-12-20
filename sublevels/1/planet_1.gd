class_name Planet1 extends SubLevel

@onready var planet: Sprite2D = $Planet
@onready var spaceship: Sprite2D = $Planet/Spaceship
@onready var spaceship_area: Area2D = $Planet/Spaceship/Area2D
@onready var spaceship_label: Label = $Planet/Spaceship/Area2D/Label
@onready var player: SublevelPlayer = $SublevelPlayer
@onready var fade_to_black: ColorRect = $FadeToBlack

func _ready() -> void:
	spaceship_area.area_entered.connect(func(body: Node2D):
		if body is SublevelPlayer and player.get_children().size() > 2:
			spaceship_label.visible = true
	)
	spaceship_area.area_exited.connect(func(body: Node2D):
		if body is SublevelPlayer:
			spaceship_label.visible = false
	)

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact") and spaceship_label.visible and player.get_children().size() > 2:
		spaceship_label.visible = false
		player.remove_child(player.get_child(2))
		spaceship.texture = load("res://assets/spaceship_on.svg")
		
		var tween: Tween = create_tween()
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_LINEAR)
		tween.tween_property(player, "scale", Vector2(0.01, 0.01), 5.0)
		tween.parallel().tween_property(planet, "rotation_degrees", 1.8, 5.0)
		await tween.finished
		player.queue_free()
		
		var tween2: Tween = create_tween()
		tween2.set_ease(Tween.EASE_OUT)
		tween2.set_trans(Tween.TRANS_LINEAR)
		tween2.tween_property(planet, "rotation_degrees", 2.7, 1.0)
		tween2.tween_property(fade_to_black, "visible", true, 0.0)
		tween2.tween_property(fade_to_black, "color:a", 1.0, 1.0)
		
		await tween2.finished
		Global.enter_level(1)

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("left"):
		planet.rotation_degrees = planet.rotation_degrees + 0.1
	if Input.is_action_pressed("right"):
		planet.rotation_degrees = planet.rotation_degrees - 0.1
