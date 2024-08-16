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
class_name ItemBubble
extends MeshInstance3D

signal submit_message

@onready var base: Node3D = $SubViewport/ItemMessage/VBoxContainer/SubViewportContainer/SubViewport/ItemBase
@onready var progress: ProgressBar = $SubViewport/ItemMessage/VBoxContainer/ProgressBar

var item: Item

var timeout_remaining := 0.

func set_item(t: String, timeout_initial: float, timeout_remaining_: float):
	visible = true
	item = ItemFactory.produce(t, base)
	base.add_child(item)
	
	timeout_remaining = timeout_remaining_
	progress.max_value = timeout_initial
	progress.value = timeout_remaining

func remove_item():
	visible = false
	if item != null:
		item.queue_free()

func _process(delta):
	if visible:
		item.rotation.y += delta * TAU * .05
		timeout_remaining -= delta
		progress.value = timeout_remaining
