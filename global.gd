extends Node

# Settings
var _settings_file = ConfigFile.new()
const _SETTINGS_PATH = "user://settings.cfg"

# Screen
const SCREEN_HEIGHT = 720
const SCREEN_WIDTH = 1280

# Levels
const levels: Dictionary[String, Texture2D] = {
	"Tutorial": preload("res://assets/spaceship_off.svg"),
	"Lift Off": preload("res://assets/spaceship_on.svg")
}

func _ready() -> void:
	# Savefile
	var save_file_read = FileAccess.open("user://savefile.json", FileAccess.READ)
	
	# Settings
	_settings_file.load(_SETTINGS_PATH)
	
## Gets a setting
func get_setting(section: String, key: String, default: Variant) -> Variant:
	return _settings_file.get_value(section, key, default)

## Saves a setting
func save_setting(section: String, key: String, value: Variant) -> void:
	_settings_file.set_value(section, key, value)
	_settings_file.save(_SETTINGS_PATH)
