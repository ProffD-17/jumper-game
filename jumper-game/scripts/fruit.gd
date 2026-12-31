extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	# give player point
	if body is CharacterBody2D:
		body.fruit_collected()
		animation_player.play("pickup")


# make the fruit dissapear and not be interactible
func fruit_dissapear():
	var sprite = $Sprite2D
	sprite.visible = false
	var collision_shape = $CollisionShape2D
	collision_shape.disabled = true
