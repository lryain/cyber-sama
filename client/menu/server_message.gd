# Hurry Curry! - a game about cooking
# Copyright 2024 tpart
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
extends MarginContainer
class_name ServerMessage

@onready var popup_timer = $PopupTimer
@onready var popup_label = $VBoxContainer/ServerMessage/CenterContainer/Label

func display_popup(msg: String):
	popup_label.text = msg
	show()
	popup_timer.start()

func _on_popup_timer_timeout():
	hide()
