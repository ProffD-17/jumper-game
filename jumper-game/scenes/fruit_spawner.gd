extends Node

# preload fruit
var apple_scene = preload("res://scenes/fruit/apple.tscn")

var fruit = [apple_scene]

# spawn a fruit on a platform tile
func spawn_fruit(platform_tile):
	# pick a random fruit
	var fruit_scene = fruit[randi_range(0, fruit.size() - 1)]
	# add to game
	var new_fruit = fruit_scene.instantiate()
	add_child(new_fruit)
	# get platforms size
	var platform_sprite = platform_tile.get_node("Sprite2D")
	var platform_size = platform_sprite.texture.get_size() * platform_sprite.scale
	# get fruits size
	var fruit_spirte = new_fruit.get_node("Sprite2D")
	var fruit_size = fruit_spirte.texture.get_size() * fruit_spirte.scale
	# position it on platform
	var fruit_height_offset = - (platform_size.y / 2 + fruit_size.y / 2)
	new_fruit.global_position = platform_tile.global_position + Vector2(0, fruit_height_offset)
