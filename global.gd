extends Node

# Settings
var _settings_file = ConfigFile.new()
const _SETTINGS_PATH = "user://settings.cfg"

# Screen
const SCREEN_HEIGHT = 720
const SCREEN_WIDTH = 1280

# Levels
## The current level's int or null if no level is current
var _current_level: Variant = null
var _current_level_object: Level = null
const levels: Dictionary[String, Texture2D] = {
	"Tutorial": preload("res://assets/spaceship_off.svg"),
	"Lift Off": preload("res://assets/spaceship_on.svg"),
	"By the Sun": preload("res://assets/sun.svg")
}
const level_scenes: Array[PackedScene] = [
	preload("res://levels/level_0.tscn"),
	preload("res://levels/level_1.tscn"),
	preload("res://levels/level_2.tscn")
]
var unlocked_scenes: int

# Menus
const menu_scenes: Array[PackedScene] = [
	preload("res://main_menu.tscn"),
	preload("res://level_select_menu.tscn"),
	preload("res://settings_menu.tscn")
]
enum Menus {
	MainMenu,
	LevelSelectMenu,
	SettingsMenu
}

func _ready() -> void:
	# Savefile
	#var save_file_read = FileAccess.open("user://savefile.json", FileAccess.READ)
	
	# Settings
	_settings_file.load(_SETTINGS_PATH)
	unlocked_scenes = get_setting("", "unlocked_levels", 0)
	
	# Keybinds
	for keybind in _settings_file.get_section_keys("keybinds"):
		var bind: InputEventKey = get_setting("keybinds", keybind, InputMap.action_get_events(keybind).front())
		InputMap.action_erase_events(keybind)
		InputMap.action_add_event(keybind, bind)

## Gets a setting
func get_setting(section: String, key: String, default: Variant) -> Variant:
	return _settings_file.get_value(section, key, default)

## Saves a setting
func save_setting(section: String, key: String, value: Variant) -> void:
	_settings_file.set_value(section, key, value)
	_settings_file.save(_SETTINGS_PATH)

## Returns the current level or null
func get_current_level() -> Level:
	return _current_level_object

## Returns the current level int or null
func get_current_level_int() -> Variant:
	return _current_level

## Returns the PackedScene obj for the level
func get_level_scene(level_id: int) -> PackedScene:
	return level_scenes[level_id]

## Returns the PackedScene obj for the menu scene
func get_menu_scene(scene_id: int) -> PackedScene:
	return menu_scenes[scene_id]

## Enters a level
func enter_level(level_id: int) -> void:
	unlock_next_scene(level_id - 1)
	
	var old_scene: Node = get_tree().current_scene
	var level: Level = level_scenes[level_id].instantiate()
	
	# Update current level
	_current_level_object = level
	_current_level = level_id
	
	# Change level to the new level
	get_tree().root.add_child(level)
	get_tree().current_scene = level
	#level.modulate.a = 0.0
	#
	#var tween: Tween = create_tween()
	#tween.set_ease(Tween.EASE_IN)
	#tween.set_trans(Tween.TRANS_LINEAR)
	#tween.tween_property(level, "modulate:a", 1.0, 0.5)
	#tween.parallel().tween_property(old_scene, "modulate:a", 0.0, 0.5)
	
	#await tween.finished
	
	old_scene.queue_free()

## Unlocks the scene after the current one
func unlock_next_scene(current_scene: int) -> void:
	unlocked_scenes = max(current_scene + 1, unlocked_scenes)
	save_setting("", "unlocked_levels", unlocked_scenes)

## Enters a menu (Levels selection or main) and returns whether or not the change was successful
func enter_menu(to_id: Menus) -> bool:
	if to_id < 0 or to_id > menu_scenes.size(): return false
	
	var instance: Menu = get_menu_scene(to_id).instantiate()
	get_tree().root.add_child(instance)
	var tween: Tween = create_tween()
	match to_id:
		Menus.SettingsMenu:
			instance.position = Vector2(SCREEN_WIDTH, 0)
			
			if get_tree().current_scene is Node2D:
				var settings_menu: SettingsMenu = instance as SettingsMenu
				var root: Window = get_tree().root
				var canvas_layer: CanvasLayer = CanvasLayer.new()
				canvas_layer.layer = 2
				root.remove_child(instance)
				canvas_layer.add_child(instance)
				root.add_child(canvas_layer)
				settings_menu.remove_parent = true
			
			# Transition into view
			tween.set_trans(Tween.TRANS_QUAD)
			tween.set_ease(Tween.EASE_OUT)
			tween.tween_property(instance, "position", Vector2(0, 0), 1.2)
		Menus.LevelSelectMenu, Menus.MainMenu:
			instance.modulate.a = 0
			
			_current_level = null
			_current_level_object = null
			
			# Fade into view
			tween.set_trans(Tween.TRANS_LINEAR)
			tween.set_ease(Tween.EASE_OUT_IN)
			tween.tween_property(instance, "modulate:a", 1, 0.2)
			
			await tween.finished
			
			# Remove old scene
			var old_scene = get_tree().current_scene
			get_tree().current_scene = instance
			get_tree().root.remove_child(old_scene)
	return true
