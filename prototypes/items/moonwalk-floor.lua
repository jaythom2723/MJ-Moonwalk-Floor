local floor = {
    type = "item",
    name = "mj-moonwalk-floor",
    order = "b[concrete]-d[moonwalk-floor]",
    subgroup = "terrain",
    icon = "__base__/graphics/icons/concrete.png",
    stack_size = 100,
    place_as_tile = {
        result = "mj-moonwalk-floor",
        condition_size = 1,
        condition = { layers = { water_tile = true } }
    },
}

return floor
