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
extends Menu

@onready var quit_button = $side/margin/options/first/quit
@onready var margin_container: MarginContainer = $side/margin

func _ready():
	super()
	var os_name := OS.get_name()
	if os_name == "Web" or os_name == "Android" or os_name == "iOS":
		quit_button.hide()
	Sound.play_music("MainMenu")
	ServerList.one_shot()

func _menu_cover(state):
	$side.visible = not state

func _on_quit_pressed():
	quit()

func _on_about_pressed():
	submenu("res://menu/about.tscn")

func _on_change_character_pressed():
	replace_menu("res://menu/character.tscn", null, "res://menu/main.tscn")

func _on_settings_pressed():
	submenu("res://menu/settings.tscn")

func _on_play_pressed():
	submenu("res://menu/play.tscn")
