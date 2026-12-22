extends AnimationPlayer

var animSelect = 0

func _on_csg_box_3d_thief(extra_arg_0: int) -> void:
	animSelect = randf_range(0, 1)
	if extra_arg_0 == 1:
		if animSelect > .5:
			play("to1_1", -1, 2)
		else:
			play("to1_2")
	elif extra_arg_0 == 2:
		
		if animSelect < .25:
			play("to2_1", -1, 2)
		elif animSelect < .5 && animSelect > .25:
			play("to2_2", -1, 2)
		elif animSelect < .75 && animSelect > .5:
			play("to2_3", -1, 2)
		elif animSelect > .75:
			play("to2_4", -1, 2)
	elif extra_arg_0 == 3:
		if randf_range(0, 1) > .5:
			play("to3_1", -1, 2)
		else:
			play("to3_2", -1, 2)
