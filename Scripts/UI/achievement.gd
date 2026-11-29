extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		match name:
			"achievement":
				if Global.achievment1 == false:
					Global.achievment1 = true
					$AnimationPlayer.play("in")
			"achievement2":
				if Global.achievment2 == false:
					Global.achievment2 = true
					$AnimationPlayer.play("in")
			"achievement3":
				if Global.achievment3 == false:
					Global.achievment3 = true
					$AnimationPlayer.play("in")
