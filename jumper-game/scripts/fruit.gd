extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	# check for player
	if body is CharacterBody2D:
		# tell player they collected a fruit
		body.fruit_collected()
		# make the fruit dissapear and play sound
		fruit_dissapear()
		animation_player.play("pickup")
		await animation_player.animation_finished
		get_parent().queue_free()


# make the fruit dissapear and not be interactible
func fruit_dissapear():
	var sprite = $Sprite2D
	sprite.visible = false
	var collision_shape = $CollisionShape2D
	collision_shape.set_deferred("disabled", true)
