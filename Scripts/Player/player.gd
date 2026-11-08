extends CharacterBody3D

@onready var neck: Node3D = $neck
@onready var head: Node3D = $neck/camyaw
@onready var spring: SpringArm3D = $neck/camyaw/campitch/SpringArm3D
@onready var camera: Camera3D = $neck/camyaw/campitch/SpringArm3D/Camera3D

@export var mouse_sens = 0.6

@export var walk_speed = 5.0

var jump_velocity = 8

const GRAV = 34


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	
	if event is InputEventMouseMotion:
		
		neck.rotate_y(-deg_to_rad(event.relative.x * mouse_sens))
		head.rotate_x(-deg_to_rad(event.relative.y * mouse_sens))
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-90), deg_to_rad(90))


func _physics_process(delta: float) -> void:
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	
	
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= GRAV * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * walk_speed
		velocity.z = direction.z * walk_speed
	else:
		velocity.x = move_toward(velocity.x, 0, walk_speed)
		velocity.z = move_toward(velocity.z, 0, walk_speed)
	
	if input_dir.length() > 0.0 or spring.spring_length <  0.6:
		rotation.y = lerp_angle(rotation.y, neck.global_rotation.y, 10.0 * delta)
		neck.rotation.y = lerp(neck.rotation.y, 0.0, 10.0 * delta)
	
	move_and_slide()
