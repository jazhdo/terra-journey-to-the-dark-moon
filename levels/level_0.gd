class_name Level0 extends Level

# Tutorial
@onready var tutorial_background: Polygon2D = $TutorialBackground
var tutorial_steps: Array[Dictionary] = [
	# Trigger is the y-level the player has to reach before the step is triggered, position is the position of the tutorial_background
	{"trigger": 0, "position": Vector2(296, 74), "title": "Space Rock", "description": "This is a space rock. Hitting it will crash your spaceship."},
	{"trigger": -1373, "position": Vector2(923, -1701), "title": "UFO", "description": "This is a UFO. It will shoot you. They can have tracking missiles, normal missiles, or a machine gun. This one shoots tracking missiles."}
]
var current_tutorial_step: int = 0

func get_length() -> int:
	return 8000

func _ready() -> void:
	pause()
