extends Node2D

var update_frequency : float = 1
@onready var next_update : float = Time.get_unix_time_from_system() + update_frequency

@export_enum("Military", "Factory", "School") var building_type: String
var leaning : int = 0


func _process(delta: float) -> void:
	if (Time.get_unix_time_from_system() >= next_update):
		next_update = Time.get_unix_time_from_system() + update_frequency
		Callable(self, building_type).call()


func Military() -> void:
	pass


func Factory() -> void:
	pass


func School() -> void:
	pass
