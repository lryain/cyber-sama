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
	var row = Global.settings_tree.create_row()
	container.add_child(row)
	container.move_child(row, 1)

func _process(_dt):
	# TODO probably bad perfance, only update on change
	var margin = max((self.size.x - 1200) / 2, 20)
	$OuterGap.add_theme_constant_override("margin_left", margin)
	$OuterGap.add_theme_constant_override("margin_right", margin)

func _on_back_pressed():
	exit()

func exit():
	Global.save_settings()
	super()
