class_name Planet2 extends SubLevel

@onready var planet: Sprite2D = $Planet
@onready var player: SublevelPlayer = $SublevelPlayer

# Fuel storage
@onready var fuel_storage_door: Area2D = $Planet/Panel/Area2D
@onready var fuel_storage_door_text: Label = $Planet/Panel/Area2D/Panel/Label2

# Spaceship
@onready var spaceship: Sprite2D = $Planet/Spaceship
@onready var spaceship_area: Area2D = $Planet/Spaceship/Area2D
@onready var spaceship_label: Label = $Planet/Spaceship/Area2D/Label

# Minigame (MouseMaze)
var minigame: bool = false
@onready var fuel_storage_maze: CanvasLayer = $FuelStorageMaze
@onready var minigame_finish: Area2D = $FuelStorageMaze/MouseMaze/Finish
@onready var rocket_fuel: RocketFuel = $FuelStorageMaze/MouseMaze/Finish/RocketFuel
@onready var minigame_track: Area2D = $FuelStorageMaze/MouseMaze/Track
@onready var minigame_mouse: Area2D = $FuelStorageMaze/MouseMaze/Mouse
var minigame_default_mouse: Vector2 = Vector2(86, 636)

func _ready() -> void:
	fuel_storage_door_text.text = "Press %s to enter" % SettingsMenu.get_keybind_text("interact")
	fuel_storage_door.area_entered.connect(func(body: Node2D): if body is SublevelPlayer: fuel_storage_door_text.visible = true)
	fuel_storage_door.area_exited.connect(func(body: Node2D): if body is SublevelPlayer: fuel_storage_door_text.visible = false)
	
	spaceship_label.text = "Press %s to refuel" % SettingsMenu.get_keybind_text("interact")
	spaceship_area.area_entered.connect(func(body: Node2D):
		if player.get_children().size() > 2 and body is SublevelPlayer:
			spaceship_label.visible = true
	)
	spaceship_area.area_exited.connect(func(body: Node2D): if body is SublevelPlayer: spaceship_label.visible = false)
	
	minigame_track.area_exited.connect(func(_body: Node2D):
		if minigame:
			minigame_mouse.global_position = minigame_default_mouse
			get_viewport().warp_mouse(minigame_default_mouse)
	)
	minigame_finish.area_entered.connect(func(_body: Node2D):
		if minigame:
			fuel_storage_maze.visible = false
			minigame = false
			minigame_finish.remove_child(rocket_fuel)
			player.add_child(rocket_fuel)
			rocket_fuel.label.text = ""
			rocket_fuel.position = Vector2(0, 0)
			rocket_fuel.rotation = 0.0
	)

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact") and not minigame:
		if fuel_storage_door_text.visible:
			get_viewport().warp_mouse(minigame_default_mouse)
			minigame_mouse.global_position = minigame_default_mouse
			fuel_storage_maze.visible = true
			minigame = true
		elif spaceship_label.visible and player.get_children().size() > 2:
			# Copy and paste from planet 1
			spaceship_label.visible = false
			player.remove_child(player.get_child(2))
			spaceship.texture = load("res://assets/spaceship_on.svg")
			
			transition_out(player, planet, 2)

func _physics_process(_delta: float) -> void:
	if minigame:
		minigame_mouse.global_position = get_viewport().get_mouse_position()
	else:
		# Copied from Planet 1, should standardize in sublevel.gd soon?
		if Input.is_action_pressed("left"):
			planet.rotation_degrees = planet.rotation_degrees + 0.1
		if Input.is_action_pressed("right"):
			planet.rotation_degrees = planet.rotation_degrees - 0.1
