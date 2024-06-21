class_name Trash
extends Crate

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/crate_trash.tscn").instantiate())
