extends CharacterBody3D

@onready var neck: Node3D = $neck
@onready var head: Node3D = $neck/camyaw
@onready var spring: SpringArm3D = $neck/camyaw/campitch/SpringArm3D
@onready var camera: Camera3D = $neck/camyaw/campitch/SpringArm3D/Camera3D
@onready var black: ColorRect = $UI/Black

var time_machine

var mouse_sens = 0.6

var walk_speed = 6.0

var state = 0

var jump_velocity = 9

const GRAV = 28


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	if Global.prev_cam_anglex and Global.prev_cam_angley:
		neck.rotation.y = Global.prev_cam_angley
		head.rotation.x = Global.prev_cam_anglex
	
	if !time_machine:
		time_machine = get_parent().find_child("Time machine")
	
	if !Global.first_spawn:
		global_position.x = time_machine.global_position.x
		global_position.z = time_machine.global_position.z


func _unhandled_input(event: InputEvent) -> void:
	
	if event is InputEventMouseMotion:
		
		neck.rotate_y(-deg_to_rad(event.relative.x * mouse_sens))
		head.rotate_x(-deg_to_rad(event.relative.y * mouse_sens))
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-90), deg_to_rad(90))


func _process(delta: float) -> void:
	
	if black.modulate.a > 0 and !Global.switching:
		black.modulate.a -= 0.01
	
	if Global.switching:
		if black.modulate.a < 1:
			black.modulate.a += 0.01
		else:
			Global.prev_cam_angley = neck.rotation.y
			Global.prev_cam_anglex = head.rotation.x
			Global.switch_ready = true
	
	match state:
		0: #idle
			$model/AnimationPlayer.play("Global/idle")
		1: #run
			$model/AnimationPlayer.play("Global/walk")
	
	if Global.sebboh_talk:
		$Sebboh.visible = true
	else:
		$Sebboh.visible = false


func _physics_process(delta: float) -> void:
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= GRAV * delta
	
	if !Global.dialoguing:
		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = jump_velocity

		
		var input_dir := Input.get_vector("left", "right", "forward", "backward")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if direction:
			velocity.x = direction.x * walk_speed
			velocity.z = direction.z * walk_speed
			state = 1
		else:
			velocity.x = move_toward(velocity.x, 0, walk_speed)
			velocity.z = move_toward(velocity.z, 0, walk_speed)
			state = 0
	
		if input_dir.length() > 0.0 or spring.spring_length <  0.6:
			rotation.y = lerp_angle(rotation.y, neck.global_rotation.y, 10.0 * delta)
			neck.rotation.y = lerp(neck.rotation.y, 0.0, 10.0 * delta)
		
	move_and_slide()
