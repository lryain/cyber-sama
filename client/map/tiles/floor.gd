# Hurry Curry! - a game about cooking
# Copyright 2024 nokoe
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
class_name Floor
extends Tile

var opt: bool

func _init(ctx: TileFactory.TileCC):
	opt = ctx.floor_mesher != null
	super(ctx)
	if not base_mesh: ctx.floor_mesher.add_tile(ctx.position)

func get_base_mesh():
	if opt: return null
	else: return preload("res://map/tiles/floor.tscn").instantiate()
