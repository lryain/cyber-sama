class_name Crate
extends Counter

static func interact_target() -> Vector3:
	return Vector3(0, 0.25, 0)

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
