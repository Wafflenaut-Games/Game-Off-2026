extends Node


var achievment1 = false
var achievment2 = false
var achievment3 = false


signal to_past
signal to_present

var time = "present"
var switching = false
var switch_ready = false

var dialoguing = false
var sebboh_talk = false

var first_spawn = true
var shown_tutorial = false

var prev_cam_anglex
var prev_cam_angley

var objective = ""

var cutscene_done = false
var faded = false

var in_cutscene = false
var mayor_cutscene = false

var end_game = false

var points: Array = []


func _process(delta: float) -> void:
	if !get_tree().current_scene:
		return
	
	match time:
		"present":
			if get_tree().current_scene.name == "Past":
				switching = true
				if switch_ready:
					get_tree().change_scene_to_file("res://Scenes/present.tscn")
					switch_ready = false
					switching = false
					first_spawn = false
					
		"past":
			if get_tree().current_scene.name == "Present":
				switching = true
				if switch_ready:
					get_tree().change_scene_to_file("res://Scenes/past.tscn")
					switch_ready = false
					switching = false
					first_spawn = false
