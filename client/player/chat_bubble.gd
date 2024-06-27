class_name ChatBubble
extends MeshInstance3D

signal submit_message

@onready var label: Label = $SubViewport/ChatMessage/Label
@onready var input: LineEdit = $LineEdit

var editing := false

func set_text(t: String):
	visible = true
	label.text = t

func remove_text():
	visible = false
	label.text = ""

func edit():
	visible = true
	label.text = ""
	editing = true
	input.grab_focus()

func stop_edit():
	visible = false
	editing = false
	input.release_focus()
	if input.text != "":
		submit_message.emit(input.text)
	input.text = ""

func _on_line_edit_text_changed(new_text):
	label.text = new_text
