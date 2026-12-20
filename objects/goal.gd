@tool class_name Goal extends Area2D

@export var planet_sprite: Texture2D:
	set(new):
		planet_sprite = new
		$Planet.texture = planet_sprite

func _ready() -> void:
	$Planet.texture = planet_sprite
