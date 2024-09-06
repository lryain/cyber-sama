# Hurry Curry! - a game about cooking
# Copyright 2024 tpart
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

@onready var container = $OuterGap/Panel/InnerGap/VBoxContainer

func _ready():
	super()
	Global.settings_tree._update_row()
	container.add_child(Global.settings_tree.row)
	container.move_child(Global.settings_tree.row, 1)

func _on_back_pressed():
	exit()

func exit():
	Global.save_settings()
	super()
