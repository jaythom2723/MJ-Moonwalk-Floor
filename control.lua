script.on_init(function()
    storage.player_on_moonwalk_floor = storage.player_on_moonwalk_floor or {}
end)

script.on_event(defines.events.on_player_joined_game, function(event)
    local player = game.players[event.player_index]
    if not player.valid then return end

    storage.player_on_moonwalk_floor[event.player_index] = false
end)

script.on_event(defines.events.on_player_left_game, function(event)
    storage.player_on_moonwalk_floor[event.player_index] = nil
end)

-- TODO: make sure the HEE HEE sound effect ONLY plays when someone is moving
-- TODO: add a setting to change it to where instead of global, it plays locally
-- TODO: remove the printing mechanic

script.on_event(defines.events.on_player_changed_position, function(event)
    local ply_index = event.player_index
    local player = game.players[ply_index]

    local surface = player.surface
    local tile = surface.get_tile(player.position.x, player.position.y)

    if tile and tile.name == "mj-moonwalk-floor" then
        if settings.startup["mj-moonwalk-print-enable"].value == true then
            player.print("HEE HEE")
        end

        if settings.startup["mj-moonwalk-hee-hee-sound-enable"].value == true and storage.player_on_moonwalk_floor[ply_index] == false then
            storage.player_on_moonwalk_floor[ply_index] = true
        end
    else
        storage.player_on_moonwalk_floor[ply_index] = false
    end
end)

script.on_nth_tick(120, function(event)
    for k, on_floor in pairs(storage.player_on_moonwalk_floor) do
        local player = game.players[k]
        if on_floor then
            player.surface.play_sound({
                path = "mj-hee-hee-sound",
                volume_modifier = player.mod_settings["mj-moonwalk-hee-hee-sound-volume"].value
            })
        end
    end
end)
