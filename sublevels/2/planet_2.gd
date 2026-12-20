class_name Planet2 extends SubLevel

@onready var fuel_storage_door: Area2D = $Panel/Area2D
@onready var fuel_storage_door_text: Label = $Panel/Area2D/Panel/Label2

func _ready() -> void:
	fuel_storage_door.area_entered.connect(func():
		fuel_storage_door_text.visible = true
	)
	fuel_storage_door.area_exited.connect(func():
		fuel_storage_door_text.visible = false
	)

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact"):
		
		pass
