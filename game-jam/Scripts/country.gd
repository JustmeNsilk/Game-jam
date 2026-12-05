extends Node2D

@onready var total_buildings : int = get_child_count()
var total_leaning : int = 0


func _process(delta: float) -> void:
	total_leaning = Get_Building_Status() / total_buildings * 100


func Get_Building_Status() -> int:
	var total_green_leaning = 0

	for child : Node2D in get_children():
		if child.leaning > 0:
			total_green_leaning += 1
	return total_green_leaning
