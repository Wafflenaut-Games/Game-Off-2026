extends Area3D

@onready var label: Label3D = $Label3D
@export var line: String

var touching = false

var player


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") and touching:
		Global.dialoguing = true
		Dialogue.play(line)
	
	if touching:
		if label.modulate.a < 1:
			label.modulate.a += 0.1
	
	else:
		if label.modulate.a > 0:
			label.modulate.a -= 0.12


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		touching = true
		player = body


func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		touching = false
