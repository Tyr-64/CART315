extends Sprite2D

var viewing = false
var active = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = get_viewport_rect().size / 2.0
	visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if viewing == true && active == true:
		visible = true
		viewing = false
	elif viewing == false:
		visible = false
	elif viewing == true && active == false:
		visible = false
		viewing = false


func _on_player_view() -> void:
	viewing = true


func _on_area_3d_body_entered(body: Node3D) -> void:
	active = true
	print("p1")


func _on_area_3d_2_body_entered(body: Node3D) -> void:
	active = true
	print("p2")


func _on_area_3d_3_body_entered(body: Node3D) -> void:
	active = true

	print("p3")


func _on_area_3d_body_exited(body: Node3D) -> void:
	active = false
	viewing = false


func _on_area_3d_2_body_exited(body: Node3D) -> void:
	active = false
	viewing = false


func _on_area_3d_3_body_exited(body: Node3D) -> void:
	active = false
	viewing = false
