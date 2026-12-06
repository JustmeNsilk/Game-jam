extends Node

@export var money = 0

@export var cycle_frequency : float = 25
@onready var next_cycle : float = Time.get_unix_time_from_system() + cycle_frequency

@onready var EAST : Node2D = $Map/East
@onready var WEST : Node2D = $Map/West

func _ready() -> void:
	$Map/Sprite2D.set_instance_shader_parameter("east_colour", EAST.leaning_blue)
	$Map/Sprite2D.set_instance_shader_parameter("west_colour", WEST.leaning_blue)

func _process(_delta: float) -> void:
	if (Time.get_unix_time_from_system() >= next_cycle):
		next_cycle = Time.get_unix_time_from_system() + cycle_frequency
		Update_Cycle()

func Update_Cycle() -> void:
	print("Cycle Update")
	EAST.Update_Country()
	$Map/Sprite2D.set_instance_shader_parameter("east_colour", EAST.leaning_blue)
	WEST.Update_Country()
	$Map/Sprite2D.set_instance_shader_parameter("west_colour", WEST.leaning_blue)
