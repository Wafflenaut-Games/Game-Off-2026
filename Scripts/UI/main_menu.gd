extends Node3D


var game_scene: PackedScene = preload("res://Scenes/present.tscn")

var fade = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if fade:
		$UI/Black.modulate.a += 0.015
		$Music.volume_db -= 0.3
	
	if $UI/Black.modulate.a > 1.5:
		get_tree().change_scene_to_packed(game_scene)
	


func _on_button_pressed() -> void:
	fade = true
