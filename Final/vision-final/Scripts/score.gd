extends Label
var score = 0
var scoreText = "Score: " + str(score)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = scoreText

func _on_p_1_caught() -> void:
	score += 10
	text = "Score: " + str(score)


func _on_p_1_wrong() -> void:
	score -= 10
	text = "Score: " + str(score)
