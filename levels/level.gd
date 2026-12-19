@abstract class_name Level extends Node2D

## Returns the length of the level after passing the initial screen top in pixels
@abstract func get_length() -> int

@onready var player: Player = find_child("Player")

# (Un)Pause
func pause() -> void:
	get_tree().paused = true
func unpause() -> void:
	get_tree().paused = false
