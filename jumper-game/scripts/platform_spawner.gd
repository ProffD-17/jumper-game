extends Node

# preload platform pieces
var platform_start = preload("res://scenes/platform_left.tscn")
var platform_middle = preload("res://scenes/platform_middle.tscn")
var platform_end = preload("res://scenes/platform_right.tscn")

# amount of rows of platforms
const PLATFORM_ROWS = 4

# space between platforms
const MIN_PLATFORM_GAP_TILES = 3
var MIN_PLATFORM_GAP_PX = GameManager.PLATFORM_PIECE_WIDTH_PX * MIN_PLATFORM_GAP_TILES
const MAX_PLATFORM_GAP_TILES = 25
var MAX_PLATFORM_GAP_PX = GameManager.PLATFORM_PIECE_WIDTH_PX * MAX_PLATFORM_GAP_TILES

# size of platforms
const MIN_PLATFORM_SIZE_TILES = 4
const MAX_PLATFORM_SIZE_TILES = 15

# offset so the full platform spawns off the screen
var HALF_PLATFORM_OFFSET = GameManager.PLATFORM_PIECE_WIDTH_PX / 2.0

# list of all the platfoms
var platforms = []

# initialise platform rows dict
var platform_rows = []
func init_platform_rows_dict():
	# stop unwanted calls
	if not platform_rows.is_empty():
		return
	for platform_number in range(1, PLATFORM_ROWS + 1):
		platform_rows.append({
			"row_number": platform_number,
			"last_platform_tile": null,
			"platform_spawning": false,
			"platform_spawning_length_tiles": 0,
			"y_position": ((GameManager.camera_size.y / PLATFORM_ROWS) * platform_number) - (GameManager.camera_size.y / (PLATFORM_ROWS * 2)) - (GameManager.camera_size.y / 2)  # calculate platform rows (the rows the platforms will spawn in)
		})

func _ready() -> void:
	init_platform_rows_dict()
	

# spawn a platform in each row if appropriate
func spawn_platforms():
	# for the first time the game loads because this is called before this files ready
	if platform_rows.is_empty():
		init_platform_rows_dict()
	for platform_row in platform_rows:
		# track if a platform has been spawned for this row this time the function is called
		var platform_spawned: bool = false
		if platform_tile_spawn_area_clear(platform_row):
			# check if platform is already spawning
			if platform_row.platform_spawning:
				platform_spawned = true
				# descide wheather to end or continue platform
				if end_platform_chance(platform_row): # this should make there be a higher chance of the platform ending as the size increases
					# end platform
					spawn_platform_end(platform_row)
				else:
					# continue platform
					spawn_platform_middle(platform_row)
			
			# check for null
			elif platform_row.last_platform_tile != null:
				# chose wheather to spawn a new platform or not and check if enough space between last platform to spawn
				# min space passed
				if space_passed_in_row(platform_row, MIN_PLATFORM_GAP_PX):
					if new_platform_chance(platform_row):
						# spawn a new platform
						spawn_platform_start(platform_row)
						platform_spawned = true
			else:
				# spawn a new platform to start the row
				spawn_platform_start(platform_row)
				platform_spawned = true
		if platform_spawned:
			# get fruit spawning script
			var fruit: Node = %Fruit
			# spawn fruit as well
			fruit.spawn_fruit(platform_row.last_platform_tile)


# spawn the start of a platform in a row and update related info in platform row dict
func spawn_platform_start(platform_row):
	# make platfom start
	var new_platform_start = platform_start.instantiate()
	# add it to the game
	add_child(new_platform_start)
	# position it
	new_platform_start.global_position = Vector2(GameManager.right_screen_x + HALF_PLATFORM_OFFSET, platform_row.y_position)
	# update info in platform row dict
	platform_row.last_platform_tile = new_platform_start
	platform_row.platform_spawning = true
	platform_row.platform_spawning_length_tiles = 1
	# add to platform list
	platforms.append(new_platform_start)


