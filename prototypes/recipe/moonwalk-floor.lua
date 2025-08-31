local floor = {
    type = "recipe",
    name = "mj-moonwalk-floor",
    category = "crafting-with-fluid",
    energy_required = 15,
    enabled = true,
    ingredients = {
        { type = "item",  name = "stone", amount = 2 },
        { type = "fluid", name = "water", amount = 10 }
    },
    results = {
        { type = "item", name = "mj-moonwalk-floor", amount = 5 }
    }
}

return floor
