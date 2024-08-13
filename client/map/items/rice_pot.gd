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
class_name RicePot
extends Pot

var fill: MeshInstance3D = load("res://map/items/rice_content.tscn").instantiate()

func _init(owned_by_: Node3D):
	super(owned_by_)
	set_color(Color(1., 1., .8))
	add_child(fill)

func set_color(c: Color):
	var mat: BaseMaterial3D = fill.get_active_material(0)
	mat.albedo_color = c
