@tool
extends Resource
class_name DateResource

@export var calendar : CalendarResource
@export var days_since_start : int = 0:
	set(val):
		days_since_start = val
		if not calendar or calendar.months.is_empty() or calendar.get_days_in_a_year() == 0:
			return
		var yr = calendar.get_year(val)
		var day_of_the_year = calendar.get_day_of_the_year(val)
		day = calendar.get_day_of_the_month(day_of_the_year, yr)
		var month_res = calendar.get_month_by_days_in_the_year(day_of_the_year, yr)
		month = month_res._name if month_res != null else ""
		year = yr
		weekday = calendar.get_weekday(val)
		season = calendar.get_season_name(val)
		formatted_date = calendar.format_date(val)
		moon_phases.clear()
		for i in calendar.moons.size():
			var moon = calendar.moons[i]
			if moon == null:
				continue
			moon_phases.append("%s: %s" % [moon._name, moon.get_phase_name(val)])

@export_group("date visualisation (auto-generated)")
@export var day : int ## Don't edit this. It's meant for visualisation
@export var weekday : String ## Don't edit this. It's meant for visualisation
@export var month : String ## Don't edit this. It's meant for visualisation
@export var year : int ## Don't edit this. It's meant for visualisation
@export var season : String ## Don't edit this. It's meant for visualisation
@export var formatted_date : String ## Don't edit this. It's meant for visualisation
@export var moon_phases : Array[String] ## Don't edit this. It's meant for visualisation
