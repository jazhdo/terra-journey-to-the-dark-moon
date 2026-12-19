class_name LevelSelectLevel extends Button

const level_select_level: PackedScene = preload("res://level_select_level.tscn")

## Creates a new level selection button
static func create(level_name: String, level_image: Texture2D) -> Node:
	var level: Node = level_select_level.instantiate()
	var a: Label = level.get_child(1)
	var b: TextureRect = level.get_child(0)
	a.text = level_name
	b.texture = level_image
	b.flip_v = true
	return level
