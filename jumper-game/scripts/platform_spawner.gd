extends Node

# preload platform pieces
var platform_start = preload("res://scenes/platform_left.tscn")
var platform_middle = preload("res://scenes/platform_middle.tscn")
var platform_end = preload("res://scenes/platform_right.tscn")

# ther x values of the sides of the screen
var right_screen_x
var left_screen_x

# amount of rows of plaatforms
const PLATFORM_ROWS = 4

# space between platforms
const MIN_PLATFORM_GAP = 10
const MAX_PLATFORM_GAP = 100

# size of platforms
const MIN_PLATFORM_SIZE = 2
const MAX_PLATFORM_SIZE = 10

# how wide a platfom segment is in px
const PLATFORM_PIECE_WIDTH_PX = 16

# list of all the platfoms
var platforms = []

# initialise platform rows dict
var platform_rows = []
func init_platform_rows_dict(camera_size, camera_position):
	for platform_number in range(1, PLATFORM_ROWS + 1):
		platform_rows.append({
			"row": platform_number,
			"last_platform_x": null,
			"platform_spawning": false,
			"platform_spawning_length": 0,
			"y_position": ((camera_size.y / PLATFORM_ROWS) * platform_number) - (camera_size.y / (PLATFORM_ROWS * 2)) - (camera_size.y / 2)  # calculate platform rows (the rows the platforms will spawn in)
		})



func _ready() -> void:
	# get sides of the screen x position
	var camera = get_viewport().get_camera_2d()
	var camera_size = get_viewport().get_visible_rect().size / camera.zoom
	var camera_position = camera.global_position
	right_screen_x = camera_position.x + camera_size.x / 2
	left_screen_x = camera_position.x - camera_size.x / 2
	init_platform_rows_dict(camera_size, camera_position)
	# todo make screen fill with platforms to start
	


# spawn, delete and move platforms
func _process(delta: float) -> void:
	# spawn new platform parts
	spawn_platforms()
	# move platforms
	shift_platforms(delta)


# spawn a platform in each row if appropriate
func spawn_platforms():
	for platform_row in platform_rows:
		# check if platform is already spawning
		if platform_row.platform_spawning:
			# descide wheather to end or continue platform
			if randi_range(MIN_PLATFORM_SIZE, MAX_PLATFORM_SIZE) < randi_range(platform_row.platform_spawning_length, MAX_PLATFORM_SIZE): # this should make there be a higher chance of the platform ending as the size increases
				# end platform
				spawn_platform_end(platform_row)
			else:
				# continue platform
				spawn_platform_middle(platform_row)
		
		# check if enough space between last platform to spawn
		elif platform_row.last_platform_x:
			if platform_row.last_platform_x < (right_screen_x - MIN_PLATFORM_GAP):
				# chose wheather to spawn a new platform or not
				if randi_range(platform_row.last_platform_x, MAX_PLATFORM_GAP) > randi_range(MIN_PLATFORM_GAP, MAX_PLATFORM_GAP): # should be more likley to spawn a platform the further the last spawned platform gets
					# spawn a new platform
					spawn_platform_start(platform_row)
				else:
					# update last platform x
					platform_row.last_platform_x -= PLATFORM_PIECE_WIDTH_PX
		else:
			# spawn a new platform to start the game
			spawn_platform_start(platform_row)

# spawn the start of a platform in a row and update related info in platform row dict
func spawn_platform_start(platform_row):
	# make platfom start
	var new_platform_start = platform_start.instantiate()
	# add it to the game
	add_child(new_platform_start)
	# position it
	new_platform_start.global_position = Vector2(right_screen_x, platform_row.y_position)
	# update info in platform row dict
	platform_row.last_platform_x = right_screen_x
	platform_row.platform_spawning = true
	platform_row.platform_spawning_length = 1
	# add to platform list
	platforms.append(new_platform_start)
	
	print("spawned platform at y: " + str(new_platform_start.global_position.y))
	print("rows y height: " + str(platform_row.y_position))


# spawn the middle of a platform in a row and update related info in platform row dict
func spawn_platform_middle(platform_row):

	# make platform part
	var new_platform = platform_middle.instantiate()
	add_child(new_platform)
	# position it
	new_platform.global_position = Vector2(right_screen_x, platform_row.y_position)
	# udate info in platform row dict
	platform_row.last_platform_x = right_screen_x
	platform_row.platform_spawning_length += 1
	# add to platform list
	platforms.append(new_platform)


# spawn the end of a platform and update info in platform row dict
func spawn_platform_end(platform_row):

	# make platform part
	var new_platform_end = platform_end.instantiate()
	add_child(new_platform_end)
	# position it
	new_platform_end.global_position = Vector2(right_screen_x, platform_row.y_position)
	# update platform row dict info
	platform_row.last_platform_x = right_screen_x
	platform_row.platform_spawning = false
	platform_row.platform_spawing_length = 0
	# add to platform list
	platforms.append(new_platform_end)


# move all the platforms to the left by one platform size
func shift_platforms(delta):
	for platform in platforms:
		platform.global_position.x -= PLATFORM_PIECE_WIDTH_PX * delta
