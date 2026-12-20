class_name Planet1 extends SubLevel

@onready var planet: Sprite2D = $Planet

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("left"):
		planet.rotation_degrees = planet.rotation_degrees + 0.1
	if Input.is_action_pressed("right"):
		planet.rotation_degrees = planet.rotation_degrees - 0.1
