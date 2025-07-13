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
class_name Leek
extends Item

func _init(owned_by_: Node3D):
	super(owned_by_)
	var leek: Node3D = load("res://map/items/leek.tscn").instantiate()
	leek.rotation_degrees = Vector3(90, 0, 0)
	leek.position.z = -.25
	leek.position.y = .1
	base.add_child(leek)
