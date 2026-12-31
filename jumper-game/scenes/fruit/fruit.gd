extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	# give player point
	if body is CharacterBody2D:
		body.fruit_collected()
		animation_player.play("pickup")
