shader_type canvas_item;

const int colour_count = 6;
instance uniform bool colour_index = false;
uniform vec4[colour_count] original : source_color;
uniform vec4[colour_count] red : source_color;
uniform vec4[colour_count] blue : source_color;

vec4 swap_color(vec4 color) {
	for (int i = 0; i < colour_count; i ++)
		if (color == original[i])
			return colour_index ? blue[i] : red[i];
	return color;
}

void fragment() {
	COLOR = swap_color(texture(TEXTURE, UV));
}