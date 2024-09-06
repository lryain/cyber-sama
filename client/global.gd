# Hurry Curry! - a game about cooking
# Copyright 2024 tpart
# Copyright 2024 metamuffin
# Copyright 2024 nokoe
# Copyright 2024 BigBrotherNii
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
class_name G
extends Node

signal using_joypad_change(using: bool)
signal using_touch_change(using: bool)

var default_profile := {
	"username": "Giovanni",
	"character": 0,
	"last_server_url": "",
	"hints": {
		"has_seen_nametags": false,
		"has_moved": false,
		"has_boosted": false,
		"has_interacted": false,
		"has_rotated": false,
		"has_reset": false,
		"has_zoomed": false,
		"has_seen_performance": false,
		"has_seen_join_while_running": false
	}
}
var languages := language_array()
var using_joypad := false
var using_touch := false

# profile and settings are stored in a Dictionary[String, Any]
var profile: Dictionary
var settings: Dictionary

var settings_tree: GameSetting

var server_url = ""
var error_message = ""

var focused_node: Control

func _ready():
	profile = load_dict("user://profile", default_profile)
	settings_tree = Settings.get_root()
	load_settings("user://settings")

	get_viewport().gui_focus_changed.connect(Sound.play_hover_maybe)
	get_viewport().gui_focus_changed.connect(func(node): focused_node = node)

func _input(event):
	if Input.is_action_just_pressed("fullscreen"):
		match Global.get_setting("graphics.fullscreen"):
			"keep":
				if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
					DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
				else:
					DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
			"always": set_setting("graphics.fullscreen", "never")
			"never": set_setting("graphics.fullscreen", "always")

	# Update using_joypad variable
	if event is InputEventMouseButton or event is InputEventKey:
		if using_joypad:
			using_joypad = false
			using_joypad_change.emit(using_joypad)
	elif event is InputEventJoypadButton or event is InputEventJoypadMotion:
		if not using_joypad:
			using_joypad = true
			using_joypad_change.emit(using_joypad)
	
	# Update using_touch variable
	if get_setting("ui.touch_controls") == 0: # Only if set to automatic
		if event is InputEventScreenTouch or event is InputEventScreenDrag:
			if not using_touch:
				using_touch = true
				using_touch_change.emit(using_touch)
		if event is InputEventKey or event is InputEventJoypadButton or event is InputEventJoypadMotion:
			if using_touch:
				using_touch = false
				using_touch_change.emit(using_touch)

func save_profile():
	save_dict("user://profile", profile)

func save_settings():
	save_dict("user://settings", settings)

func save_dict(path: String, dict: Dictionary):
	var f = FileAccess.open(path, FileAccess.WRITE)
	var to_save = dict.duplicate(true)
	f.store_var(to_save, true)

func load_dict(path: String, default: Dictionary) -> Dictionary:
	# TOCTOU here. Godot docs says its fine.
	if not FileAccess.file_exists(path):
		print("Skip profile load")
		return default
	var f = FileAccess.open(path, FileAccess.READ)
	var saved_dict = f.get_var(true)
	return saved_dict

func load_settings(path: String):
	if FileAccess.file_exists(path):
		var f = FileAccess.open(path, FileAccess.READ)
		settings = f.get_var(true)
	else:
		print("No settings file found.")
		settings = {}
	settings_tree.check()
	save_settings()

func on_mobile() -> bool:
	var os_name := OS.get_name()
	return os_name == "Android" or os_name == "iOS"

func on_high_end() -> bool:
	if on_mobile():
		return false
	return on_vulkan()

func on_vulkan() -> bool:
	return ProjectSettings.get_setting("rendering/rendering_device/driver") == "vulkan"

func get_setting(key: String):
	if !Global.settings.has(key):
		push_error("Tried to access setting \"%s\", which does not exist (missing key)" % key)
		return null
	return Global.settings[key]

func set_setting_unchecked(key: String, value):
	if value is Array:
		Global.settings[key] = value.duplicate(true)
	else:
		Global.settings[key] = value
	Global.save_settings()

func set_setting(key: String, value):
	if !Global.settings.has(key):
		push_error("Tried to set setting \"%s\", which does not yet exist (missing key)" % key)
		return
	else: set_setting_unchecked(key, value)
	
func get_profile(key: String):
	if profile.has(key):
		return profile[key]
	else:
		push_error("Tried to access profile setting \"%s\", which does not exist (missing key)" % key)
		return null

func set_profile(key: String, value):
	if !profile.has(key):
		push_error("Tried to set profile setting \"%s\", which does not yet exist (missing key)" % key)
		return
	if profile[key] != value:
		profile[key] = value
		save_profile()

func set_hint(key: String, value: bool):
	if !profile["hints"].has(key):
		push_error("Tried to set hint \"%s\", which does not yet exist (missing key)" % key)
	if profile["hints"][key] != value:
		if value:
			set_setting("tutorial_started", true)
		profile["hints"][key] = value
		save_profile()

func get_hint(key: String):
	if profile["hints"].has(key):
		return profile["hints"][key]
	else:
		push_error("Tried to access hint \"%s\", which does not exist (missing key)" % key)
		return null

static func interpolate(current, target, dt):
	return target + (current - target) * exp(-dt)

static func interpolate_angle(current, target, dt):
	current = fmod(current, PI * 2)
	target = fmod(target, PI * 2)
	if target - current > PI: target -= PI * 2
	elif current - target > PI: current -= PI * 2
	return target + (current - target) * exp(-dt)

# TODO not working in all cases yet but there was an attempt
static func interpolate_angle_closest_quarter(current, target, dt):
	current = fmod(current, PI * 2)
	target = fmod(target, PI * 2)
	while abs(target - current) > PI / 4.:
		if target - current < 0: target += PI / 2
		else: target -= PI / 2
	return target + (current - target) * exp(-dt)

func find_menu(node: Node) -> Menu:
	if node is Menu: return node
	else: return find_menu(node.get_parent())

const NATIVE_LANGUAGE_NAMES = {
	"en": "English",
	"de": "Deutsch",
	"fr": "Français",
	"es": "Español",
	"eu": "euskara",
	"ja": "日本語",
	"he": "עִברִית",
	"tr": "Türkçe",
	"fi": "suomen",
	"ar": "العربية",
	"zh_Hans": "中文 (简化字)",
	"zh_Hant": "中文 (繁體字)",
	"pl": "Polski",
	"pt": "Português",
}

func language_display(l: String): return "%s (%s)" % [NATIVE_LANGUAGE_NAMES[l], l]
func language_array() -> Array:
	var lang: Array = [["system", tr("System default")]]
	var to_order: Array = []
	for l in TranslationServer.get_loaded_locales():
		to_order.append([l, language_display(l)])
	to_order.append(["en", language_display("en")])
	to_order = sort_language_array(to_order)
	for i in to_order:
		lang.append(i)
	return lang

func sort_language_array(lang: Array) -> Array:
	var sorting_array: Array = []
	var sorted_lang: Array = []
	for i in lang.size():
		sorting_array.append(lang[i][0])
	sorting_array.sort()
	for shorthand in sorting_array:
		for arr in lang:
			if arr[0] == shorthand:
				sorted_lang.append(arr)
	return sorted_lang
