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
class_name Conveyor
extends Floor

var conveyor: ConveyorModel = preload("res://map/tiles/conveyor.tscn").instantiate()

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	base.add_child(conveyor)

static func interact_target() -> Vector3:
	return Vector3(0., .425, 0.)

func pass_to(tile: Tile):
	super(tile)
	var dir: Vector3 = (tile.position - position)
	conveyor.to_direction(Vector2(dir.x, dir.z).normalized())
