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
class_name ToggleSetting
extends GameSetting

func _init(new_id: String, new_default: bool):
	super(new_id, new_default)

func _update_row():
	super()
	row.value_node = CheckButton.new()
	row.value_node.button_pressed = Global.get_setting(key)
	if not row.value_node.pressed.is_connected(from_ui):
		row.value_node.pressed.connect(from_ui)

func from_ui():
	Global.set_setting(key, row.value_node.button_pressed)
