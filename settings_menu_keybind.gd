@tool class_name SettingsMenuKeybind extends Panel

# const self_scene = preload("res://settings_menu_keybind.tscn")

## The keybind to bind
@export var bind: String
## The title shown
@export var title: String:
	set(new_title):
		title = new_title
		$Title.text = new_title

func get_bind() -> String:
	return bind
func get_keybinder() -> Button:
	return $Keybinder
