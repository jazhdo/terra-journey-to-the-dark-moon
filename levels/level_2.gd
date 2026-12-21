class_name Level2 extends Level

func get_length() -> int:
	return 10000

func enter_sublevel() -> void:
	get_tree().change_scene_to_file("res://sublevels/3/planet_3.tscn")
