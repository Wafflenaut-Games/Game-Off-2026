extends Area3D

@onready var label: Label3D = $Label3D
@export var line: String
@export var requirement: String

var touching = false

var player


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") and touching and !Global.points.has("kidleave"):
		if requirement == "":
			Global.dialoguing = true
			Dialogue.play(line)
		else:
			if Global.points.has(requirement):
				Global.dialoguing = true
				Dialogue.play(line)
	
	if touching and (requirement == "" or Global.points.has(requirement)):
		if label.modulate.a < 1:
			label.modulate.a += 0.1
	
	else:
		if label.modulate.a > 0:
			label.modulate.a -= 0.12
	
	if requirement != "" and !Global.points.has(requirement):
		label.modulate.a = 0


func trigger():
	if requirement == "":
		Global.dialoguing = true
		Dialogue.play(line)
	else:
		if Global.points.has(requirement):
			Global.dialoguing = true
			Dialogue.play(line)


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		touching = true
		player = body


func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		touching = false
