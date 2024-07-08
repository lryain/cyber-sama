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

func _ready():
	get_tree().get_root().connect("go_back_requested", open_ingame_menu)
	super()

func _input(_event):
	if Input.is_action_just_pressed("ui_menu"):
		open_ingame_menu()

func open_ingame_menu():
	if popup != null: return
	Sound.play_click()
	submenu("res://menu/ingame.tscn")
