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
class_name Entry
extends Menu

func _ready():
	super()
	get_window().title = "Hurry Curry!"

	var args = OS.get_cmdline_user_args()
	if args.size() == 1:
		await submenu("res://gui/menus/game.tscn", args[0])
	elif not Global.get_setting("gameplay.setup_completed"):
		await submenu("res://gui/menus/setup/setup.tscn")
	else:
		await submenu("res://gui/menus/main/main.tscn")

	print("Menu stack empty, quitting game.")
	get_tree().quit()

func quit():
	pass
