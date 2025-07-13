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
class_name Icecream
extends Item

var model: MeshInstance3D = load("res://map/items/icecream.tscn").instantiate()

func _init(owned_by_: Node3D, color: Color):
	super(owned_by_)
	var mat: BaseMaterial3D = model.get_active_material(1)
	mat.albedo_color = color
	base.add_child(model)
