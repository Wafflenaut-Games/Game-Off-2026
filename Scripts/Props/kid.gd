extends Node3D

var kidleft = false
var started_kidleavedia = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $"Dialogue trigger":
		if Global.points.has("happymeal"):
			$"Dialogue trigger".line = "kid2"
			$"Dialogue trigger".requirement = "happymeal"
		if Global.points.has("rocks"):
			$"Dialogue trigger".line = "kid3"
			$"Dialogue trigger".requirement = "rocks"
		if Global.points.has("kid3"):
			$"Dialogue trigger".line = "kidleave"
			$"Dialogue trigger".requirement = "impossible"
			$"Dialogue trigger".visible = false
			$kid.visible = false
			$kidstand.visible = true
			if !kidleft:
				$AnimationPlayer.play("leave")
				kidleft = true
			if !started_kidleavedia and $"Dialogue trigger":
				started_kidleavedia = true
				await get_tree().create_timer(4).timeout
				if $"Dialogue trigger":
					#$"Dialogue trigger".requirement = ""
					$"Dialogue trigger".trigger()
			if Global.points.has("kidleave") and $"Dialogue trigger":
				$"Dialogue trigger".queue_free()
		
