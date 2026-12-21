extends ColorRect
## Full-screen "eye" post-process pass.
## Scene setup: CanvasLayer (layer = 100) -> ColorRect with this script.
## The shader reads the rendered screen behind it, so no render target is needed.

const EYE_SHADER := preload("res://Scripts/eye_pass.gdshader")

@export var cell_texture: Texture2D
@export_range(0.0, 1.0) var opacity := 1.0
@export_range(0.0, 1.0) var scene_bright := 0.5
@export_range(0.0, 1.0) var cone_rod_weight := 0.0
@export_range(0.0, 2.0) var cone_scale := 0.5
@export_range(0.0, 2.0) var rod_scale := 0.5
@export_range(0.0, 10.0) var fovea_size := 0.5
@export_range(0.0, 1.0) var deut := 0.0
@export_range(0.0, 1.0) var protan := 0.0
@export_range(0.0, 1.0) var tritan := 0.0
@export_range(0.0, 2.0) var cone_amount := 1.0
@export_range(0.0, 2.0) var rod_amount := 1.0

var _mat: ShaderMaterial
var _time := 0.0

func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	


	_mat = ShaderMaterial.new()
	_mat.shader = EYE_SHADER
	material = _mat

func _process(delta: float) -> void:
	_time += delta
	# Pushed every frame so changes made in the Inspector or from code show up live.
	_mat.set_shader_parameter("opacity", opacity)
	_mat.set_shader_parameter("resolution", DisplayServer.window_get_size())
	size = DisplayServer.window_get_size()
	_mat.set_shader_parameter("cellTex", cell_texture)
	_mat.set_shader_parameter("iTime", _time)
	_mat.set_shader_parameter("sceneBright", scene_bright)
	_mat.set_shader_parameter("coneRodWeight", cone_rod_weight)
	_mat.set_shader_parameter("coneScale", cone_scale)
	_mat.set_shader_parameter("rodScale", rod_scale)
	_mat.set_shader_parameter("foveaSize", fovea_size)
	_mat.set_shader_parameter("deut", deut)
	_mat.set_shader_parameter("protan", protan)
	_mat.set_shader_parameter("tritan", tritan)
	_mat.set_shader_parameter("coneAmount", cone_amount)
	_mat.set_shader_parameter("rodAmount", rod_amount)
