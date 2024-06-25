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
class_name Grass
extends Tile

func _init(rename: String, _neighbors: Array):
	super(rename, _neighbors)
	#var grass_tile = load("res://map/tiles/grass.tscn").instantiate()
	#grass_tile.position += Vector3(0.5, 0, 0.5)
	#add_child(floor_tile)
