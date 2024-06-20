class_name Oven
extends Counter

func setup(rename: String, neighbors: Array):
	super.setup(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/oven.tscn").instantiate())
