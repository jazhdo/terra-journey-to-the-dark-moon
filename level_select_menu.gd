class_name LevelSelectMenu extends Menu

static func id() -> int: return 1

func _ready() -> void:
	$MainMenuButton.pressed.connect(func(): Global.enter_menu(Global.Menus.MainMenu))
	
	for level in Global.levels:
		var level_button = LevelSelectLevel.create(level, Global.levels[level])
		$LevelsBackground/Scroll/Levels.add_child(level_button)
