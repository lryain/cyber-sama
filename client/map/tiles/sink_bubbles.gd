class_name SinkBubbles
extends Node3D

func start():
	$Stream.emitting = true
	$Bubbles.emitting = true

func stop():
	$Stream.emitting = false
	$Bubbles.emitting = false
