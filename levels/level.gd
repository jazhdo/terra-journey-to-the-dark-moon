@abstract class_name Level extends Node2D

## Returns the length of the level after passing the initial screen top in pixels
@abstract func get_length() -> int

@onready var player: Player = find_child("Player")

signal on_pause
signal on_unpause
var paused = false

## Pauses the game objects
func pause() -> void:
	on_pause.emit()
	paused = true
## Unpauses the game objects
func unpause() -> void:
	on_unpause.emit()
	paused = false

@abstract func enter_sublevel() -> void
