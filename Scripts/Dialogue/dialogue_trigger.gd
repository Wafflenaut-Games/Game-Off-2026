extends Area3D


@export var line: String


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click"):
		Dialogue.play(line)


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		Dialogue.play(line)
