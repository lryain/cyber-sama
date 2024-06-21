class_name Table
extends FullTile

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/table_round_A_small.tscn").instantiate())
