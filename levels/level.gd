@abstract class_name Level extends Node2D

# (Un)Pause
func pause() -> void:
	get_tree().paused = true
func unpause() -> void:
	get_tree().paused = false
