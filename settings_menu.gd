class_name SettingsMenu extends Menu

# Nodes
@onready var exit_button: Button = $Margins/Background/Settings/Upper/ExitButton
@onready var keybinds: VBoxContainer = $Margins/Background/Settings/Choices/MarginGiver/ScrollGiver/Keybinds

# Keybind data
var keybind_listening: bool
var keybind_listening_bind: String
var keybind_listening_button: Button

var remove_parent: bool = false

func _ready() -> void:
	exit_button.pressed.connect(_remove)
	
	for child: SettingsMenuKeybind in keybinds.get_children():
		child.get_keybinder().pressed.connect(func():
			keybind_listening = true
			keybind_listening_bind = child.get_bind()
			keybind_listening_button = child.get_keybinder()
		)
		child.get_keybinder().text = get_keybind_text(child.get_bind())

static func get_keybind_text(bind: String) -> String:
	return OS.get_keycode_string((InputMap.action_get_events(bind)[0] as InputEventKey).physical_keycode)

func _replace_action(action: String, key: Key) -> void:
	InputMap.action_erase_events(action)
	var input: InputEvent = InputEventKey.new()
	input.physical_keycode = key
	InputMap.action_add_event(action, input)
	Global.save_setting("keybinds", action, input)

func _input(event: InputEvent) -> void:
	if keybind_listening and event is InputEventKey:
		var specific_event: InputEventKey = event
		_replace_action(keybind_listening_bind, specific_event.physical_keycode)
		keybind_listening_button.text = OS.get_keycode_string(specific_event.physical_keycode)
		keybind_listening = false
		get_viewport().set_input_as_handled()

func _remove() -> void:
	var node_to_remove: Node = self
	if remove_parent: node_to_remove = get_parent()
	
	var tween: Tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(self, "position", Vector2(Global.SCREEN_WIDTH, 0), 0.7)
	tween.finished.connect(node_to_remove.queue_free)
