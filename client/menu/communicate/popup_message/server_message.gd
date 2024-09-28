extends BlurSetup
class_name ServerMessage

@onready var label: Label = $CenterContainer/Label

func set_text(text: String):
	label.text = text
