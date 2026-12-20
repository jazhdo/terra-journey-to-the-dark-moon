@tool class_name Sign extends Node2D

@export var sign_text: String:
	set(new_text):
		sign_text = new_text
		if is_node_ready():
			$Sign/Label.text = sign_text

func _ready() -> void:
	$Sign/Label.text = sign_text
