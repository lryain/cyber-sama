# Hurry Curry! - a game about cooking
# Copyright (C) 2025 Hurry Curry! contributors
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License as published by
# the Free Software Foundation, version 3 of the License only.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU Affero General Public License for more details.
#
# You should have received a copy of the GNU Affero General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.
#
class_name Chair
extends Tile

func _init(ctx: TileFactory.TileCC):
	super(ctx)
	var chair = preload("res://map/tiles/chair.tscn").instantiate()
	var facing = 0;
	for i in range(4):
		if G.has_one(ctx.neighbors[i], ["coveyor", "table", "counter"]):
			facing = i
			break

	base.add_child(chair)
	turn_facing(facing)
