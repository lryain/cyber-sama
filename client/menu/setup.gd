# Hurry Curry! - a game about cooking
# Copyright 2024 metamuffin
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
extends Menu

const SCROLL_SPEED := 500.

var character := -1

@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var username: LineEdit = $ScrollContainer/Control/TextureRect/PaperMargin/Contents/NameEntry/LineEdit
@onready var character_opts: Container = $ScrollContainer/Control/TextureRect/PaperMargin/Contents/SelectUniform/UniformEntry
@onready var character_model: Character = $ScrollContainer/Control/TextureRect/PaperMargin/Contents/SelectUniform/HairViewport/Node3D/Character
@onready var sign: AudioStreamPlayer = $Sign
@onready var sign_button: Button = $ScrollContainer/Control/TextureRect/PaperMargin/Contents/Signatures/EmployeeMargin/Sign/Signature
@onready var scroll: ScrollContainer = $ScrollContainer

func _ready():
	anim.play("paper_slide")
	for i in character_opts.get_children().size():
		var box: CheckBox = character_opts.get_child(i)
		box.pressed.connect(_character_selected.bind(i))
	super()

func _character_selected(idx: int):
	character = idx
	character_model.select_hairstyle(character)

func _process(delta):
	var s = Input.get_axis("rotate_up", "rotate_down")
	scroll.set_deferred("scroll_vertical", scroll.scroll_vertical + s * delta * SCROLL_SPEED)

func _on_sign_pressed():
	if username.text == "": OS.alert("Name field cannot be empty."); return
	if character == -1: OS.alert("Hairstyle needs to be selected."); return

	sign_button.disabled = true

	sign.play()
	await sign.finished
	anim.play_backwards("paper_slide")
	await anim.animation_finished

	Global.set_profile("username", username.text)
	Global.set_profile("character", character)

	Global.set_setting("setup_complete", true)
	replace_menu("res://menu/main.tscn")
