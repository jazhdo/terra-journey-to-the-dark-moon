class_name LevelSelectMenu extends Menu

static func id() -> int: return 1

func _ready() -> void:
	$MainMenuButton.pressed.connect(func(): Global.enter_menu(Global.Menus.MainMenu))
	
	var i: int = 0
	for level in Global.levels:
		if i <= Global.unlocked_scenes:
			var level_button: LevelSelectLevel = LevelSelectLevel.create(level, Global.levels[level])
			level_button.pressed.connect(func(): Global.enter_level(i))
			$LevelsBackground/Scroll/Levels.add_child(level_button)
			i += 1
		else:
			return
