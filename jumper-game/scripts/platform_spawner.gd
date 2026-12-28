extends Node

# preload platform pieces
var platform_start = preload("res://scenes/platform_left.tscn")
var platform_middle = preload("res://scenes/platform_middle.tscn")
var platform_end = preload("res://scenes/platform_right.tscn")

# calculate platform rows - the rows the platforms will spawn in
# get sides of the screen x position
var camera = get_viewport().get_camera_2d()
var camera_size = get_viewport().get_visible_rect().size / camera.zoom
var camera_position = camera.global_position
var right_screen_x = camera_position - camera_size.x / 2
var left_screen_x = camera_position + camera_size.x / 2

const PLATFORM_ROWS = 4
# min amount of space between platforms
const MIN_PLATFORM_GAP = 10
const MAX_PLATFORM_GAP = 100

# initialise platform rows dict
var platform_rows = []
func init_platform_rows_dict():
	for platform_number in range(PLATFORM_ROWS):
		platforms.append({
			"row": platform_number + 1,
			"platforms": 0,
			"last_platform_x": null,
			"platform_spawning": false,
			"platforms": {},
			"y_position": (camera_size.y / platform_number) - (camera_size.y / PLATFORM_ROWS)
		})



# spawn a bunch of platforms in to start
func _ready() -> void:
	init_platform_rows_dict()


# spawn, delete and move platforms
func _process(delta: float) -> void:
	spawn_platforms_column()

# spawn a platform in each row if appropriate
func spawn_platforms_column():
	for platform_row in platfom_rows:
		# check if platform is already spawning
		if platform.platform_spawning:
			# descide wheather to end or continue platform
			
		# check if enough space between last platform to spawn
		if platform.last_platform_x:
			if platform.last_platform_x < right_screen_x - MIN_PLATFORM_GAP:
				# chose wheather to spawn a new platform or not
				

func spawn_platform_start(y_position):
	# make platfom start
	var new_platform_start = platform_start.instantiate()
	# add it to the game
	get_tree().current_scene.add_child(new_platform_start)
	# position it
	new_platform_start.global_position = Vector2(right_screen_x, y_position)
