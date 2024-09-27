# Hurry Curry! - a game about cooking
# Copyright 2024 metamuffin
# Copyright 2024 nokoe
# Copyright 2024 BigBrotherNii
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

func _ready():
	super()
	if OS.has_feature("web"):
		quit_button.hide()
	Sound.play_music("MainMenu")
	ServerList.fetch_server_list()

func _menu_cover(state):
	$side.visible = not state

func _on_quit_pressed():
	quit()

func _on_credits_pressed():
	submenu("res://menu/credits.tscn")

func _on_change_character_pressed():
	replace_menu("res://menu/character.tscn")

func _on_settings_pressed():
	submenu("res://menu/settings.tscn")

func _on_play_pressed():
	submenu("res://menu/play.tscn")
