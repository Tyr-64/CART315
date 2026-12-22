extends AnimationPlayer

@onready var switch = $"../Switch"

var cylinderPresent = false
var torusPresent = false
var trianglePresent = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	if switch.flipped == true && cylinderPresent == true:
		play("cylinderEnd")


func _on_cylinder_pickup_body_entered(body: Node3D) -> void:
	play("cylinderToTrain")
	cylinderPresent = true
