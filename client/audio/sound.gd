extends Node

@onready var click_sound = $UI/Click
@onready var hover_sound = $UI/Hover

func play_click():
	click_sound.play()

func play_hover():
	hover_sound.play()

func play_hover_maybe(element):
	if Global.focus_auto_changed:
		Global.focus_auto_changed = false
		return
	if element is Button:
		if element.is_hovered():
			return
	play_hover()
