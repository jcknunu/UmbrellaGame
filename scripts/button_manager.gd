extends Control

@onready var follow_toggle: Button = $FollowToggle
#var auto_follow = false

func _process(_delta) -> void:
	if !AutoFollow.auto_follow:
		follow_toggle.text = "OFF"
	else:
		follow_toggle.text = "ON"

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_game.tscn")
	
#func _on_options_pressed() -> void:
#	get_tree().change_scene_to_file("res://scenes/options.tscn")
	
func _on_exit_pressed() -> void:
	get_tree().quit()
	
#func _on_back_pressed() -> void:
#	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	
func _on_follow_toggle_pressed() -> void:
	AutoFollow.toggle_auto_follow()
