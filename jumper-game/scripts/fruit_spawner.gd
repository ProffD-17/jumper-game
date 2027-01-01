extends Node

# store all of the preloaded fruit scenes to chose from
var fruit_scenes = []

# chance of a fruit spawing on a platform
const FRUIT_CHANCE = 0.7

# -- ADD HERE TO ADD NEW FRUIT ----------------------
# preload fruit scenes
var orange_scene = preload("res://scenes/fruit/orange.tscn")
var apple_scene = preload("res://scenes/fruit/apple.tscn")
var banana_scene = preload("res://scenes/fruit/banana.tscn")
var aubergine_scene = preload("res://scenes/fruit/aubergine.tscn")
var pear_scene = preload("res://scenes/fruit/pear.tscn")
var peach_scene = preload("res://scenes/fruit/peach.tscn")

func _ready() -> void:
	# add fruit scenes to list
	fruit_scenes.append(apple_scene)
	fruit_scenes.append(orange_scene)
	fruit_scenes.append(banana_scene)
	fruit_scenes.append(aubergine_scene)
	fruit_scenes.append(pear_scene)
	fruit_scenes.append(peach_scene)
# ---------------------------------------------------


# spawn a fruit on a platform tile
func spawn_fruit(platform_tile):
	# choose wheather to spawn a fruit or not
	if randf() > FRUIT_CHANCE:
		# dont spawn a fruit
		return
	# make sure fruit scenes are in fruit scenes list
	var last_index = fruit_scenes.size() - 1
	if last_index < 0:
		_ready()
	# pick a random fruit
	var fruit_scene = fruit_scenes[randi_range(0, last_index)]
	# add to game
	var new_fruit = fruit_scene.instantiate()
	add_child(new_fruit)
	# get platforms size
	var platform_sprite = platform_tile.get_node("Sprite2D")
	var platform_size = platform_sprite.texture.get_size() * platform_sprite.scale
	# get fruits size
	var fruit_spirte = new_fruit.get_node("Fruit/Sprite2D")
	var fruit_size = fruit_spirte.texture.get_size() * fruit_spirte.scale
	# position it on platform
	var fruit_height_offset = - (platform_size.y / 2 + fruit_size.y / 2)
	new_fruit.global_position = platform_tile.global_position + Vector2(0, fruit_height_offset)


# move all the fruit to the left
func shift_fruit(delta = null):
	# get children gets the fruit spawned in the game because the script is on the fruit node
	var fruits = get_children()
	# do one pixel at a time when loading game
	if GameManager.game_loading:
		for fruit in fruits:
			fruit.global_position.x -= 1
	else:
		# shift fruit normaly
		for fruit in fruits:
			# skip fruits that are being collected
			if fruit.is_queued_for_deletion():
				continue
			fruit.global_position.x -= delta * GameManager.GAME_SPEED
			if right_x_of_fruit(fruit) < GameManager.right_screen_x:
				# delete fruit
				pass


# get the x cord of a fruit scene on the right side
func right_x_of_fruit(fruit_scene):
	var sprite = fruit_scene.get_node("Fruit/Sprite2D")
	var sprite_size = sprite.get_rect().size
	return fruit_scene.global_position.x + sprite_size.x / 2
