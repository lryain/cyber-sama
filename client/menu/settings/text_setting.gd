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
class_name TextSetting
extends GameSetting

var placeholder: String

func _init(new_description: String, new_preset: String, new_placeholder: String = ""):
	super(new_description, new_preset)
	placeholder = new_placeholder

func _update_row():
	super()
	row.value_node = LineEdit.new()
	row.value_node.text = _value
	row.value_node.placeholder_text = placeholder

func fetch_setting():
	if row != null:
		_value = row.value_node.text

func set_value(v):
	super(v)
	if row != null:
		row.value_node.text = _value
