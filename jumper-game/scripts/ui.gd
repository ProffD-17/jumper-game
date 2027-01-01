extends Control

@onready var score_label: Label = $CanvasLayer/ScoreLabel

# update the score label with the score from game manage
func update_score_label():
	score_label.text = "Score: " + str(GameManager.player_score)
