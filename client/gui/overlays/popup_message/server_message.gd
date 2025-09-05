extends BlurSetup
class_name ServerMessage

const DEFAULT_FONT = preload("res://gui/resources/fonts/font-josefin-sans.woff2")
const MONOSPACE_FONT = preload("res://gui/resources/fonts/font-azaret-mono.woff2")

@onready var label: Label = $CenterContainer/Label

func set_text(text: String, use_monospace := true):
	label.text = text
	var font: FontVariation = label.get_theme_font("font")
	font.base_font = MONOSPACE_FONT if use_monospace else DEFAULT_FONT
	label.add_theme_font_size_override("font_size", 16 if use_monospace else 20)
