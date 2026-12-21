extends Sprite2D

var viewing = false;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = get_viewport_rect().size / 2.0
	visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if viewing == true:
		visible = true
		viewing = false
	elif viewing == false:
		visible = false


func _on_player_view() -> void:
	viewing = true
