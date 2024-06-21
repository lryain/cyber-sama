class_name CuttingBoard
extends CounterBase

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	base.add_child(load("res://models/prefabs/map/cuttingboard.tscn").instantiate())
