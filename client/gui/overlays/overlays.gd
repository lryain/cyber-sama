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
extends Control
class_name Overlays

func _ready():
	Settings.hook_changed_init("ui.hide_overlays", false, func (v): visible = not v)

func _input(_event):
	if Input.is_action_just_pressed("toggle_overlay"):
		Global.set_setting("ui.hide_overlays", not Global.get_setting("ui.hide_overlays"))
