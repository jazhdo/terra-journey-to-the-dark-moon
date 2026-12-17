extends Panel
class_name LevelSelectLevel

const scene: PackedScene = preload("res://level_select_level.tscn")

func _ready() -> void:
	pass

## Creates a new level selection button
static func create(level_name: String, level_image: Texture2D) -> Node:
	var level: Node = scene.instantiate()
	var a: Label = level.get_child(1)
	var b: TextureRect = level.get_child(0)
	a.text = level_name
	b.texture = level_image
	b.flip_v = true
	return level

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
