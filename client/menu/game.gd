extends Menu

func _ready():
	super()

func _input(_event):
	if Input.is_action_just_pressed("pause"):
		submenu("res://menu/ingame.tscn")
