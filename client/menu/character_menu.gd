# Undercooked - a game about cooking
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
extends Control

@onready var character: Character = $Character
@onready var num_hairstyles := character.hairstyles.keys().size()

func _ready():
	$VBoxContainer/top_panel/a/username.text = Global.settings["username"]
	character.select_hairstyle(Global.settings["character"])

func _notification(what):
	if what == NOTIFICATION_PREDELETE:
		Global.save_profile()

func _on_back_pressed():
	$SceneTransition.transition_to("res://menu/main_menu.tscn")

func _on_username_text_changed(new_text):
	Global.settings["username"] = new_text

func _on_character_back_pressed():
	Global.settings["character"] = (Global.settings["character"] - 1) % num_hairstyles
	character.select_hairstyle(Global.settings["character"])
	Global.save_profile()

func _on_character_forward_pressed():
	Global.settings["character"] = (Global.settings["character"] + 1) % num_hairstyles
	character.select_hairstyle(Global.settings["character"])
	Global.save_profile()
