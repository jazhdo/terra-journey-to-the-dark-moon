class_name Level1 extends Level

func get_length() -> int:
	return 20000

func enter_sublevel() -> void:
	get_tree().change_scene_to_file("res://sublevels/2/planet_2.tscn")
