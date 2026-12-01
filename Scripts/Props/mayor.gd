extends Node3D


var started_talk = false
var fading = false
var menuing = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.mayor_cutscene and !started_talk:
		Global.mayor_cutscene = true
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
		if !menuing:
			$Control/Label.modulate.a += 0.01
			$Control/Black.modulate.a += 0.01
			$Control/Button.modulate.a += 0.01
	if menuing:
		print("menuing")
		$Control/Label.modulate.a -= 0.01
		$Control/Button.modulate.a -= 0.01
		if $Control/Label.modulate.a < 0:
			print("real menuing")
			Global.time = "present"
			Global.switching = false
			Global.switch_ready = false
			Global.dialoguing = false
			Global.sebboh_talk = false
			Global.first_spawn = true
			Global.objective = ""
			Global.cutscene_done = false
			Global.faded = false
			Global.in_cutscene = false
			Global.mayor_cutscene = false
			Global.end_game = false
			Global.points = []
			get_tree().change_scene_to_file("res://Scenes/UI/main_menu.tscn")


func _on_button_pressed() -> void:
	$Control/Label.modulate.a = 1
	$Control/Button.modulate.a = 1
	menuing = true
