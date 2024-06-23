@tool

# Hand mirror helper script, useful for animating characters

extends Node3D

@export var enabled := true

@onready var hand_right = $Main/HandRight
@onready var hand_left = $Main/HandLeft


func _process(delta):
	if enabled:
		hand_right.position = hand_left.position * Vector3(-1,1,1)
		hand_right.rotation = hand_left.rotation * Vector3(1, -1, -1) - Vector3(0.2 * PI, 0, 0)
