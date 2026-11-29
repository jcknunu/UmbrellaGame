extends Label

@onready var timer: Timer = $Timer
@onready var bounce_object: RigidBody2D = %BounceObject

func _process(_delta):
	text = str(int(timer.time_left) + 1)

func _on_timer_timeout() -> void:
	bounce_object.freeze = false
	visible = false
