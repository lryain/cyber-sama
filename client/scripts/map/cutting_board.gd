class_name CuttingBoard
extends CounterBase

func setup(rename: String, neighbors: Array):
	super.setup(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/cuttingboard.tscn").instantiate())
