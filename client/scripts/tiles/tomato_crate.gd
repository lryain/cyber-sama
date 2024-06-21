class_name TomatoCrate
extends Crate

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/crate_tomatoes.tscn").instantiate())
