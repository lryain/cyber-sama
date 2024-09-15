# Hurry Curry! - a game about cooking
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
extends Control
class_name Lobby

const MAX_BOT_COUNT_PER_TYPE: int = 16
const PLAYER = preload("res://menu/lobby/player.tscn")

var map_count
var selected_map := 0
var selected_map_name: String

var bots_enabled := false
var bot_counts := {}
var bot_reset_buttons := {}
var bot_display_names := {
	"simple": tr("Simple chef"),
	"waiter": tr("Waiter"),
	"frank": tr("Frank Miller")
}

var difficulty_names = [tr("Easy"), tr("Moderate"), tr("Hard"), tr("Very hard"), tr("Unplayable")]

@onready var game: Game = $"../Game"
@onready var player_container = $MarginContainer/VBoxContainer/Players

@onready var map_name_label = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/HBoxContainer/Map/Name
@onready var map_player_label = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/HBoxContainer/Map/Players
@onready var map_difficulty_label = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/HBoxContainer/Map/Difficulty
@onready var map_list_container = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/MapList/VBoxContainer
@onready var map_list = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/MapList

@onready var map_selector = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/HBoxContainer
@onready var prev_map = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/Left
@onready var next_map = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer2/Right

@onready var bots_container = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/Bots
@onready var bot_settings = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/Bots/ScrollContainerCustom/BotSettings
@onready var bot_settings_conainer = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/Bots/ScrollContainerCustom

@onready var join_spectate = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/VBoxContainer/JoinSpectate
@onready var start_button = $HBoxContainer/Bottom/MarginContainer/VBoxContainer/VBoxContainer/Start

func _ready():
	game.update_players.connect(update_players)
	initialize()
	game.data_updated.connect(initialize)
	game.joined.connect(_on_game_joined)
	game.left.connect(_on_game_left)
	check_for_music()

func initialize():
	map_count = game.maps.size()
	
	for c in map_list_container.get_children():
		c.queue_free()
	for c in bot_settings.get_children():
		c.queue_free()
	
	var i := 0
	for m in game.maps:
		var b := Button.new()
		b.name = m[0]
		b.text = "%s (%d)" % [m[1]["name"], m[1]["players"]]
		b.pressed.connect(select_map.bind(i))
		b.focus_entered.connect(select_map.bind(i))
		map_list_container.add_child(b)
		i += 1
	select_map(0)
	
	for algo_id: String in game.bot_algos:
		if algo_id == "customer" or algo_id == "test":
			continue
		
		bot_counts[algo_id] = 0
		
		var h := HBoxContainer.new()
		h.name = algo_id
		var add := Button.new()
		add.text = "+"
		var reset := Button.new()
		bot_reset_buttons[algo_id] = reset
		update_bot_reset_text(algo_id)
		reset.size_flags_horizontal = SIZE_EXPAND_FILL
		var remove := Button.new()
		remove.text = "-"
		h.add_child(remove)
		h.add_child(reset)
		h.add_child(add)
		add.pressed.connect(increase_bot_count.bind(algo_id))
		reset.pressed.connect(reset_bot_count.bind(algo_id))
		remove.pressed.connect(decrease_bot_count.bind(algo_id))
		bot_settings.add_child(h)

func select_map(i: int):
	if i >= map_count:
		return
	selected_map = i
	var map_data: Dictionary = game.maps[i][1]
	map_name_label.text = map_data["name"]
	map_player_label.text = tr("%d players recommended") % map_data["players"]
	map_difficulty_label.text = difficulty_names[map_data["difficulty"] - 1]
	selected_map_name = game.maps[i][0]
	map_list_container.get_child(i).grab_focus()

func increase_bot_count(algo_id: String):
	bot_counts[algo_id] = clampi(bot_counts[algo_id] + 1, 0, MAX_BOT_COUNT_PER_TYPE)
	update_bot_reset_text(algo_id)

func decrease_bot_count(algo_id: String):
	bot_counts[algo_id] = clampi(bot_counts[algo_id] - 1, 0, MAX_BOT_COUNT_PER_TYPE)
	update_bot_reset_text(algo_id)

func reset_bot_count(algo_id: String):
	bot_counts[algo_id] = 0
	update_bot_reset_text(algo_id)

func update_bot_reset_text(algo_id: String):
	var display_name: String = bot_display_names[algo_id] if bot_display_names.has(algo_id) else algo_id
	bot_reset_buttons[algo_id].text = "%s (%d)" % [display_name, bot_counts[algo_id]]

func update_players(player_list: Dictionary):
	for i in player_container.get_children():
		i.queue_free()

	for i in player_list.keys():
		var p: PlayerTag = PLAYER.instantiate()
		player_container.add_child(p)
		p.setup(player_list[i].username)

func _input(_event):
	if not visible:
		return

	if Input.is_action_just_pressed("previous") and not prev_map.disabled:
		prev_map.emit_signal("pressed")
	elif Input.is_action_just_pressed("next") and not next_map.disabled:
		next_map.emit_signal("pressed")

func _on_game_joined():
	map_selector.show()
	map_list.show()
	bots_container.show()
	start_button.disabled = false

func _on_game_left():
	map_selector.hide()
	map_list.hide()
	bots_container.hide()
	start_button.disabled = true

func _on_left_pressed():
	selected_map = (selected_map - 1) % map_count
	select_map(selected_map)

func _on_right_pressed():
	selected_map = (selected_map + 1) % map_count
	select_map(selected_map)

func _on_controller_button_pressed():
	if selected_map_name != null:
		var start_msg := "/start %s" % selected_map_name
		
		if bots_enabled:
			for k in bot_counts.keys():
				for i in range(bot_counts[k]):
					start_msg += "\nsummon-bot %s" % k
		
		game.mp.send_chat(game.player_id, start_msg)
		Sound.play_music("stop") # TODO: Game music enter

func _on_join_spectate_pressed():
	if game.is_joined:
		game.leave()
		join_spectate.text = tr("Join game")
	elif not game.join_sent:
		game.join()
		join_spectate.text = tr("Spectate")

func check_for_music():
	if visible:
		Sound.play_music("Lobby")
	else:
		Sound.play_music("stop") # TODO: Game music enter

func _on_enable_bots_toggled(toggled_on):
	bots_enabled = toggled_on
	bot_settings_conainer.visible = toggled_on
	bots_container.size_flags_vertical = SIZE_EXPAND_FILL if toggled_on else SIZE_FILL
