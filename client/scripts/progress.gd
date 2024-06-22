class_name ProgressBar3D
extends MeshInstance3D

func set_progress(progress: float, bad: bool):
	var mat: ShaderMaterial = self.get_active_material(0)
	mat.set_shader_parameter("progress", progress)
	mat.set_shader_parameter("bad", bad)
