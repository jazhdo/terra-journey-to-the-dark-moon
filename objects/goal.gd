extends ReferenceRect

@onready var area_2d: Area2D = $Area2D
@onready var planet: Sprite2D = $Area2D/Planet
@onready var boundary: CollisionShape2D = $Area2D/Boundary

func _ready() -> void:
	planet.global_position = Vector2(Global.SCREEN_WIDTH / 2, global_position.y + (size.y / 2))
	var planet_size: Vector2 = planet.get_rect().size * planet.scale
	var new_boundary: RectangleShape2D = RectangleShape2D.new()
	new_boundary.size = size
	boundary.global_position = global_position
	boundary.shape = new_boundary
