extends Area3D


@export var line: String

var touching = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click"):
		Dialogue.play(line)


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		touching = true


func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		touching = false
