extends Label

# update the score label with the score from game manage
func update_score_label():
	text = "Score: " + str(GameManager.player_score)
