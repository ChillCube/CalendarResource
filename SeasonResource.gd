@tool
extends Resource
class_name SeasonResource

@export var _name: String = "Season"
@export var start_month_index: int = 0
@export var end_month_index: int = 2

func contains_month(month_idx: int) -> bool:
	if start_month_index <= end_month_index:
		return month_idx >= start_month_index and month_idx <= end_month_index
	# wraps across the year boundary (e.g. winter: Nov–Jan)
	return month_idx >= start_month_index or month_idx <= end_month_index
