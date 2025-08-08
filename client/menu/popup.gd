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
class_name MenuPopup

@onready var message := $MarginContainer/CenterContainer/Panel/MarginContainer/VBoxContainer/Message
@onready var button_container := $MarginContainer/CenterContainer/Panel/MarginContainer/VBoxContainer/HBoxContainer

class Data:
	var buttons: Array[Button]
	var text: String

func _ready():
	var setup: Data = self.data
	for i in setup.buttons:
		button_container.add_child(i)
		i.pressed.connect(exit)
	message.text = setup.text
	super()
