extends Node3D


@onready var label: Label3D = $Label3D

var touching = false

var player


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.points.has("construction"):
		if touching:
			if label.modulate.a < 1:
				label.modulate.a += 0.1
			
			if Input.is_action_just_pressed("interact"):
				player.global_position.x = global_position.x
				player.global_position.z = global_position.z
				if Global.time == "present":
					Global.time = "past"
				elif Global.time == "past":
					Global.time = "present"
				
				if Global.objective == "Find Time Machine":
					await get_tree().create_timer(0.3).timeout
					Global.objective = "Find Mean Kid"
		else:
			if label.modulate.a > 0:
				label.modulate.a -= 0.12
	else:
		label.modulate.a = 0


func _on_interaction_zone_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player = body
		touching = true


func _on_interaction_zone_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		touching = false
