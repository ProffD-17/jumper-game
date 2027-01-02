extends Control



func _ready() -> void:
	# make menu unaffected by pause
	process_mode = Node.PROCESS_MODE_ALWAYS
	# hide menu
	visible = false


# handle user trying to exit with esc
func _input(event: InputEvent) -> void:
	if event.is_action("ui_cancel") and visible == true:
		toggle_pause_menu()


# toggle the pause menu and pause/play the game
func toggle_pause_menu():
	# toggle game paused
	get_tree().paused = not get_tree().paused
	# toggle visibility
	visible = get_tree().paused


# toggle when paused button pressed
func _on_pause_button_pressed() -> void:
	toggle_pause_menu()


# toggle when resume button pressed
func _on_resume_button_pressed() -> void:
	toggle_pause_menu()
