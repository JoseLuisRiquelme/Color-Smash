extends CanvasLayer

@onready var score_label = $HBoxContainer/ScoreLabel
@onready var timer_label = $HBoxContainer/TimerLabel
@onready var target_label = $HBoxContainer/TargetLabel

func update_score(value: int):
	score_label.text = str(value)

func update_timer(value: int):
	timer_label.text = str(value)

func update_target(color_name: String):
	target_label.text = "Objetivo: " + color_name.capitalize()
