extends MeshInstance3D

@onready var flipped = false

func _on_area_3d_3_body_entered(body: Node3D) -> void:
	flipSwitch()
	
func flipSwitch():
	position.y = 2.604
	flipped = true


func _on_pickup_body_entered(body: Node3D) -> void:
	pass # Replace with function body.
