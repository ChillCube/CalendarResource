@tool
extends Resource
class_name MonthResource

@export var _name : String = ""
@export var days : int = 30
@export_group("leap year")
@export var leap_year_interval : int = 0  # 0 = disabled
@export var leap_extra_days : int = 1

func get_days(year: int) -> int:
	if leap_year_interval > 0 and year % leap_year_interval == 0:
		return days + leap_extra_days
	return days
