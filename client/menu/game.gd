extends Menu

func _ready():
	get_tree().get_root().connect("go_back_requested", open_ingame_menu)
	super()

func _input(_event):
	if Input.is_action_just_pressed("pause"):
		open_ingame_menu()

func open_ingame_menu():
	Sound.play_click()
	submenu("res://menu/ingame.tscn")
