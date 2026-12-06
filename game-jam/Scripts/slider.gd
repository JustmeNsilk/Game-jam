extends Node

@onready var SLIDER_EAST = $Slider_East
@onready var SLIDER_WEST = $Slider_West


func _Update_Slider_East(leaning_percent: float):
	print("East :", leaning_percent)
	SLIDER_EAST.offset.x = leaning_percent/100*700

func _Update_Slider_West(leaning_percent: float):
	SLIDER_WEST.offset.x = leaning_percent/100*730
