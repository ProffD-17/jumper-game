# TODO:add fruit, add gui, add pause button, better jump animation, add deleting platfoms ...

extends Node
# this scene manages the games global variables and functions

# track player score
var player_score: int = 0

# how wide a platfom segment is in px
const PLATFORM_PIECE_WIDTH_PX = 16

# how fast the platforms and fruit move in px/s
const GAME_SPEED = 128

var game_loading = true

# restart game after a cooldown
func restart_game():
	# TODO make game over menu instead of this
	#print("restarting in")
	#var game_restart_cooldown_seconds: int = 3
	#for i in range(game_restart_cooldown_seconds):
	#	print(i + 1)
	#	await get_tree().create_timer(1.0).timeout
	game_loading = true
	get_tree().reload_current_scene.call_deferred()
