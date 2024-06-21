class_name RawSteakCrate
extends Crate

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/crate_steak.tscn").instantiate())
