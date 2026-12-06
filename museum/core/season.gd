extends RefCounted
## The year (SB-016) as pure functions of time: no nodes, no state, no random generator.
##
## A game year is 48 days of 360 s, i.e. 12 months of four days (owner's choice: a year can be watched in minutes at x10
## and x40, and the day length itself does not change). Phase 0 is spring, 0.25 summer, 0.5 autumn, 0.75 winter.
##
## The sun path is the calculated astronomy for about 49 degrees north, used as a target rather than a source: noon is
## 64 degrees in summer and 18 degrees in winter, and the day is 16 h in summer and 8 h in winter. The function is a
## smooth annual cycle; the day's own cycles (fire flicker, animals, work) do not read it and still divide the day.
##
## Everything here is deterministic: the same t and day length give the same season, sun, field and foliage.

const YEAR_DAYS := 48.0                 # 12 months x 4 days
const MONTH_DAYS := 4.0
const SEASONS: Array[String] = ["spring", "summer", "autumn", "winter"]
const SUMMER_PHASE := 0.25
const WINTER_PHASE := 0.75
const SUMMER_NOON_DEG := 64.0
const WINTER_NOON_DEG := 18.0
const SUMMER_DAY_HOURS := 16.0
const WINTER_DAY_HOURS := 8.0

const FIELD_STATES: Array[String] = ["ploughed", "sown", "green", "ripe", "stubble", "fallow"]
const FIELD_COLORS := {
	"ploughed": Color("#5a4028"),
	"sown": Color("#8a7550"),
	"green": Color("#5f7d3a"),
	"ripe": Color("#c2a24b"),
	"stubble": Color("#b49a63"),
	"fallow": Color("#7b7a4a"),
}
const GRASS_COLORS := {
	"spring": Color("#7fa34e"),
	"summer": Color("#5c7438"),
	"autumn": Color("#8a7844"),
	"winter": Color("#9a9788"),
}
const SKY_TINTS := {
	"spring": Color("#d9ecff"),
	"summer": Color("#ffffff"),
	"autumn": Color("#ffe0b0"),
	"winter": Color("#cfd8e6"),
}
const SKY_AMOUNTS := {"spring": 0.12, "summer": 0.0, "autumn": 0.10, "winter": 0.22}
const AMBIENT_TINTS := {
	"spring": Color("#dbe8cf"),
	"summer": Color("#ffffff"),
	"autumn": Color("#f0d2a6"),
	"winter": Color("#c9d4e6"),
}
const AMBIENT_AMOUNTS := {"spring": 0.10, "summer": 0.0, "autumn": 0.10, "winter": 0.18}

## Length of one game year in seconds.
static func year_length(day_length: float = 360.0) -> float:
	return YEAR_DAYS * day_length

## The annual phase in [0, 1): 0 spring, 0.25 summer, 0.5 autumn, 0.75 winter.
static func phase(t: float, day_length: float = 360.0) -> float:
	return fposmod(t / year_length(day_length), 1.0)

## 0 spring, 1 summer, 2 autumn, 3 winter.
static func season_index(t: float, day_length: float = 360.0) -> int:
	return int(floorf(phase(t, day_length) * 4.0)) % SEASONS.size()

## "spring", "summer", "autumn" or "winter".
static func season(t: float, day_length: float = 360.0) -> String:
	return SEASONS[season_index(t, day_length)]

## 0 winter .. 1 summer (the value core/weather.gd and core/soundscape.gd take): 0.5 at the equinoxes.
static func value(t: float, day_length: float = 360.0) -> float:
	return 0.5 + 0.5 * cos(TAU * (phase(t, day_length) - SUMMER_PHASE))

## Noon sun altitude in degrees: 64 in summer, 18 in winter, 41 at the equinoxes.
static func noon_altitude(t: float, day_length: float = 360.0) -> float:
	return noon_altitude_for_value(value(t, day_length))

static func noon_altitude_for_value(season_value: float) -> float:
	return WINTER_NOON_DEG + (SUMMER_NOON_DEG - WINTER_NOON_DEG) * clampf(season_value, 0.0, 1.0)

## Daylight length in hours: 16 in summer, 8 in winter, 12 at the equinoxes.
static func daylight_hours(t: float, day_length: float = 360.0) -> float:
	return daylight_hours_for_value(value(t, day_length))

static func daylight_hours_for_value(season_value: float) -> float:
	return WINTER_DAY_HOURS + (SUMMER_DAY_HOURS - WINTER_DAY_HOURS) * clampf(season_value, 0.0, 1.0)

## Sunrise as a fraction of the day (0 = midnight): 1/6 in summer, 1/3 in winter.
static func sunrise(t: float, day_length: float = 360.0) -> float:
	return sunrise_for_value(value(t, day_length))

