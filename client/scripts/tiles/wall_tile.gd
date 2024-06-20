class_name WallTile
extends FullTile

func setup(rename: String, neighbors: Array):
	super.setup(rename, neighbors)
	var facing = 0
	for i in range(4):
		if neighbors[i] != null&&tile_name(neighbors[i]) != "wall":
			facing = i
	turn_facing(facing)
