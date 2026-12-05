extends Node

@export var cycle_frequency : float = 30
@onready var next_cycle : float = Time.get_unix_time_from_system() + cycle_frequency


func _process(delta: float) -> void:
	if (Time.get_unix_time_from_system() >= next_cycle):
		next_cycle = Time.get_unix_time_from_system() + cycle_frequency
		Update_Cycle()


func Update_Cycle() -> void:
	print("Cycle Update")
