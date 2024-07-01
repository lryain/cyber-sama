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
class_name Plate
extends Item

func _init(owned_by_: Node3D):
	super(owned_by_)
	add_child(load("res://map/items/plate.tscn").instantiate())
	take_sound.setup([preload("res://map/sounds/plate_up.ogg")])
	put_sound.setup([preload("res://map/sounds/plate_down.ogg")])

func take():
	take_sound.play_random()
	super()

func put():
	put_sound.play_random()
	super()

static func base_position() -> Vector3:
	return Vector3(0., 0.05, 0.)
