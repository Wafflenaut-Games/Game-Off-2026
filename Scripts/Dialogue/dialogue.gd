extends CanvasLayer

const FILE_PATH = "res://Scripts/Dialogue/JSON/dialogue.json"

@onready var textbox: TextureRect = $Textbox
@onready var text: Label = $Text
@onready var name_label: Label = $Name

var in_dialogue = false

var scene_text: Dictionary = {}
var selected_text: Array = []
var name_text: String = ""


func _ready() -> void:
	scene_text = load_scene_text()


func _process(delta: float) -> void:
	if in_dialogue:
		textbox.visible = true
		text.visible = true
		name_label.visible = true
	else:
		textbox.visible = false
		text.visible = false
		name_label.visible = false

func show_line():
	if text.visible_ratio < 1:
		text.visible_characters += 1


func load_scene_text():
	if FileAccess.file_exists(FILE_PATH):
		var file = FileAccess.open(FILE_PATH, FileAccess.READ)
		var test_json_conv = JSON.new()
		test_json_conv.parse(file.get_as_text())
		return test_json_conv.get_data()


func show_text():
	text.text = selected_text.pop_front()
	name_label.text = name_text

func next_line():
	if selected_text.size() > 0:
		show_text()
	else:
		finish()


func finish():
	in_dialogue = false


func play(line: String):
	if in_dialogue:
		if text.visible_ratio < 1:
			text.visible_ratio = 1
		else:
			text.visible_characters = 0
			next_line()
	else:
		in_dialogue = true
		text.visible_characters = 0
		name_text = str(scene_text[line][0][0])
		selected_text = scene_text[line][1].duplicate()
		show_text()


func _on_typetimer_timeout() -> void:
	if text.visible_ratio < 1:
			text.visible_characters += 1
