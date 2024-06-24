# Undercooked - a game about cooking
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
class_name LeekTomatoJuicePot
extends TomatoJuicePot

func _init(owned_by_: Node3D):
	super(owned_by_)
	var leek: Node3D = load("res://map/items/leek.tscn").instantiate()
	leek.rotation_degrees = Vector3(14.5, 0, -25)
	leek.position.x = .03
	base.add_child(leek)
