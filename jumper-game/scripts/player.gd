extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# -ive to go up
const JUMP_VELOCITY = -400.0


# handle player jumping
func _physics_process(delta: float) -> void:
	# lock player movement when game is loading
	if GameManager.game_loading:
		return
	# gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
		animated_sprite.play("falling")
	else:
		animated_sprite.play("run")

	# jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	move_and_slide()


# remove the player from the game
func kill():
	queue_free()
	GameManager.restart_game()


# triggered when a player collects a fruit
func fruit_collected():
	# update score by +1
	GameManager.player_score += 1
	var ui = get_tree().current_scene.get_node("UI")
	var score_label = ui.get_node("HUD/ScoreLabel")
	score_label.update_score_label()
