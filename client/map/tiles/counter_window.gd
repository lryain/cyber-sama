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
class_name CounterWindow
extends WallTile

static func interact_target() -> Vector3:
	return Vector3(0, 0.625, 0)

func _init(ctx: TileFactory.TileCC):
	super(ctx)
	match kind:
		WallKind.STRAIGHT:
			add_dyed_mesh(ctx, load("res://map/tiles/counter_window.tscn").instantiate())
		WallKind.OUTER_CORNER:
			push_warning("There is no corner counter window!")
			add_dyed_mesh(ctx, load("res://map/tiles/counter_window.tscn").instantiate())
