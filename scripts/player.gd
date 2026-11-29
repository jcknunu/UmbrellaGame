extends CharacterBody2D

var dragging = false
var offset = Vector2(0,0)
var LEFT = 195
var RIGHT = 695

@export 
var automatic_follow = false

func _process(_delta):
	if AutoFollow.auto_follow:
		position.x = get_global_mouse_position().x
		position.x = clamp(position.x, LEFT, RIGHT)
	else:
		if dragging:
			position.x = get_global_mouse_position().x - offset.x
			position.x = clamp(position.x, LEFT, RIGHT)

func _on_button_button_down() -> void:
	offset = get_global_mouse_position() - global_position
	dragging = true

func _on_button_button_up() -> void:
	dragging = false
