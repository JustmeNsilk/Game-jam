extends Node2D

@export_enum("Military", "Factory", "School") var building_type: String
@export_range(0, 100, 1) var leaning_percent : float
@onready var SPRITE : Sprite2D = $Sprite2D
@onready var COUNTRY : Node = get_parent()

@onready var next_update : float = Time.get_unix_time_from_system() + update_frequency
var update_frequency : float = 1
const swing_speed : float = 2


func _ready() -> void:
	SPRITE.set_instance_shader_parameter("colour_index", leaning_percent > 50)
	if (building_type == "Military"):
		SPRITE.region_rect.position =  Vector2(256, 256)
	if (building_type == "Factory"):
		SPRITE.region_rect.position =  Vector2(512, 0)
	if (building_type == "School"):
		SPRITE.region_rect.position =  Vector2(0, 0)

func _process(_delta: float) -> void:
	if (Time.get_unix_time_from_system() >= next_update && building_type):
		next_update = Time.get_unix_time_from_system() + update_frequency
		Callable(self, building_type).call()
		leaning_percent = clamp(leaning_percent, 0, 100)
	SPRITE.set_instance_shader_parameter("colour_index", leaning_percent > 50)

func Military() -> void:
	leaning_percent += randf_range(-swing_speed, (100-leaning_percent)/100*swing_speed)

func Factory() -> void:
	leaning_percent += randf_range(0, (COUNTRY.leaning_percent-50)/50*swing_speed)

func School() -> void:
	leaning_percent += randf_range(swing_speed, -(leaning_percent)/100*swing_speed)
