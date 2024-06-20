class_name Trash
extends FullTile

func setup(rename: String, neighbors: Array):
	super.setup(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/crate_trash.tscn").instantiate())
