class_name SubLevel extends Node2D

func transition_out(player: SublevelPlayer, planet: Node2D, next_level: int) -> void:
	var tween: Tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property(player, "scale", Vector2(0.01, 0.01), 5.0)
	tween.parallel().tween_property(planet, "rotation_degrees", 1.8, 5.0)
	await tween.finished
	player.queue_free()
	
	var tween2: Tween = create_tween()
	tween2.set_ease(Tween.EASE_OUT)
	tween2.set_trans(Tween.TRANS_LINEAR)
	tween2.tween_property(planet, "rotation_degrees", 2.7, 1.0)
	tween2.tween_property(self, "modulate:a", 0.0, 1.0)
	
	await tween2.finished
	
	if next_level < 0:
		Global.enter_menu(Global.Menus.MainMenu)
	else:
		Global.enter_level(next_level)
