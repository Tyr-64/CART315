extends CharacterBody3D

@export var look_sensitivity: float = 0.005
@export var jump_velocity = 4.5
@export var acceleration = 60.0
@export var air_control = 5.0
@export var air_resistance = 2.0

var input_direction : Vector2
var speed : float = 6.0

@onready var head = $Head
@onready var camera = $Head/Camera3D
@onready var flashlight = $Head/Flashlight

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func _unhandled_input(event):
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		head.rotate_y(-event.relative.x * look_sensitivity)
		camera.rotate_x(-event.relative.y * look_sensitivity)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-80), deg_to_rad(80))
		flashlight.rotate_x(-event.relative.y * look_sensitivity)
		flashlight.rotation.x = clamp(camera.rotation.x, deg_to_rad(-80), deg_to_rad(80))
		
	if Input.is_action_just_pressed("escape"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if Input.is_action_just_pressed("flashlight"):
		if flashlight.visible == false:
			flashlight.visible = true
		elif flashlight.visible == true:
			flashlight.visible = false

func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
	move_and_slide()
	
	input_direction = Input.get_vector("left", "right", "up", "down")
	var direction = (head.transform.basis * Vector3(input_direction.x, 0, input_direction.y)).normalized()
	
	var target_velocity = direction * speed
	var horizontal_velocity = Vector3(velocity.x, 0, velocity.z)
	
	if is_on_floor():
		horizontal_velocity = horizontal_velocity.move_toward(target_velocity, acceleration * delta)
		velocity.x = horizontal_velocity.x
		velocity.z = horizontal_velocity.z
	else:
		if direction:
			horizontal_velocity = horizontal_velocity.move_toward(target_velocity, air_control * delta)
			
			horizontal_velocity = horizontal_velocity.move_toward(Vector3.ZERO, air_resistance * delta)
			velocity.x = horizontal_velocity.x
			velocity.z = horizontal_velocity.z
	move_and_slide()





func _on_area_3d_body_entered(body: Node3D, extra_arg_0: int) -> void:
	print("hit")
	
