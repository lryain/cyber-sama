# Hurry Curry! - a game about cooking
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
extends Menu

func _ready():
	super()
	for i in range(1, 6):
		var texture := TextureRect.new()
		texture.texture = load("res://menu/book/book_%d.webp" % i)
		texture.expand_mode = TextureRect.EXPAND_FIT_WIDTH
		texture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		texture.custom_minimum_size = get_viewport_rect().size
		$ScrollContainer/VBoxContainer.add_child(texture)

func menu_anim_open(): pass
func menu_anim_exit(): pass
