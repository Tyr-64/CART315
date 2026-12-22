extends AnimationPlayer
@onready var switch = $"../Switch"

func _on_area_3d_body_entered(body: Node3D, extra_arg_0: int) -> void:
	if extra_arg_0 == 0:
		play("FadeWhite")
	elif extra_arg_0 == 1:
		play("FadeBlack")
	elif extra_arg_0 == 3 && switch.flipped == true:
		play("LongFadeBlack")
	else:
		pass
