class_name MainMenu extends Menu

func _ready() -> void:
	$MainContent/Buttons/Settings.pressed.connect(func(): Global.enter_menu(Global.Menus.SettingsMenu))
	$MainContent/Buttons/Start.pressed.connect(_open_level_select_menu)

func _open_level_select_menu() -> void:
	Global.enter_menu(Global.Menus.LevelSelectMenu)
	# TODO: Change to a animation of sorts (probably just a fade)
