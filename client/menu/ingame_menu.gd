extends Control

@onready var anim = $AnimationPlayer

func _on_main_menu_pressed():
	get_parent().transition_to("res://menu/main_menu.tscn")

func _on_quit_pressed():
	get_parent().quit()

func _on_reconnect_pressed():
	get_parent().transition_to("res://game.tscn")
