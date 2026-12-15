extends Control

@onready var settings_menu: PackedScene = preload("res://settings_menu.tscn")

func _ready() -> void:
	$MainContent/Buttons/Settings.pressed.connect(_open_settings)

func _open_settings() -> void:
	# Add to the scene tree
	var settings_menu_instance = settings_menu.instantiate()
	settings_menu_instance.position = Vector2(Global.SCREEN_WIDTH, 0)
	add_child(settings_menu_instance)
	
	# Transition into view
	var tween: Tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(settings_menu_instance, "position", Vector2(0, 0), 1.2)
