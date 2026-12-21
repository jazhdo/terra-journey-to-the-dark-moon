@tool class_name StarryNight extends ReferenceRect

## How many stars there are per 200x200 square
const star_density: int = 1

const star_scene: PackedScene = preload("res://objects/star.tscn")

@onready var level: Level = Global.get_current_level()

var stars: Array[AnimatedSprite2D] = []

func _ready() -> void:
	var x_sections: int = ceilf(size.x / 200.0) as int
	var y_sections: int = ceilf(size.y / 200.0) as int
	
	for x in x_sections:
		var x_coord_min = (200 * x)
		for y in y_sections:
			var y_coord_min = (200 * y)
			for star_count in star_density:
				var star: AnimatedSprite2D = star_scene.instantiate()
				star.position = Vector2(randi_range(x_coord_min, x_coord_min + 200), randi_range(y_coord_min, y_coord_min + 200))
				add_child(star)
				star.frame = randi_range(0, 3)
				star.play("default")
				stars.push_back(star)
	
	level.on_pause.connect(func():
		if level.player.won: return
		for star in stars:
			star.pause()
		print("PAUSE")
	)
	level.on_unpause.connect(func():
		for star in stars:
			star.play("default")
		print("UNPAUSE")
	)
