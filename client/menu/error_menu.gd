extends Control

func _ready():
	$Panel/contents/mesage.text = Global.error_message

func _on_return_pressed():
	$SceneTransition.transition_to("res://menu/main_menu.tscn")
