class_name SettingsMenu extends Menu

# Nodes
@onready var items_container: VBoxContainer = $Margins/Background/Settings/Choices/ScrollGiver/Items
@onready var exit_button: Button = $Margins/Background/Settings/Upper/ExitBox/ExitButton
@onready var left_keybinder: Button = $Margins/Background/Settings/Choices/ScrollGiver/Items/LeftKeybindBackground/LeftKeybind/Keybinder

# Keybind data
var keybind_listening: bool
var keybind_listening_bind: String
var keybind_listening_button: Button

func _ready() -> void:
	exit_button.pressed.connect(_remove)
	
	left_keybinder.pressed.connect(func():
		keybind_listening = true
		keybind_listening_bind = "left"
		keybind_listening_button = left_keybinder
	)

func _replace_action(action: String, key: Key) -> void:
	InputMap.action_erase_events(action)
	var input: InputEvent = InputEventKey.new()
	input.physical_keycode = key
	InputMap.action_add_event("left", input)

func _input(event: InputEvent) -> void:
	if keybind_listening and event is InputEventKey:
		var specific_event: InputEventKey = event
		_replace_action(keybind_listening_bind, specific_event.physical_keycode)
		keybind_listening_button.text = OS.get_keycode_string(specific_event.physical_keycode)
		keybind_listening = false
		get_viewport().set_input_as_handled()

func _remove() -> void:
	var tween: Tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(self, "position", Vector2(Global.SCREEN_WIDTH, 0), 0.7)
	tween.finished.connect(queue_free)
