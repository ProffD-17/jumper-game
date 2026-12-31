extends Area2D



func _on_body_entered(body: Node2D) -> void:
	# give player point
	if body is CharacterBody2D:
		body.fruit_collected()
	
