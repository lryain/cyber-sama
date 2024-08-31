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
class_name SettingsCategory
extends Object

var name: String
var id: String
var settings: Dictionary # Dictionary[String, GameSetting]
var presets # Array[Preset] | null

func _init(new_name: String, new_id: String, new_settings: Dictionary, new_presets = null):
	name = new_name
	id = new_id
	settings = new_settings
	presets = new_presets 
