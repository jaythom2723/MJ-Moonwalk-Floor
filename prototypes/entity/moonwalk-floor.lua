local floor = table.deepcopy(data.raw.tile["refined-concrete"])

floor.name = "mj-moonwalk-floor"
-- invert the walking speed modifier so that we go backwards instead of forwards
floor.walking_speed_modifier = settings.startup["mj-moonwalk-speed"].value
floor.minable = {
    mining_time = 0.2,
    result = "mj-moonwalk-floor"
}

return floor
