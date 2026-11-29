extends Node

var score = 0

@onready var score_label: Label = $ScoreLabel
@onready var retry_label: Label = $RetryLabel
@onready var timer: Timer = $Countdown/Timer

func add_score():
	score += 1
	score_label.text = "Score: " + str(score)
	
func display_retry():
	retry_label.visible = true

func _process(_delta: float) -> void:
	if Input.is_action_pressed("restart"):
		get_tree().reload_current_scene()
		
	if Input.is_action_pressed("quit"):
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
