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
class_name FlourCounter
extends CounterBase

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	var bag = load("res://map/items/flour.tscn").instantiate()
	# this is supposed to be overridden
	@warning_ignore("static_called_on_instance")
	bag.position = interact_target()
	bag.rotation_degrees.y = 45
	base.add_child(bag)
