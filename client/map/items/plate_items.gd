# Hurry Curry! - a game about cooking
# Copyright 2024 metamuffin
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
class_name PlateItems

class BreadSliceP extends Plate:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		base.add_child(load("res://map/items/bread_slice.tscn").instantiate())

class BreadSliceSlicedTomatoP extends BreadSliceP:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		var tomato = load("res://map/items/sliced_tomato.tscn").instantiate()
		tomato.position.y = .05
		base.add_child(tomato)

class BreadSliceSlicedTomatoSteakP extends BreadSliceSteakP:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		var tomato = load("res://map/items/sliced_tomato.tscn").instantiate()
		tomato.position.y = .15
		base.add_child(tomato)

class BreadSliceSteakP extends BreadSliceP:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		var steak = load("res://map/items/steak.tscn").instantiate()
		steak.position.y = .05
		base.add_child(steak)

class CurryP extends PlateFill:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		set_color(Color(.75, .45, .1))

class CookedRiceCurryP extends Plate:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		var fill = load("res://map/items/cooked-rice-curry-fill.tscn").instantiate()
		add_child(fill)

class DirtyP extends Plate:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		base.add_child(load("res://map/items/dirt.tscn").instantiate())

class SlicedTomatoP extends Plate:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		base.add_child(load("res://map/items/sliced_tomato.tscn").instantiate())

class SlicedTomatoSteakP extends SteakP:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		var tomato = load("res://map/items/sliced_tomato.tscn").instantiate()
		tomato.position.y = .1
		base.add_child(tomato)

class SteakP extends Plate:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		base.add_child(load("res://map/items/steak.tscn").instantiate())

class StrawberryIcecreamP extends IcecreamPlate:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		set_color(Color(.98, .55, .71))

class TomatoSoupP extends PlateFill:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		set_color(Color(1., .3, .2))

class NigiriP extends Plate:
	func _init(owned_by_: Node3D):
		super(owned_by_)
		base.add_child(load("res://map/items/nigiri.tscn").instantiate())
