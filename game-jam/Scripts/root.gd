extends Node

signal _Set_Invest(military: float, factory: float, school: float)

@export var money : float = 1000

@export var cycle_frequency : float = 6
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
	EAST.Update_Country()
	$Map/Sprite2D.set_instance_shader_parameter("east_colour", EAST.leaning_blue)
	WEST.Update_Country()
	$Map/Sprite2D.set_instance_shader_parameter("west_colour", WEST.leaning_blue)
	
	if (EAST.leaning_blue != WEST.leaning_blue):
		money += EAST.profit + WEST.profit
	money -= EAST.quota + WEST.quota
	print("Money :", money)
