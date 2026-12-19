class_name Obstacle extends Area2D

@export var spinning: bool = false
@export var track_player: bool = false
@export var attack_player: bool = false
@export var projectile: PackedScene
@export var follow_player: bool = false
@export var speed: int = 0

func _physics_process(_delta: float) -> void:
	var player = get_tree().current_scene.find_child("Player")
	if spinning:
		rotation_degrees += 1
	if track_player:
		look_at(player.global_position)
	if attack_player and projectile:
		var sprite: Node2D = projectile.instantiate()
		sprite.look_at(player.global_position)
		get_parent().add_child(sprite)
	if follow_player:
		if global_position.x - player.global_position.x > speed:
			global_position.x -= speed
		elif player.global_position.x - global_position.x > speed:
			global_position.x += speed
		if global_position.y - player.global_position.y > speed:
			global_position.y -= speed
		elif player.global_position.y - global_position.y > speed:
			global_position.y += speed
	
	
