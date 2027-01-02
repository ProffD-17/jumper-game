extends Control

@onready var music_bus_index = AudioServer.get_bus_index("Music")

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



# VOLUME SECTION
# toggle music muted and return if it is playing
func toggle_music() -> bool:
	AudioServer.set_bus_mute(music_bus_index, not AudioServer.is_bus_mute(music_bus_index))
	return not AudioServer.is_bus_mute(music_bus_index)


# the music button in the pause menu
func _on_music_button_pressed() -> void:
	var music_playing: bool = toggle_music()
	# change music buttons texture
	var music_button: TextureButton = $CenterContainer/NinePatchRect/MarginContainer/GridContainer/MusicButton
	if music_playing:
		# change to speaker on
		# change normal texture
		var normal_texture : AtlasTexture = music_button.texture_normal.duplicate() as AtlasTexture
		normal_texture.region = Rect2(0, 0, 16, 16)
		music_button.texture_normal = normal_texture
		# change clicked texture
		var clicked_texture : AtlasTexture = music_button.texture_normal.duplicate() as AtlasTexture
		clicked_texture.region = Rect2(16, 0, 16, 16)
		music_button.texture_pressed = clicked_texture
	else:
		# change to speaker off
		# change normal texture
		var normal_texture : AtlasTexture = music_button.texture_normal.duplicate() as AtlasTexture
		normal_texture.region = Rect2(32, 0, 16, 16)
		music_button.texture_normal = normal_texture
		# change clicked texture
		var clicked_texture : AtlasTexture = music_button.texture_normal.duplicate() as AtlasTexture
		clicked_texture.region = Rect2(0, 16, 16, 16)
		music_button.texture_pressed = clicked_texture
