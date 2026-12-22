extends ColorRect



func _ready():
	color = Color(0, 0, 1, 0)
	print(color)



func _on_area_3d_body_entered(body: Node3D, extra_arg_0: int) -> void:
	if extra_arg_0 == 0:
		color = Color(1,1,1,1)
	elif extra_arg_0 == 1:
		color = Color(0,0,0,1)
	else:
		pass
