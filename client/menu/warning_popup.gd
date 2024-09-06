extends Menu
class_name WarningPopup

func _ready():
	$CenterContainer/Panel/MarginContainer/VBoxContainer/Message.text = self.data

func _on_accept_pressed():
	exit()
