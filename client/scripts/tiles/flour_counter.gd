class_name FlourCounter
extends CounterBase

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	var bag = load("res://models/prefabs/map/bag.tscn").instantiate()
	# this is supposed to be overridden
	@warning_ignore("static_called_on_instance")
	bag.position = interact_target()
	bag.rotation_degrees.y = 45
	base.add_child(bag)
