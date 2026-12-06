extends Node2D

signal Update_Slider(float)

@export var profit : float = 100
@export var profit_temp : float = 1.2

@export var quota : float = 100
@export var quota_multiplier : float = 1.2

@onready var total_buildings : float = get_child_count()
var leaning_blue : bool = 0
var leaning_percent : float = 0
const swing_max_chance : int = 25
const building_swing_chance : int = 75

var invest_dict : Dictionary = {"Military" : 0, "Factory" : 0, "School" : 0}

func _ready() -> void:
	leaning_blue = Get_Leaning_Percent() > 50

func _process(delta: float) -> void:
	leaning_percent = Get_Leaning_Percent()
	Update_Slider.emit(leaning_percent)
	if (invest_dict["Military"] or invest_dict["Factory"] or invest_dict["School"]):
		Invest_Buildings(delta)

func Update_Country() -> void:
	quota *= quota_multiplier
	if (leaning_percent > 50 and !leaning_blue or leaning_percent < 50 and leaning_blue):
		leaning_blue = !leaning_blue
	elif ((!leaning_blue and randi_range(0, 100) < abs((leaning_percent-50)/50*swing_max_chance)) or
			leaning_blue and randi_range(0, 100) < abs((50-leaning_percent)/50*swing_max_chance)):
		leaning_blue = !leaning_blue
		Swing_Buildings()

func Swing_Buildings() -> void:
	for child : Node2D in get_children():
		if (randi_range(0, 100) <= building_swing_chance):
			child.leaning_percent = 100 if leaning_blue else 0

func Invest_Buildings(delta: float) -> void:
	for child : Node2D in get_children():
		child.leaning_percent += invest_dict[child.building_type] * delta


func Get_Leaning_Percent() -> float:
	return Get_Building_Status() / total_buildings * 100

func Get_Building_Status() -> float:
	var total_blue_leaning = 0

	for child : Node2D in get_children():
		if child.leaning_percent > 50:
			total_blue_leaning += 1
	return total_blue_leaning


func _Set_Invest(military: float, factory: float, school: float) -> void:
	invest_dict = {"Military" : military, "Factory" : factory, "School" : school}
