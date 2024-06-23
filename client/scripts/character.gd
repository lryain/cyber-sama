extends Node3D
class_name Character

@onready var hand_animations = $HandAnimations

func _ready():
	play_animation("idle")

func play_animation(name_: String):
	hand_animations.play(name_)

func _on_hand_animations_animation_finished(name_):
	hand_animations.play(name_)
