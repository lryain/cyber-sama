# Hurry Curry! - a game about cooking
# Copyright 2024 Rusty Striker
# Copyright 2024 nokoe
# Copyright 2024 tpart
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
class_name FoodProcessorFill
extends Item

var fill: MeshInstance3D = load("res://map/items/food_processor_fill.tscn").instantiate()

func _init(owned_by_: Node3D, c: Color):
	super(owned_by_)
	var mat: BaseMaterial3D = fill.get_active_material(0)
	mat.albedo_color = c
	add_child(fill)
