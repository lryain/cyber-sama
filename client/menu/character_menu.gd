extends Control

func _on_back_pressed():
	$SceneTransition.transition_to("res://menu/main_menu.tscn")
