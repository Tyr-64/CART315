extends AnimationPlayer
@onready var switch = $"../Switch"

func _on_area_3d_4_body_entered(body: Node3D) -> void:
	if switch.flipped == true:
		play("playerTrain")
