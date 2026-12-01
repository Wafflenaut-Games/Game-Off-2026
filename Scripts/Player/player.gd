extends CharacterBody3D

@onready var neck: Node3D = $neck
@onready var head: Node3D = $neck/camyaw
@onready var spring: SpringArm3D = $neck/camyaw/campitch/SpringArm3D
@onready var camera: Camera3D = $neck/camyaw/campitch/SpringArm3D/Camera3D
@onready var black: ColorRect = $UI/Black

var time_machine

var mouse_sens = 0.3

var walk_speed = 6.0

var state = 0 #0 is idle 1 is walking

var jump_velocity = 9

const GRAV = 28

var started_cutscene = false
var cutscening = true
var stop_walking = false
var started_cut_music = false

var end_music = false


func _ready() -> void:
	var screen_center := get_viewport().get_visible_rect().size / 2.0
	get_viewport().warp_mouse(screen_center)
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
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-55), deg_to_rad(90))


func _process(delta: float) -> void:
	
	music()
	
	if Global.first_spawn and !started_cut_music:
		$Cutscene.playing = true
		started_cut_music = true
	
	if Input.is_action_just_pressed("click") and !Global.end_game:
		var screen_center := get_viewport().get_visible_rect().size / 2.0
		get_viewport().warp_mouse(screen_center)
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if Input.is_action_just_pressed("esc"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	if black:
		if black.modulate.a > 0 and !Global.switching:
			black.modulate.a -= 0.01
	
	if Global.switching and black:
		if black.modulate.a < 1:
			black.modulate.a += 0.01
			$presentmusic.volume_db -= 0.5
			$pastmusic.volume_db -= 0.5
		else:
			Global.prev_cam_angley = neck.rotation.y
			Global.prev_cam_anglex = head.rotation.x
			Global.switch_ready = true
	
	match state:
		0: #idle
			$model/AnimationPlayer.play("Global/idle")
		1: #run
			$model/AnimationPlayer.play("Global/walk")
	
	if Global.sebboh_talk and !cutscening:
		$Sebboh.visible = true
	else:
		$Sebboh.visible = false
	
	if Global.mayor_cutscene and camera and $CutsceneCam:
		camera.queue_free()
		$CutsceneCam.queue_free()
		$UI.queue_free()


func _physics_process(delta: float) -> void:
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and !Global.end_game:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= GRAV * delta
	
	
	#region Cutscene
	
	if Global.cutscene_done and cutscening:
		if !Global.faded and black:
			$AnimationPlayer.play("fade")
			Global.faded = true
		await get_tree().create_timer(1).timeout
		cutscening = false
		$CutsceneSebboh.visible = false
	
	if !Global.first_spawn:
		cutscening = false
	
	if !started_cutscene and Global.first_spawn:
		$CutsceneSebboh.visible = true
		$CutsceneCam.current = true
		camera.current = false
		started_cutscene = true
		Dialogue.play("opening")
		await get_tree().create_timer(3).timeout
		Dialogue.play("opening")
		await get_tree().create_timer(3).timeout
		Dialogue.play("opening")
	
	if cutscening and Global.first_spawn:
		if !stop_walking:
			var input_dir := Vector2(0,-11)
			var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
			if direction:
				velocity.x = direction.x * walk_speed / 2
				velocity.z = direction.z * walk_speed / 2
				state = 1
		else:
			velocity.x = move_toward(velocity.x, 0, walk_speed)
			velocity.z = move_toward(velocity.z, 0, walk_speed)
			state = 0
		
	else:
		if $CutsceneCam and camera:
			$CutsceneCam.current = false
			camera.current = true
			if Global.shown_tutorial == false:
				$UI/tutorial.visible = true
				Global.shown_tutorial = true
			
	
	#endregion
	
	
	if !Global.dialoguing and !cutscening and !Global.in_cutscene:
		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = jump_velocity

		
		var input_dir := Input.get_vector("left", "right", "forward", "backward")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if direction:
			$UI/tutorial.visible = false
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
	elif !cutscening:
		velocity.x = move_toward(velocity.x, 0, walk_speed)
		velocity.z = move_toward(velocity.z, 0, walk_speed)
		state = 0
		
	move_and_slide()


func music():
	
	if Global.mayor_cutscene:
		$presentmusic.volume_db -= 0.5
		$pastmusic.volume_db -= 0.5
	
	if !cutscening and !Global.switching:
		match Global.time:
			"present":
				$pastmusic.playing = false
				if !$presentmusic.playing:
					$presentmusic.playing = true
					$presentmusic.volume_db = 0
			"past":
				$presentmusic.playing = false
				if !$pastmusic.playing:
					$pastmusic.playing = true
					$pastmusic.volume_db = 0
	if Global.end_game:
		if !end_music:
			if !$end.playing:
				$end.play()
				end_music = true


func _on_interaction_zone_area_entered(area: Area3D) -> void:
	if area.name == "cutscene_stopper" and cutscening:
		$CutsceneSebboh/AnimationPlayer.play("RESET")
		Dialogue.play("opening")
		stop_walking = true
		await get_tree().create_timer(3).timeout
		Dialogue.play("opening")
		await get_tree().create_timer(3).timeout
		Dialogue.play("opening")
		await get_tree().create_timer(3).timeout
		Dialogue.play("opening")
		await get_tree().create_timer(4).timeout
		Dialogue.play("opening")