# spawn the middle of a platform in a row and update related info in platform row dict
func spawn_platform_middle(platform_row):
	# make platform part
	var new_platform = platform_middle.instantiate()
	add_child(new_platform)
	# position it
	new_platform.global_position = Vector2(right_side_of_platform_tile_x(platform_row.last_platform_tile) + HALF_PLATFORM_OFFSET, platform_row.y_position)
	# udate info in platform row dict
	platform_row.last_platform_tile = new_platform
	platform_row.platform_spawning_length_tiles += 1
	# add to platform list
	platforms.append(new_platform)


# spawn the end of a platform and update info in platform row dict
func spawn_platform_end(platform_row):
	# make platform part
	var new_platform_end = platform_end.instantiate()
	add_child(new_platform_end)
	# position it
	new_platform_end.global_position = Vector2(right_side_of_platform_tile_x(platform_row.last_platform_tile) + HALF_PLATFORM_OFFSET, platform_row.y_position)
	# update platform row dict info
	platform_row.last_platform_tile = new_platform_end
	platform_row.platform_spawning = false
	platform_row.platform_spawing_length = 0
	# add to platform list
	platforms.append(new_platform_end)


# move all the platforms to the left
func shift_platforms(delta=null):
	# do one pixel at a time when loading game
	if GameManager.game_loading:
		for platform in platforms:
			platform.global_position.x -= 1
	else:
		# shift platforms normaly
		for platform in platforms:
			platform.global_position.x -= delta * GameManager.GAME_SPEED
			# remove platform if it exits the screen
			if right_side_of_platform_tile_x(platform) < GameManager.left_screen_x:
				# remove from platforms list
				platforms.erase(platform)
				# remove from game
				platform.queue_free()


# check if enogh room has passed since the last platform for a row from the right side of the screen for a new tile to spawn
func platform_tile_spawn_area_clear(platform_row):
	# check its not null
	if platform_row.last_platform_tile != null:
		# check if a platform tile width hasnt passed
		if right_side_of_platform_tile_x(platform_row.last_platform_tile) > GameManager.right_screen_x:
			return false
	return true


# check if space in pixels has passed since last platform in row from right side of the screen
func space_passed_in_row(platform_row, space):
	# check last platform isnt null
	if platform_row.last_platform_tile != null:
		# check if space hasnt passed
		if right_side_of_platform_tile_x(platform_row.last_platform_tile) > GameManager.right_screen_x - space:
			return false
	return true


# get the x of the right side of a platform tile, must be platform tile because size is assumed as PLATFORM_PIECE_SIZE_PX
func right_side_of_platform_tile_x(platform_tile):
	return platform_tile.global_position.x + HALF_PLATFORM_OFFSET


# get the x of the left side of a platform tile, must be platform tile because size is assumed as PLATFORM_PIECE_SIZE_PX
func left_side_of_platform_tile_x(platform_tile):
	return platform_tile.global_position.x - HALF_PLATFORM_OFFSET


# return if a new platfoprm should be spawned in a row based chance increasing as the gap increases
func new_platform_chance(platform_row) -> bool:
	# get gap so far
	var gap_px = float(GameManager.right_screen_x - right_side_of_platform_tile_x(platform_row.last_platform_tile))
	# calculate how much of the max gap has been used
	var gap_used_percentage = clamp(float((gap_px - MIN_PLATFORM_GAP_PX) / (MAX_PLATFORM_GAP_PX - MIN_PLATFORM_GAP_PX)), 0.0, 1.0)
	# more of the gap used higher chance of starting new platform
	if gap_used_percentage > randf():
		return true
	return false


# decide to end a platform or not. chance to end should increase as length increases
func end_platform_chance(platform_row) -> bool:
	# get platform spawning current length
	var platform_length = platform_row.platform_spawning_length_tiles
	# shouldnt let platform exceed lenght on next go
	if platform_length >= MAX_PLATFORM_SIZE_TILES + 1:
		return true
	# calculate how much of the max platform has been used
	var platform_max_percentage = clamp(float(platform_length - MIN_PLATFORM_SIZE_TILES) / (MAX_PLATFORM_SIZE_TILES - MIN_PLATFORM_SIZE_TILES), 0.0, 1.0)
	if platform_max_percentage > randf():
		return true
	return false
