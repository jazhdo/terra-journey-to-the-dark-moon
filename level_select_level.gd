extends Panel
class_name LevelSelectLevel

const scene: PackedScene = preload("res://level_select_level.tscn")

func _ready() -> void:
	pass

static func new(level_name: String, level_image: Texture2D) -> Node:
	var level: Node = scene.instantiate()
	var a: Label = level.get_child(0)
	var b: TextureRect = level.get_child(1)
	a.text = level_name
	b.texture = level_image
	return level

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
