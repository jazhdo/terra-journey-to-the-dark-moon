extends Area2D

func _ready() -> void:
	set_meta("x_name", true)

func _physics_process(delta: float) -> void:
	position += Vector2.UP.from_angle(rotation) * 2
