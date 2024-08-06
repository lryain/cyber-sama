# Hurry Curry! - a game about cooking
# Copyright 2024 tpart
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
extends ScrollContainer
class_name ScrollContainerCustom

# Adds support for scrolling with joypad and touch

const SCROLL_SPEED := 1000.

func _process(delta):
	if Input.get_axis("scroll_up", "scroll_down") != 0.:
		set_deferred("scroll_vertical", scroll_vertical + Input.get_axis("scroll_up", "scroll_down") * delta * SCROLL_SPEED)

func _input(event):
	if event is InputEventScreenDrag:
		set_deferred("scroll_vertical", scroll_vertical - event.relative.y)
