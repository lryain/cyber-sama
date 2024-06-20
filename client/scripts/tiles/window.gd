class_name WallWindow
extends WallTile

func setup(rename: String, neighbors: Array):
	super.setup(rename, neighbors)
	match kind:
		WallKind.STRAIGHT:
			base.add_child(load("res://models/prefabs/map/window.tscn").instantiate())
		WallKind.OUTER_CORNER:
			push_warning("There is no corner window!")
			base.add_child(load("res://models/prefabs/map/window.tscn").instantiate())
