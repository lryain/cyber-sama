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
class_name Sink
extends Counter

var bubbles: SinkBubbles = preload("res://map/tiles/sink_bubbles.tscn").instantiate()

func _init(rename: String, neighbors: Array):
	super(rename, neighbors)
	base.add_child(bubbles)
	match kind:
		CounterKind.STRAIGHT:
			base.add_child(load("res://map/tiles/sink.tscn").instantiate())
		CounterKind.STRAIGHT_BACKSPLASH:
			base.add_child(load("res://map/tiles/sink_backsplash.tscn").instantiate())
		_:
			base.add_child(load("res://map/tiles/sink.tscn").instantiate())

func progress(p: float, warn: bool):
	super(p, warn)
	if item is Plate:
		bubbles.start()

func finish(warn: bool):
	super(warn)
	bubbles.stop()

func set_item(i: Item):
	super(i)
	self.bubbles.stop()

func take_item() -> Item:
	self.bubbles.stop()
	return super()
