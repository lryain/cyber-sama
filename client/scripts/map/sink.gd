class_name Sink
extends Counter

func setup(rename: String, neighbors: Array):
	super.setup(rename, neighbors)
	match kind:
		CounterKind.STRAIGHT:
			base.add_child(load("res://models/prefabs/map/kitchencounter_sink.tscn").instantiate())
		CounterKind.STRAIGHT_BACKSPLASH:
			base.add_child(load("res://models/prefabs/map/kitchencounter_sink_backsplash.tscn").instantiate())
		_:
			base.add_child(load("res://models/prefabs/map/kitchencounter_sink.tscn").instantiate())
