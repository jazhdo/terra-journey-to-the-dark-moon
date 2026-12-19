extends CanvasLayer

# Pause menu opening
@onready var menu_button: Button = $TopUI/MenuButton
@onready var menu_options: CenterContainer = $TopUI/MenuOptions

# Pause menu buttons
@onready var resume_level: Button = $TopUI/MenuOptions/PauseMenu/PauseOptions/ResumeLevel
@onready var quit_level: Button = $TopUI/MenuOptions/PauseMenu/PauseOptions/QuitLevel
@onready var open_settings: Button = $TopUI/MenuOptions/PauseMenu/PauseOptions/OpenSettings

func _ready() -> void:
	menu_button.pressed.connect(func(): menu_options.visible = true)
	resume_level.pressed.connect(func(): menu_options.visible = false)
	quit_level.pressed.connect(func(): Global.enter_menu(Global.Menus.LevelSelectMenu))
	open_settings.pressed.connect(func(): 
		Global.enter_menu(Global.Menus.SettingsMenu)
	)
