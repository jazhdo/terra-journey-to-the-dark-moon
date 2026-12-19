class_name MainMenu extends Menu

@onready var settings_button: Button = $MainContent/Buttons/Settings
@onready var start_button: Button = $MainContent/Buttons/Start
@onready var quit_button: Button = $MainContent/Buttons/Quit

func _ready() -> void:
	settings_button.pressed.connect(func(): Global.enter_menu(Global.Menus.SettingsMenu))
	start_button.pressed.connect(func(): Global.enter_menu(Global.Menus.LevelSelectMenu))
	quit_button.pressed.connect(get_tree().quit)
