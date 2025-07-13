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
class_name HouseTile
extends WallTile

func _init(ctx: TileFactory.TileCC):
	walls = [
		"house-wall",
		"house-balcony",
		"house-oriel",
		"house-door",
	]

	env = [
		"house-roof",
		"house-roof-chimney",
		"house-side"
	]
	super(ctx)
	if kind == WallKind.OUTER_CORNER:
		base.add_child(load("res://map/tiles/house/corner.tscn").instantiate())

func get_base_mesh():
	return preload("res://map/tiles/street.tscn").instantiate()
