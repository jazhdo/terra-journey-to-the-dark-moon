class_name Level0 extends Level

# Tutorial
@onready var tutorial_background: Polygon2D = $CanvasLayer/TutorialBackground
@onready var tutorial_canvas_layer: CanvasLayer = $TutorialStuff
@onready var tutorial_panel: Panel = $TutorialStuff/Panel
@onready var tutorial_title: Label = $TutorialStuff/Panel/Text/Title
@onready var tutorial_description: Label = $TutorialStuff/Panel/Text/Description
@onready var tutorial_next_button: Button  =$TutorialStuff/Panel/NextButton
var tutorial_steps: Array[Dictionary] = [
	# Trigger is the y-level the player has to reach before the step is triggered, position is the position of the tutorial_background
	{"trigger": 0, "position": Vector2(296, 74), "title": "Space Rock", "description": "This is a space rock. Hitting it will crash your spaceship."},
	{"trigger": -1373, "position": Vector2(923, -1701), "title": "UFO", "description": "This is a UFO. It will shoot you. They can have tracking missiles, normal missiles, or a machine gun."}
]
var current_tutorial_step: int = 0

func get_length() -> int:
	return 8000

func enter_sublevel() -> void:
	get_tree().change_scene_to_file("res://sublevels/1/planet_1.tscn")

func _ready() -> void:
	tutorial_background.visible = false
	tutorial_panel.visible = false
	tutorial_panel.position = Vector2(100, 50)
	tutorial_next_button.pressed.connect(func(): 
		if current_tutorial_step < tutorial_steps.size() - 1:
			current_tutorial_step += 1
			_next_tutorial_step()
		tutorial_background.visible = false
		tutorial_panel.visible = false
		unpause()
	)
	_next_tutorial_step()

func _next_tutorial_step() -> void:
	var current: Dictionary = tutorial_steps[current_tutorial_step]
	while player.global_position.y > current.trigger:
		if get_tree():
			await get_tree().process_frame
		else:
			return
	tutorial_background.global_position = current.position
	tutorial_title.text = current.title
	tutorial_description.text = current.description
	pause()
	tutorial_background.visible = true
	tutorial_panel.visible = true
