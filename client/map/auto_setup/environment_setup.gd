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
extends WorldEnvironment
class_name EnvironmentSetup

@export var allow_sdfgi := true

func set_sky(sky_name: String):
	environment.sky.sky_material = load("res://map/environment/presets/%s_sky.tres" % sky_name)

func _ready():
	pass
	#Global.settings_changed.connect(apply_settings)

# TODO
#func apply_settings():
	#environment.ssao_enabled = Global.get_setting("graphics.ssao")
	#environment.sdfgi_enabled = Global.get_setting("graphics.gi") == "sdfgi" and allow_sdfgi
	#environment.glow_enabled = Global.get_setting("graphics.glow")
	#if !Global.on_vulkan():
		#environment.environment.tonemap_exposure = 0.5
