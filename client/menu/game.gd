extends Menu

func _ready():
	super()

func _input(_event):
	if Input.is_action_just_pressed("pause"):
		Sound.play_click()
		submenu("res://menu/ingame.tscn")
