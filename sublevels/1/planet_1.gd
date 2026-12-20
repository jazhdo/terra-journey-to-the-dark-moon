class_name Planet1 extends SubLevel

@onready var planet: Sprite2D = $Planet
@onready var spaceship: Sprite2D = $Planet/Spaceship
@onready var spaceship_area: Area2D = $Planet/Spaceship/Area2D
@onready var spaceship_label: Label = $Planet/Spaceship/Area2D/Label
@onready var player: SublevelPlayer = $SublevelPlayer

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
		
		transition_out(player, planet, 1)

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("left"):
		planet.rotation_degrees = planet.rotation_degrees + 0.1
	if Input.is_action_pressed("right"):
		planet.rotation_degrees = planet.rotation_degrees - 0.1
