class_name RocketFuel extends Interactable

@onready var label: Label = $Label

func _ready() -> void:
	label.text = "Press %s to pick up" % SettingsMenu.get_keybind_text("interact")
	
	area_entered.connect(func(body: Node2D):
		if body is SublevelPlayer:
			label.visible = true
	)
	area_exited.connect(func(body: Node2D):
		if body is SublevelPlayer:
			label.visible = false
	)

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact") and label.visible:
		label.visible = false
		label.text = ""
		var parent: Node2D = get_parent()
		parent.remove_child(self)
		parent.get_parent().find_child("SublevelPlayer").add_child(self)
		position = Vector2(0, 0)
		rotation = 0.0
