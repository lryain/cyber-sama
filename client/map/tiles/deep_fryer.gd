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
class_name DeepFryer
extends CounterBase

var deep_fryer = load("res://map/tiles/deep_fryer.tscn").instantiate()

func _init(ctx: TileFactory.TileCC):
	super(ctx)
	base.add_child(deep_fryer)

func set_item(i: Item):
	super(i)
	if i != null:
		i.rotation_target = item_base.global_rotation.y + PI

static func interact_target() -> Vector3:
	return Vector3(0., 0.55, 0.)
