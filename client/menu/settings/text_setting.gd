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
class_name TextSetting
extends GameSetting

var placeholder: String

func _init(new_id: String, new_default: String, new_placeholder: String = ""):
	super(new_id, new_default)
	placeholder = new_placeholder

func create_row():
	var row = super()
	row.value_node = LineEdit.new()
	row.value_node.placeholder_text = placeholder
	row.value_node.text_changed.connect(func(text): Global.set_setting(key, text))
	Settings.hook_changed_init(key, true,
		func(text):
			if is_instance_valid(row):
				var pos = row.value_node.caret_column
				row.value_node.text = text
				row.value_node.caret_column = pos
	)
	return row
