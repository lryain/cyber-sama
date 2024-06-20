class_name Stove
extends Counter

func setup(rename: String, neighbors: Array):
	super.setup(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/stove_single.tscn").instantiate())
