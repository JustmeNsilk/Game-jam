extends Node2D

@export_enum("Military", "Factory", "School") var building_type: String

var update_frequency : float = 1
@onready var next_update : float = Time.get_unix_time_from_system() + update_frequency

var leaning_percent : float = 0
const swing_speed : float = 2

const COLOUR_BLUE : PackedColorArray = [Color(0xff0000ff), Color(0x00ff00ff), Color(0x0000ffff), Color(0xff0000ff), Color(0x00ff00ff), Color(0x0000ffff)]
const COLOUR_RED : PackedColorArray = [Color(0xff0000ff), Color(0x00ff00ff), Color(0x0000ffff)]

func _process(delta: float) -> void:
	if (Time.get_unix_time_from_system() >= next_update):
		next_update = Time.get_unix_time_from_system() + update_frequency
		Callable(self, building_type).call()
	$Sprite2D.material.set_shader_parameter("replace", COLOUR_BLUE if leaning_percent > 50 else COLOUR_RED)

func Military() -> void:
	leaning_percent += randf_range(-swing_speed, (100-leaning_percent)/100*swing_speed)

func Factory() -> void:
	pass

func School() -> void:
	leaning_percent += randf_range(swing_speed, -(leaning_percent)/100*swing_speed)
