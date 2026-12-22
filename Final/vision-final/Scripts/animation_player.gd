extends AnimationPlayer

var animSelect = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_csg_box_3d_thief(extra_arg_0: int) -> void:
	animSelect = randf_range(0, 1)
	if extra_arg_0 == 1:
		if animSelect > .5:
			play("to1_1")
		else:
			play("to1_2")
	elif extra_arg_0 == 2:
		
		if animSelect < .25:
			play("to2_1")
		elif animSelect < .5 && animSelect > .25:
			play("to2_2")
		elif animSelect < .75 && animSelect > .5:
			play("to2_3")
		elif animSelect > .75:
			play("to2_4")
	elif extra_arg_0 == 3:
		if randf_range(0, 1) > .5:
			play("to3_1")
		else:
			play("to3_2")
