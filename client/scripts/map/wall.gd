class_name Wall
extends WallTile

func setup(rename: String, neighbors: Array):
	super.setup(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/wall.tscn").instantiate())
