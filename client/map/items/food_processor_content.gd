# Hurry Curry! - a game about cooking
# Copyright 2024 Rusty Striker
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
class_name FoodProcessorContent
extends FoodProcessor

var content: MeshInstance3D = load("res://map/items/food_processor_content.tscn").instantiate()

func _init(owned_by_: Node3D):
	super(owned_by_)
	add_child(content)

func set_color(c: Color):
	var mat: BaseMaterial3D = content.get_active_material(0).duplicate(true)
	mat.albedo_color = c
	content.material_override = mat
