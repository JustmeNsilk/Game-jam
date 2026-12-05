extends Node2D

@onready var total_buildings : int = get_child_count()
var leaning_blue : bool = 0
var leaning_percent : int = 0
const swing_max_chance : int = 25


func _ready() -> void:
	leaning_blue = Get_Leaning_Percent() > 50
	print(leaning_blue)

func _process(delta: float) -> void:
	leaning_percent = Get_Leaning_Percent()

func Update_Country() -> void:
	if (leaning_percent > 50 and !leaning_blue or leaning_percent < 50 and leaning_blue):
		leaning_blue = !leaning_blue
	elif (!leaning_blue and (leaning_percent-50)/50*swing_max_chance or leaning_blue and (50-leaning_percent)/50*swing_max_chance):
		leaning_blue = !leaning_blue

func Get_Leaning_Percent() -> int:
	return Get_Building_Status() / total_buildings * 100

func Get_Building_Status() -> int:
	var total_blue_leaning = 0

	for child : Node2D in get_children():
		if child.leaning_percent > 0:
			total_blue_leaning += 1
	return total_blue_leaning
