class_name Oven
extends Counter

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/oven.tscn").instantiate())
