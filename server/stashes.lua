local function debugPrint(msg)
    if Config.Debug then
        print(('[hotel_keycards] %s'):format(msg))
    end
end

local function registerStashesFromConfig()
    if not Config or not Config.Jobs then
        debugPrint('Config.Jobs fehlt oder Config ist nil.')
        return
    end

    for jobName, jobCfg in pairs(Config.Jobs) do
        if jobCfg.stashes then
            for stashId, stash in pairs(jobCfg.stashes) do
                exports.ox_inventory:RegisterStash(
                    stashId,
                    stash.Label or stashId,
                    stash.Slots or 50,
                    stash.MaxWeight or 100000
                )
            end
            debugPrint(('Stashes registriert für Job: %s'):format(jobName))
        end
    end
end

AddEventHandler('onResourceStart', function(res)
    if res ~= GetCurrentResourceName() then return end
    registerStashesFromConfig()
end)
