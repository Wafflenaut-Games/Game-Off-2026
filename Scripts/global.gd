extends Node


signal to_past
signal to_present

var time = "present"


func _process(delta: float) -> void:
	match time:
		"present":
			print("present")
			if get_tree().current_scene.name == "Past":
				get_tree().change_scene_to_file("res://Scenes/present.tscn")
		"past":
			print("past")
			if get_tree().current_scene.name == "Present":
				get_tree().change_scene_to_file("res://Scenes/past.tscn")
