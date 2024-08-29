# Hurry Curry! - a game about cooking
# Copyright 2024 nokoe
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
class_name ChatBubble
extends MeshInstance3D

@onready var label: Label = $SubViewport/ChatMessage/Label
@onready var input: LineEdit = $LineEdit

var editing := false

func set_text(t: String):
	visible = true
	label.text = t

func remove_text():
	visible = false
	label.text = ""
