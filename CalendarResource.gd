@tool
extends Resource
class_name CalendarResource

@export_group("units")
@export var weekdays : Array[String] = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
@export var months : Array[MonthResource]
@export var moons : Array[MoonResource]
@export var seasons : Array[SeasonResource]

@export_group("date format")
@export var date_format : String = "{weekday}, {day} {month} {year}":
	set(val):
		date_format = val
		output = format_date(1)
@export var output : String = "" ## Don't edit this. Preview of date_format applied to day 1.
@export var year_name : String = "The year"
@export var days_name : String = "Day"
@export var week_name : String = "Week"
@export var week_count : bool = false

func get_days_in_a_year() -> int:
	var days = 0
	for month in months:
		if month == null:
			continue
		days += month.days
	return days

func get_days_in_year(year: int) -> int:
	var days = 0
	for month in months:
		if month == null:
			continue
		days += month.get_days(year)
	return days

func get_month(id: int) -> MonthResource:
	if months.is_empty() or id < 0 or id >= months.size():
		return null
	return months[id]

func get_month_index_by_days_in_the_year(day_of_year: int, year: int = 1) -> int:
	var days_left = day_of_year
	var idx = 0
	for month in months:
		if month == null:
			idx += 1
			continue
		if days_left > month.get_days(year):
			days_left -= month.get_days(year)
			idx += 1
		else:
			return idx
	return 0

func get_month_by_days_in_the_year(day_of_year: int, year: int = 1) -> MonthResource:
	var days_left = day_of_year
	for month in months:
		if month == null:
			continue
		if days_left > month.get_days(year):
			days_left -= month.get_days(year)
		else:
			return month
	if months.is_empty():
		return null
	return months[0]

func get_day_of_the_month(day_of_year: int, year: int = 1) -> int:
	var days_left = day_of_year
	for month in months:
		if month == null:
			continue
		var m_days = month.get_days(year)
		if days_left > m_days:
			days_left -= m_days
		else:
			return days_left
	return days_left

func get_year(days: int) -> int:
	if get_days_in_a_year() == 0:
		return 0
	var year = 0
	var remaining = days
	while remaining > 0:
		year += 1
		var year_len = get_days_in_year(year)
		if year_len == 0:
			return year
		remaining -= year_len
	return year

func get_weekday(days: int) -> String:
	if weekdays.is_empty():
		return ""
	return weekdays[days % weekdays.size()]

func get_week(days: int) -> int:
	if weekdays.is_empty():
		return 0
	return (days / weekdays.size()) + 1

func get_day_of_the_year(days: int) -> int:
	if get_days_in_a_year() == 0:
		return 0
	var year = 1
	while true:
		var year_len = get_days_in_year(year)
		if year_len == 0:
			return 0
		if days <= year_len:
			return days
		days -= year_len
		year += 1
	return days

func get_moon_phase(moon_index: int, days: int) -> String:
	if moons.is_empty() or moon_index < 0 or moon_index >= moons.size():
		return ""
	var moon = moons[moon_index]
	if moon == null:
		return ""
	return moon.get_phase_name(days)

func get_season(days: int) -> SeasonResource:
	if seasons.is_empty() or months.is_empty() or get_days_in_a_year() == 0:
		return null
	var yr = get_year(days)
	var day_of_year = get_day_of_the_year(days)
	var month_idx = get_month_index_by_days_in_the_year(day_of_year, yr)
	for season in seasons:
		if season == null:
			continue
		if season.contains_month(month_idx):
			return season
	return null

func get_season_name(days: int) -> String:
	var s = get_season(days)
	return s._name if s != null else ""

func format_date(days: int) -> String:
	if months.is_empty() or get_days_in_a_year() == 0:
		return date_format
	var day_of_year = get_day_of_the_year(days)
	var yr = get_year(days)
	var month_res = get_month_by_days_in_the_year(day_of_year, yr)
	var result = date_format
	result = result.replace("{weekday}", get_weekday(days))
	result = result.replace("{day}", str(get_day_of_the_month(day_of_year, yr)))
	result = result.replace("{month}", month_res._name if month_res != null else "")
	result = result.replace("{year}", str(yr))
	result = result.replace("{year_name}", year_name)
	result = result.replace("{week}", str(get_week(days)))
	result = result.replace("{week_name}", week_name)
	result = result.replace("{days_name}", days_name)
	result = result.replace("{day_of_year}", str(day_of_year))
	result = result.replace("{season}", get_season_name(days))
	for i in moons.size():
		var moon = moons[i]
		if moon == null:
			continue
		result = result.replace("{moon_%d}" % i, moon.get_phase_name(days))
	return result
