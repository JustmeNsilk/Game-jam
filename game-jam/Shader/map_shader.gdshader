shader_type canvas_item;

const int colour_count = 6;
instance uniform bool east_colour = false;
instance uniform bool west_colour = false;

uniform vec4[colour_count] original_east : source_color;
uniform vec4[colour_count] original_west : source_color;

uniform vec4[colour_count] red : source_color;
uniform vec4[colour_count] blue : source_color;

vec4 swap_color(vec4 color) {
	for (int i = 0; i < colour_count; i++)
		if (color == original_east[i])
			return east_colour ? blue[i] : red[i];
	for (int i = 0; i < colour_count; i++)
		if (color == original_west[i])
			return west_colour ? blue[i] : red[i];
	return color;
}

void fragment() {
	COLOR = swap_color(texture(TEXTURE, UV));
}