static func sunrise_for_value(season_value: float) -> float:
	return 0.5 - daylight_hours_for_value(season_value) / 48.0

## Sunset as a fraction of the day: 5/6 in summer, 2/3 in winter.
static func sunset(t: float, day_length: float = 360.0) -> float:
	return sunset_for_value(value(t, day_length))

static func sunset_for_value(season_value: float) -> float:
	return 0.5 + daylight_hours_for_value(season_value) / 48.0

## Sun elevation -1..1 (1 at noon, 0 at sunrise and sunset, negative at night), smooth through the whole day.
static func elevation(t: float, day_length: float = 360.0) -> float:
	return elevation_for_value(t, day_length, value(t, day_length))

static func elevation_for_value(t: float, day_length: float, season_value: float) -> float:
	var f := fposmod(t / day_length, 1.0)
	var c0 := cos(TAU * (sunrise_for_value(season_value) - 0.5))
	var e := (cos(TAU * (f - 0.5)) - c0) / (1.0 - c0)
	if e < 0.0:                                   # midnight is -1 whatever the season, as the old clock had it
		e /= -((-1.0 - c0) / (1.0 - c0))
	return e

## The day fraction with elevation `e` (morning for `evening` false, evening for true), for tests and keys.
static func fraction_at_elevation(e: float, season_value: float, evening: bool = false) -> float:
	var c0 := cos(TAU * (sunrise_for_value(season_value) - 0.5))
	var c := clampf(c0 + e * (1.0 - c0), -1.0, 1.0)
	var d := acos(c) / TAU
	return 0.5 + d if evening else 0.5 - d

## 0 at night, 1 by day, smooth in between (twilight).
static func daylight(t: float, day_length: float = 360.0) -> float:
	return daylight_for_value(t, day_length, value(t, day_length))

static func daylight_for_value(t: float, day_length: float, season_value: float) -> float:
	return smoothstep(-0.15, 0.3, elevation_for_value(t, day_length, season_value))

## How much snow lies on the ground, 0..1: only around midwinter.
static func snow_cover(t: float, day_length: float = 360.0) -> float:
	var d := absf(phase(t, day_length) - WINTER_PHASE)
	d = minf(d, 1.0 - d)
	return 1.0 - smoothstep(0.0, 0.125, d)

## The state of field `index` at time t. Fields are staggered by about a day, so they do not all change on one frame.
static func field_state(t: float, index: int = 0, day_length: float = 360.0) -> String:
	return field_state_at_phase(phase(t, day_length), index)

static func field_state_at_phase(year_phase: float, index: int = 0) -> String:
	var p := fposmod(year_phase - 0.006 * float(index), 1.0)
	if p < 0.03:
		return "ploughed"
	if p < 0.25:
		return "sown"
	if p < 0.42:
		return "green"
	if p < 0.50:
		return "ripe"
	if p < 0.62:
		return "stubble"
	return "fallow"

## The colour of a field state.
static func field_color(state: String) -> Color:
	return FIELD_COLORS.get(state, FIELD_COLORS.fallow)

## The colour of grass in a season.
static func grass_color(season_id: String) -> Color:
	return GRASS_COLORS.get(season_id, GRASS_COLORS.summer)

## The time at annual phase `p` (the year slider sets the day to its start).
static func time_at_year(_t: float, p: float, day_length: float = 360.0) -> float:
	return fposmod(p, 1.0) * year_length(day_length)

## A tint for the leaves of an oak or a hazel (kind is the tree kind from the village data).
static func foliage_tint(season_id: String, kind: String) -> Color:
	var hazel := kind.contains("hazel")
	match season_id:
		"spring":
			return Color("#c8e87a") if not hazel else Color("#d4ef8a")
		"autumn":
			return Color("#c07a2a") if not hazel else Color("#c99a38")
		"winter":
			return Color("#8a7a62") if not hazel else Color("#8d7f68")
	return Color("#5f8f3f") if not hazel else Color("#6f9f48")

## How much leaf is on a tree, 0..1: oak keeps more in autumn than hazel; winter is bare.
static func foliage_density(season_id: String, kind: String) -> float:
	var hazel := kind.contains("hazel")
	match season_id:
		"winter":
			return 0.0
		"autumn":
			return 0.55 if hazel else 0.75
		"spring":
			return 0.85
	return 1.0

## The colour the sky turns towards in a season and how far (0 = the day's own colour, unchanged).
static func sky_tint(season_id: String) -> Color:
	return SKY_TINTS.get(season_id, Color.WHITE)

static func sky_amount(season_id: String) -> float:
	return float(SKY_AMOUNTS.get(season_id, 0.0))

static func ambient_tint(season_id: String) -> Color:
	return AMBIENT_TINTS.get(season_id, Color.WHITE)

static func ambient_amount(season_id: String) -> float:
	return float(AMBIENT_AMOUNTS.get(season_id, 0.0))
