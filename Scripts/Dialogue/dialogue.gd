extends CanvasLayer

const FILE_PATH = "res://Scripts/Dialogue/JSON/dialogue.json"

@onready var textbox: TextureRect = $Textbox
@onready var text: Label = $Text
@onready var name_label: Label = $Name

var in_dialogue = false

var scene_text: Dictionary = {}
var selected_text: Array = []
var current_line

var speaker_index = 0
var text_index = 0


func _ready() -> void:
	scene_text = load_scene_text()


func _process(delta: float) -> void:
	textbox.visible = in_dialogue
	text.visible = in_dialogue
	name_label.visible = in_dialogue
	
	if selected_text and speaker_index < selected_text.size():
		var speaker = selected_text[speaker_index]
		
		if speaker[0] == "Sebboh":
			Global.sebboh_talk = true
		else:
			Global.sebboh_talk = false
	else:
		Global.sebboh_talk = false


func show_line():
	if text.visible_ratio < 1:
		text.visible_characters += 1


func load_scene_text():
	if FileAccess.file_exists(FILE_PATH):
		var file = FileAccess.open(FILE_PATH, FileAccess.READ)
		var test_json_conv = JSON.new()
		test_json_conv.parse(file.get_as_text())
		return test_json_conv.get_data()
	
	return {}


func show_text():
	$Panel.visible = visible
	var speaker = selected_text[speaker_index]
	
	name_label.text = speaker[0]
	text.text = speaker[1][text_index]


func next_line():
	var speaker = selected_text[speaker_index]
	
	text_index += 1
	
	if text_index >= speaker[1].size():
		speaker_index += 1
		text_index = 0
	
	if speaker_index >= selected_text.size():
		finish()
	else:
		show_text()


func finish():
	$Panel.visible = false
	if current_line == "opening":
		Global.objective = "Talk to Construction Worker"
		Global.cutscene_done = true
		Global.points.append("opening")
	if current_line == "construction":
		Global.objective = "Find Time Machine"
		Global.points.append("construction")
	if current_line == "kid1":
		Global.objective = "Find a Happy Meal"
		Global.points.append("kid1")
	if current_line == "benchguy":
		Global.objective = "Find a Happy Meal"
		Global.points.append("benchguy")
	if current_line == "happymeal":
		Global.objective = "Deliver Happy Meal to Kid"
		Global.points.append("happymeal")
	if current_line == "kid2":
		Global.objective = "Find Rocks"
		Global.points.append("kid2")
	if current_line == "rocks":
		Global.objective = "Deliver Happy Meal to Kid"
		Global.points.append("rocks")
	if current_line == "kid3":
		Global.objective = "Return to park"
		Global.points.append("kid3")
		Global.in_cutscene = true
	if current_line == "kidleave":
		Global.objective = "Return to park"
		Global.points.append("kidleave")
		Global.mayor_cutscene = true
	
	Global.dialoguing = false
	in_dialogue = false


func play(line: String):
	current_line = line
	
	if in_dialogue:
		if text.visible_ratio < 1:
			text.visible_ratio = 1
		else:
			text.visible_characters = 0
			next_line()
	else:
		in_dialogue = true
		text.visible_characters = 0
		
		selected_text = scene_text[line].duplicate(true)
		
		speaker_index = 0
		text_index = 0
		
		show_text()


func _on_typetimer_timeout() -> void:
	if text.visible_ratio < 1:
		text.visible_characters += 1
