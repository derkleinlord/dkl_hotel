local KEY_INTERACT = 38
local DRAW_DISTANCE = 10.0
local INTERACT_DISTANCE = 1.5

local uiShown = false

local function showUI(text)
    if uiShown then return end
    uiShown = true
    lib.showTextUI(text, { position = 'left-center' })
end

local function hideUI()
    if not uiShown then return end
    uiShown = false
    lib.hideTextUI()
end

AddEventHandler('onClientResourceStart', function(res)
    if res ~= GetCurrentResourceName() then return end
    hideUI()
end)

AddEventHandler('onClientResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    hideUI()
end)

CreateThread(function()
    while true do
        local sleep = 750
        local ped = PlayerPedId()
        local pcoords = GetEntityCoords(ped)
        local nearAny = false

        for _, jobCfg in pairs(Config.Jobs) do
            if jobCfg.stashes then
                for id, stash in pairs(jobCfg.stashes) do
                    if stash.locations then
                        for _, loc in pairs(stash.locations) do
                            local c = loc.Coords
                            local d = #(pcoords - vector3(c.x, c.y, c.z))

                            if d < DRAW_DISTANCE and sleep > 100 then
                                sleep = 100
                            end

                            if d < INTERACT_DISTANCE then
                                sleep = 0
                                nearAny = true
                                showUI('[E] ' .. (stash.Label or id))

                                if IsControlJustReleased(0, KEY_INTERACT) then
                                    exports.ox_inventory:openInventory('stash', id)
                                end

                                break
                            end
                        end
                    end

                    if nearAny then break end
                end
            end

            if nearAny then break end
        end

        if not nearAny then
            hideUI()
        end

        Wait(sleep)
    end
end)
