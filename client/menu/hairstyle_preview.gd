# Hurry Curry! - a game about cooking
# Copyright 2024 nokoe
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
class_name HairstylePreview
extends VBoxContainer

signal selected(character: int)

func setup(character: int, group: ButtonGroup):
	$HairViewport/Node3D/Character.select_hairstyle(character)
	$Select.button_group = group
	$Select.text = tr("Hairstyle %d") % (character + 1) # TODO localize
	$Select.pressed.connect(func(): selected.emit(character))
