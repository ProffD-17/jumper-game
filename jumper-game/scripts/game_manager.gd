# TODO: add gui, add pause button menu, better jump animation ...

extends Node
# this scene manages the games global variables and functions

# track player score
var player_score: int = 0

# how wide a platfom segment is in px
const PLATFORM_PIECE_WIDTH_PX = 16

# how fast the platforms and fruit move in px/s
const GAME_SPEED = 128

var game_loading: bool = true

# get sides of the screen x position
@onready var camera = get_viewport().get_camera_2d()
@onready var camera_size = get_viewport().get_visible_rect().size / camera.zoom
@onready var camera_position = camera.global_position
@onready var right_screen_x = camera_position.x + camera_size.x / 2
@onready var left_screen_x = camera_position.x - camera_size.x / 2


# restart game
func restart_game():
	# TODO make game over menu
	# reset score
	player_score = 0
	# reload the game
	game_loading = true
	# reload scene
	get_tree().reload_current_scene.call_deferred()
	await get_tree().scene_changed
	# load new map
	load_game()


# start by loading game
func _ready() -> void:
	load_game()


# load in a fresh map
func load_game():
	# make screen fill to start one pixel at a time
	for i in range(camera_size.x):
		update_map()
	GameManager.game_loading = false


# spawn and move everything once
func update_map(delta=null):
	# get spawner nodes
	var platform_node = get_tree().current_scene.get_node("Platforms")
	var fruit_node = get_tree().current_scene.get_node("Fruit")
	# spawn stuff
	platform_node.spawn_platforms()
	# move that stuff
	platform_node.shift_platforms(delta)
	fruit_node.shift_fruit(delta)


# this is the process for spawning and deleting the map
func _process(delta: float) -> void:
	# make sure scene is loaded
	if not is_instance_valid(get_tree().current_scene):
		await get_tree().scene_changed
	update_map(delta)
