@tool
extends Resource
class_name MoonResource

@export var _name: String = "Moon"
@export var cycle_length: int = 28
@export var offset: int = 0  # shift the starting phase by this many days
@export var phase_names: Array[String] = ["New Moon", "Waxing Crescent", "First Quarter", "Waxing Gibbous", "Full Moon", "Waning Gibbous", "Last Quarter", "Waning Crescent"]

func get_cycle_progress(days: int) -> float:
	if cycle_length <= 0:
		return 0.0
	return float((days + offset) % cycle_length) / float(cycle_length)

func get_phase_index(days: int) -> int:
	if phase_names.is_empty() or cycle_length <= 0:
		return 0
	return int(get_cycle_progress(days) * phase_names.size())

func get_phase_name(days: int) -> String:
	if cycle_length <= 0:
		return ""
	if phase_names.is_empty():
		return "Phase %d/%d" % [(days + offset) % cycle_length + 1, cycle_length]
	return phase_names[get_phase_index(days)]
