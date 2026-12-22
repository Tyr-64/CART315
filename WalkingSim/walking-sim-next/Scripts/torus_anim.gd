extends AnimationPlayer

@onready var switch = $"../Switch"

var cylinderPresent = false
var torusPresent = false
var trianglePresent = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	if switch.flipped == true && torusPresent == true:
		play("torusEnd")


func _on_torus_pickup_body_entered(body: Node3D) -> void:
	play("torusToTrain")
	torusPresent = true
