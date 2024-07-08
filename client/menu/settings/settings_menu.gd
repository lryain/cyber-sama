# Hurry Curry! - a game about cooking
# Copyright 2024 metamuffin
# Copyright 2024 tpart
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
extends Menu

@onready var options: VBoxContainer = $OuterGap/Panel/InnerGap/VBoxContainer/ScrollContainer/Options

func _on_back_pressed():
	Global.save_settings()
	Global.update_language()
	Global.update_fullscreen()
	exit()

func _ready():
	super()
	update_rows()

func update_rows(fix_focus = false):
	for c in options.get_children():
		c.queue_free()
	
	for k in Global.settings.keys():
		var row: SettingsRow = Global.settings[k].get_row()
		options.add_child(row)
	
	if fix_focus:
		pass
		# TODO: Not implemented!
		# await get_tree().process_frame
		# Global.focus_first(self)
