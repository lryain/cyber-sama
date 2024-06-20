class_name Table
extends FullTile

func setup(rename: String, neighbors: Array):
	super.setup(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/table_round_A_small.tscn").instantiate())
