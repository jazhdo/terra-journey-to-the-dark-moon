extends CanvasLayer

# Pause menu opening
@onready var menu_button: Button = $TopUI/MenuButton
@onready var menu_options: CenterContainer = $TopUI/MenuOptions

# Pause menu buttons
@onready var resume_level: Button = $TopUI/MenuOptions/PauseMenu/PauseOptions/ResumeLevel
@onready var quit_level: Button = $TopUI/MenuOptions/PauseMenu/PauseOptions/QuitLevel
@onready var open_settings: Button = $TopUI/MenuOptions/PauseMenu/PauseOptions/OpenSettings

@onready var level_progress: ProgressBar = $TopUI/LevelProgressCentering/LevelProgress
@onready var level_progress_label: Label = $TopUI/LevelProgressCentering/LevelProgressLabel

@onready var health_bar: ProgressBar = $LeftUI/HealthBar
@onready var health_bar_label: Label = $LeftUI/HealthBarLabel

@onready var death_overlay: ColorRect = $DeathOverlay
@onready var death_message: Label = $DeathOverlay/CenterContainer/CenteredStuff/Result
@onready var death_option_restart: Button = $DeathOverlay/CenterContainer/CenteredStuff/Options/RestartLevel
@onready var death_option_level: Button = $DeathOverlay/CenterContainer/CenteredStuff/Options/BackToLevelSelect
@onready var death_option_menu: Button = $DeathOverlay/CenterContainer/CenteredStuff/Options/BackToMainMenu

@onready var level: Level = Global.get_current_level()
@onready var player: Player = get_parent().get_parent()

func _ready() -> void:
	# Pause menu buttons
	menu_button.pressed.connect(func(): 
		menu_options.visible = true
		level.pause()
	)
	resume_level.pressed.connect(func():
		menu_options.visible = false
		level.unpause()
	)
	quit_level.pressed.connect(func(): Global.enter_menu(Global.Menus.LevelSelectMenu))
	open_settings.pressed.connect(func(): Global.enter_menu(Global.Menus.SettingsMenu))
	
	# Progress bar
	level_progress.value = 0.0
	level_progress_label.text = "Level Completion: " + float2percent(0.0)
	
	health_bar.value = player.health
	player.on_hurt.connect(func(): health_bar.value = player.health)

func float2percent(i: float) -> String:
	return "%0.f%%" % (100 * i)

func _physics_process(_delta: float) -> void:
	var level_completion: float = clampf(-(level.player.global_position.y - Global.SCREEN_HEIGHT) / (level.get_length() + Global.SCREEN_HEIGHT), 0.0, 1.0)
	level_progress.value = level_completion
	level_progress_label.text = "Level Completion: " + float2percent(level_completion)

func show_death_screen(message: String) -> void:
	level.pause()
	death_message.text = message
	death_option_restart.pressed.connect(func(): Global.enter_level(Global.get_current_level_int()))
	death_option_level.pressed.connect(func(): Global.enter_menu(Global.Menus.LevelSelectMenu))
	death_option_menu.pressed.connect(func(): Global.enter_menu(Global.Menus.MainMenu))
	death_overlay.visible = true
