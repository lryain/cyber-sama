extends Menu

func _ready():
	super()
	$Panel/contents/mesage.text = Global.error_message

func _on_return_pressed():
	replace_menu("res://menu/main.tscn")
