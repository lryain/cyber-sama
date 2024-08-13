extends Control

func _ready():
	update()
	Global.settings_changed.connect(update)

func update():
	material.set_shader_parameter("enable_blur", Global.get_setting("ui_blur"))
