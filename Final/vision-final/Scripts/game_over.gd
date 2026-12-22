extends Label

var swapCount = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false;


func _on_p_1_lose() -> void:
	swapCount += 1
	if swapCount == 3:
		visible = true

func _on_p_1_caught() -> void:
	swapCount -= 1
