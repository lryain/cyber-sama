extends Counter
class_name CounterBase

func setup(rename: String, neighbors: Array):
	super.setup(rename, neighbors)
	match kind:
		CounterKind.OUTER_CORNER:
			base.add_child(load("res://models/prefabs/map/kitchencounter_outercorner.tscn").instantiate())
		CounterKind.STRAIGHT:
			base.add_child(load("res://models/prefabs/map/kitchencounter_straight_A.tscn").instantiate())
		CounterKind.STRAIGHT_BACKSPLASH:
			base.add_child(load("res://models/prefabs/map/kitchencounter_straight_A_backsplash.tscn").instantiate())
	turn_facing(facing)
