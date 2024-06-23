class_name Marker
extends Node3D

@onready var _cube: MeshInstance3D = $Cube

func set_interactive(val: bool):
	var mat: ShaderMaterial = _cube.get_active_material(0)
	mat.set_shader_parameter("interactive", val)
