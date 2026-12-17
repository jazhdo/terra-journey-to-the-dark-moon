@abstract class_name Level extends Node2D

func _ready() -> void:
	pass # Replace with function body.

# (Un)Pause
func pause() -> void:
	get_tree().paused = true
func unpause() -> void:
	get_tree().paused = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
