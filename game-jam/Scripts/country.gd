extends Node2D

@onready var total_buildings : float = get_child_count()
var leaning_blue : bool = 0
var leaning_percent : float = 0
const swing_max_chance : int = 25
const building_swing_chance : int = 75

func _ready() -> void:
	leaning_blue = Get_Leaning_Percent() > 50

func _process(_delta: float) -> void:
	leaning_percent = Get_Leaning_Percent()

func Update_Country() -> void:
	if (leaning_percent > 50 and !leaning_blue or leaning_percent < 50 and leaning_blue):
		leaning_blue = !leaning_blue
	elif (!leaning_blue and (leaning_percent-50)/50*swing_max_chance or leaning_blue and (50-leaning_percent)/50*swing_max_chance):
		leaning_blue = !leaning_blue
		Swing_Buildings()

func Swing_Buildings() -> void:
	for child : Node2D in get_children():
		if (randi_range(0, 100) <= building_swing_chance):
			child.leaning_percent = 100 if leaning_blue else 0

func Invest_Building_Type(delta: float, building_type: String, invest_speed: float) -> void:
	for child : Node2D in get_children():
		if (child.building_type == building_type):
			child.leaning_percent = invest_speed * delta

func Get_Leaning_Percent() -> float:
	return Get_Building_Status() / total_buildings * 100

func Get_Building_Status() -> float:
	var total_blue_leaning = 0

	for child : Node2D in get_children():
		if child.leaning_percent > 0:
			total_blue_leaning += 1
	return total_blue_leaning
