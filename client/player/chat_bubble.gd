class_name ChatBubble
extends MeshInstance3D

@onready var label: Label = $SubViewport/ChatMessage/Label

func set_text(t: String):
	visible = true
	label.text = t

func remove_text():
	visible = false
	label.text = ""
