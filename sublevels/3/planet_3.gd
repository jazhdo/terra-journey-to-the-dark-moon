class_name Planet3 extends SubLevel

@onready var planet: Sprite2D = $Planet
@onready var player: SublevelPlayer = $SublevelPlayer

@onready var spaceship: Area2D = $Planet/Spaceship
@onready var spaceship_label: Label = $Planet/Spaceship/Label

@onready var door: Area2D = $Planet/TurretRoom/Door
@onready var door_label: Label = $Planet/TurretRoom/Door/Label

@onready var minigame_display: CanvasLayer = $CanvasLayer
@onready var minigame_spawns: Control = $CanvasLayer/Spawns
@onready var minigame_player: Area2D = $CanvasLayer/Player
@onready var miigame_enemies: Control = $CanvasLayer/Enemies
@onready var minigame_comet: Area2D = $CanvasLayer/Comet

var planet_complete: bool = false
var minigame: bool = false

func _ready() -> void:
	spaceship_label.text = "Press %s to take off" % SettingsMenu.get_keybind_text("interact")
	spaceship.area_entered.connect(func(body: Node2D):
		if planet_complete and body is SublevelPlayer:
			spaceship_label.visible = true
	)
	spaceship.area_exited.connect(func(body: Node2D):
		if body is SublevelPlayer:
			spaceship_label.visible = false
	)
	
	door_label.text = "Press %s to enter" % SettingsMenu.get_keybind_text("interact")
	door.area_entered.connect(func(body: Node2D):
		if body is SublevelPlayer and not minigame:
			door_label.visible = true
	)
	door.area_exited.connect(func(body: Node2D):
		if body is SublevelPlayer and not minigame:
			door_label.visible = false
	)

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact") and not minigame:
		if spaceship_label.visible:
			spaceship_label.visible = false
			spaceship.get_child(0).texture = load("res://assets/spaceship_on.svg")
			transition_out(player, planet, -1)
		elif door_label.visible:
			minigame = true
			minigame_display.visible = true
			
			#for marker: Marker2D in minigame_spawns.get_children():
				#var instance: Planet3Enemy = (load("res://sublevels/3/planet_3_enemy.tscn") as PackedScene).instantiate()
				#instance.global_position = marker.global_position
				#minigame_display.add_child(instance)
			
			$CanvasLayer/Button.pressed.connect(func(): 
				minigame_display.visible = false
				minigame = false
				planet_complete = true
			)
	#
	#if minigame:
		#if Input.is_action_pressed("left"):
			#minigame_player.rotation_degrees -= 1.0
		#if Input.is_action_pressed("right"):
			#minigame_player.rotation_degrees += 1.0
		#if Input.is_action_just_pressed("interact"):
			#var a = (load("res://sublevels/3/planet_3_projectile.tscn") as PackedScene).instantiate()
			#minigame_display.add_child(a)
			#a.rotation_degrees = minigame_player.rotation_degrees - 90
			#a.position = minigame_player.position

func _physics_process(_delta: float) -> void:
	if minigame:
		#if not _has_enemies():
			#minigame = false
			#minigame_display.visible = false
			#door_label.visible = false
		pass
	else:
		# Copied from Planet 2
		if Input.is_action_pressed("left"):
			planet.rotation_degrees = planet.rotation_degrees + 0.1
		if Input.is_action_pressed("right"):
			planet.rotation_degrees = planet.rotation_degrees - 0.1

#func _has_enemies() -> bool:
	#for child in minigame_display.get_children():
		#if child.get_meta("x_name", false) == true:
			#return true
	#return false
	#
