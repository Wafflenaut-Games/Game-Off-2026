extends Node3D


@onready var pivot: Node3D = $Pivot
@onready var cam: Camera3D = $Pivot/Camera3D
@onready var yaw: Node3D = $Yaw

@onready var sens = 1

var view = 1


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-deg_to_rad(event.relative.x * sens))
		rotate_x(-deg_to_rad(event.relative.y * sens))
		yaw.rotation.x = clamp(rotation.x, deg_to_rad(-90), deg_to_rad(90))
	
	if event is InputEventMouseButton and event.is_pressed():
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			cam.size -= 2
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			cam.size += 2


func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	if Input.is_action_just_pressed("shift"):
		if view == 1:
			view = 2
			#rotation = Vector3.ZERO
			pivot.rotation.x = deg_to_rad(-90.0)
		elif view == 2:
			view = 1
			pivot.rotation.x = deg_to_rad(-30.0)
