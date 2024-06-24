# Undercooked - a game about cooking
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
class_name GenericItem
extends Item

func _init(owned_by_: Node3D, t: String):
	super(owned_by_)
	#add_child(load("res://models/prefabs/map/bag.tscn").instantiate())
	var mesh = MeshInstance3D.new()
	var text = TextMesh.new()
	var mat = StandardMaterial3D.new()
	text.text = t
	text.font = SystemFont.new()
	text.depth = 0
	mesh.mesh = text
	mesh.position.y = 0.5
	mesh.scale = Vector3(3, 3, 3)
	mat.billboard_mode = mat.BILLBOARD_ENABLED
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	text.material = mat
	base.add_child(mesh)
