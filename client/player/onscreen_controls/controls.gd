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
extends CanvasLayer

@onready var buttons = $Buttons
@onready var boost = $Buttons/Boost
@onready var interact = $Buttons/Interact
@onready var modulate_color = $MovementStick.pressed_color

func _ready():
	apply_touch(Global.using_touch)
	Global.using_touch_change.connect(apply_touch)

func apply_touch(touch):
	print("APPPLYING", touch)
	visible = touch

func _on_boost_pressed():
	Input.action_press("boost")
	boost.modulate = modulate_color

func _on_boost_released():
	Input.action_release("boost")
	boost.modulate = Color.WHITE

func _on_interact_pressed():
	Input.action_press("interact")
	interact.modulate = modulate_color

func _on_interact_released():
	Input.action_release("interact")
	interact.modulate = Color.WHITE
