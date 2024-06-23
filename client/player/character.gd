# Undercooked - a game about cooking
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
extends Node3D
class_name Character

@onready var hand_animations = $HandAnimations

func _ready():
	play_animation("idle")

func play_animation(name_: String):
	hand_animations.play(name_)

func _on_hand_animations_animation_finished(name_):
	hand_animations.play(name_)
