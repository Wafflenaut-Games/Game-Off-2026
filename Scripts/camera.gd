extends Node3D


@export var sens = 1


func _unhandled_input(event: InputEvent) -> void:
	
	if event is InputEventMouseMotion:
		rotate_y(-deg_to_rad(event.relative.x * sens))
		rotation.x = clamp(rotation.x, deg_to_rad(-90), deg_to_rad(90))


func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
