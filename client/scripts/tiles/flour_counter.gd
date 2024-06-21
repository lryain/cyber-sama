class_name FlourCounter
extends CounterBase

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	var bag = load("res://models/prefabs/map/bag.tscn").instantiate()
	bag.position = interact_target()
	bag.rotation_degrees.y = 45
	base.add_child(bag)
