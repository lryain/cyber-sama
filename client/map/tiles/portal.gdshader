/*
    Hurry Curry! - a game about cooking
    Copyright (C) 2025 Hurry Curry! Contributors

    This program is free software: you can redistribute it and/or modify
    it under the terms of the GNU Affero General Public License as published by
    the Free Software Foundation, version 3 of the License only.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU Affero General Public License for more details.

    You should have received a copy of the GNU Affero General Public License
    along with this program.  If not, see <https://www.gnu.org/licenses/>.

*/
shader_type spatial;
render_mode unshaded;

uniform sampler2D screen_texture : hint_screen_texture, repeat_enable, filter_nearest;

varying vec3 world_camera;
varying vec3 world_position;

uniform float type : hint_range(-1.0, 1.0);
uniform float size : hint_range(0.0, 2.0);
uniform vec3 glow : source_color;

void vertex() {
	MODELVIEW_MATRIX = VIEW_MATRIX * mat4(
		INV_VIEW_MATRIX[0],
		INV_VIEW_MATRIX[1],
		INV_VIEW_MATRIX[2],
		MODEL_MATRIX[3]
	);
	world_position = VERTEX;
	world_camera = (inverse(MODELVIEW_MATRIX) * vec4(0, 0, 0, 1)).xyz;
}

vec2 rv_to_screen(mat4 pm, vec3 rv) {
	vec4 k = pm * vec4(rv*1000.0, 1.0);
	k /= k.w;
	return (k.xy + 1.) / 2.;
}

void fragment() {
	vec3 ray = world_camera / size;
	vec3 rv = normalize(world_position - world_camera);
	
	vec3 o = ray + length(ray)*rv;
	float d = length(o) - 1.;
	rv += o / (exp(d*2.)-1.) * type * 0.08;
	vec2 screen = rv_to_screen(PROJECTION_MATRIX, rv);
	vec3 col = d<0. ? vec3(type*0.5+0.5) : texture(screen_texture, screen).rgb;
	col += glow * exp(d < 0. ? d*30. : d*-10.);
	ALBEDO = col;
}
