extends Control

func _ready() -> void:
	$MainMenuButton.pressed.connect(func(): get_tree().change_scene_to_packed(load("res://main_menu.tscn")))
	
	for level in Global.levels:
		var level_button = LevelSelectLevel.create(level, Global.levels[level])
		$LevelsBackground/Scroll/Levels.add_child(level_button)
