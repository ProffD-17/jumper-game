# TODO:add fruit, add gui, add pause button, better jump animation ...


extends Node
# this scene manages the games global variables and functions

var game_loading = true

# restart game after a cooldown
func restart_game():
	print("restarting in")
	var game_restart_cooldown_seconds: int = 3
	for i in range(game_restart_cooldown_seconds):
		print(i + 1)
		await get_tree().create_timer(1.0).timeout
	game_loading = true
	get_tree().reload_current_scene()
