extends CSGBox3D

signal texture_swapped

@export var texture_a: Texture2D            
@export var texture_b: Texture2D            
@export var min_delay := 10.0
@export var max_delay := 20.0

var swapped := false
var _mat: StandardMaterial3D

func _ready() -> void:
	randomize()


	if material_override is StandardMaterial3D:
		_mat = material_override.duplicate()
	else:
		_mat = StandardMaterial3D.new()
	material_override = _mat

	if texture_a:
		_mat.albedo_texture = texture_a

	var delay := randf_range(min_delay, max_delay)
	get_tree().create_timer(delay).timeout.connect(_swap)

func _swap() -> void:
	if swapped:
		return
	swapped = true
	_mat.albedo_texture = texture_b
	texture_swapped.emit()
