extends Node3D


var started_talk = false
var fading = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.mayor_cutscene and !started_talk:
		started_talk = true
		$Camera3D.current = true
		$"Dialogue trigger".trigger()
		await get_tree().create_timer(3).timeout
		$"Dialogue trigger".trigger()
		await get_tree().create_timer(3).timeout
		$"Dialogue trigger".trigger()
		fading = true
	if fading:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		Global.end_game = true
		$Control/Label.modulate.a += 0.01
		$Control/Black.modulate.a += 0.01
		$Control/Button.modulate.a += 0.01
