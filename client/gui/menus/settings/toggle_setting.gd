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
class_name ToggleSetting
extends GameSetting

func _init(new_id: String, new_default: bool):
	super(new_id, new_default)

func create_row():
	var row = super()
	row.value_node = CheckButton.new()
	row.value_node.pressed.connect(func(): Settings.write(key, row.value_node.button_pressed))
	Settings.hook_changed_init(key, row.value_node,
		func(value):
			if is_instance_valid(row):
				row.value_node.button_pressed = value
	)
	return row
