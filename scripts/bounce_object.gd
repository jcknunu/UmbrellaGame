extends RigidBody2D

@onready var game_manager: Node = %GameManager

func _on_body_entered(body: Node) -> void:
	if (body.name == "Player"):
		apply_central_force(Vector2(0, -30000))
		game_manager.add_score()
	elif (body.name == "Wall"):
		apply_central_force(Vector2(10000, 0))
	elif (body.name == "Wall2"):
		apply_central_force(Vector2(-10000, 0))
	elif (body.name == "Floor"):
		set_deferred("freeze", true)
		game_manager.display_retry()
