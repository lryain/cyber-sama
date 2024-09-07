# Hurry Curry! - a game about cooking
# Copyright 2024 nokoe
# Copyright 2024 metamuffin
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
class_name ItemFactory
extends Object

static func produce(name: String, owned_by: Node3D) -> Item:
	var c = name.split(":")
	name = c[0]
	contents = c[1].split(",") if c.length > 1 else []

	match name:
		"bread-slice": return BreadSlice.new(owned_by)
		"bun": return Bun.new(owned_by)
		"sliced-bun": return SlicedBun.new(owned_by)
		"bread": return Bread.new(owned_by)
		"burned": return Burned.new(owned_by)
		"coconut": return Coconut.new(owned_by)
		"dough": return Dough.new(owned_by)
		"fish": return Fish.new(owned_by)
		"flour": return Flour.new(owned_by)
		"leek": return Leek.new(owned_by)
		"strawberry-mochi": return MochiItems.StrawberryM.new(owned_by)
		"nigiri": return Nigiri.new(owned_by)
		"raw-steak": return RawSteak.new(owned_by)
		"rice": return Rice.new(owned_by)
		"sliced-fish": return SlicedFish.new(owned_by)
		"sliced-tomato-plate": return PlateItems.SlicedTomatoP.new(owned_by)
		"sliced-tomato-steak-plate": return PlateItems.SlicedTomatoSteakP.new(owned_by)
		"sliced-tomato": return SlicedTomato.new(owned_by)
		"strawberry": return Strawberry.new(owned_by)
		"tomato": return Tomato.new(owned_by)

		"pot": return Pot.new(owned_by, contents)
		"foodprocessor": return FoodProcessor.new(owned_by, contents)
		"glass": return Glass.new(owned_by, contents)
		"plate": return Plate.new(owned_by, contents)

		var t: return GenericItem.new(owned_by, t)
