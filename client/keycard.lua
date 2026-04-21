local function debugPrint(msg)
    if Config.Debug then
        print(('[hotel_keycards] %s'):format(msg))
    end
end

local function getDisplayName(jobCfg, jobName)
    return jobCfg.DisplayName or jobName
end

local function openReceptionMenu(jobName)
    local jobCfg = Config.Jobs[jobName]
    if not jobCfg then return end

    local menuTitle = getDisplayName(jobCfg, jobName) .. ' Rezeption'

    local actionInput = lib.inputDialog(menuTitle, {
        {
            type = 'select',
            label = 'Aktion',
            required = true,
            options = {
                { value = 'create', label = 'Keycard erstellen' },
                { value = 'create_staff', label = 'Mitarbeiterkarte erstellen' },
                { value = 'invalidate', label = 'Gäste-Karten deaktivieren' },
                { value = 'invalidate_staff', label = 'Mitarbeiterkarten deaktivieren' }
            }
        }
    })

    if not actionInput then return end

    local action = actionInput[1]

    if not action then return end

    if action == 'create' or action == 'invalidate' then
        local roomInput = lib.inputDialog('Zimmernummer', {
            {
                type = 'number',
                label = 'Zimmernummer',
                description = 'Gib eine gültige Zimmernummer ein, z. B. 101',
                required = true,
                min = 101,
                max = 513
            }
        })

        if not roomInput then return end

        local room = tonumber(roomInput[1])
        if not room then
            lib.notify({
                title = 'Hotel Keycards',
                description = 'Bitte eine Zimmernummer eingeben.',
                type = 'error'
            })
            return
        end

        if action == 'create' then
            TriggerServerEvent('hotel:keycard:create', jobName, room)
        else
            TriggerServerEvent('hotel:keycard:invalidate', jobName, room)
        end
    elseif action == 'create_staff' then
        TriggerServerEvent('hotel:keycard:createStaff', jobName)
    elseif action == 'invalidate_staff' then
        TriggerServerEvent('hotel:keycard:invalidateStaff', jobName)
    end
end

CreateThread(function()
    for jobName, jobCfg in pairs(Config.Jobs) do
        if jobCfg.Reception then
            exports.ox_target:addSphereZone({
                coords = jobCfg.Reception.coords,
                radius = jobCfg.Reception.radius,
                debug = Config.Debug,
                options = {
                    {
                        name = ('hotel_reception_%s'):format(jobName),
                        icon = 'fa-solid fa-key',
                        label = getDisplayName(jobCfg, jobName) .. ' Rezeption',
                        onSelect = function()
                            openReceptionMenu(jobName)
                        end
                    }
                }
            })
            debugPrint(('Rezeption-Zone registriert für Job: %s'):format(jobName))
        end
    end
end)
