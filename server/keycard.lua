local RoomVersions = {}   -- RoomVersions[jobName][room] = version
local StaffVersions = {}  -- StaffVersions[jobName] = version
local ValidRooms = {}     -- ValidRooms[jobName][room] = true
local dataLoaded = false

local function debugPrint(msg)
    if Config.Debug then
        print(('[hotel_keycards] %s'):format(msg))
    end
end

-- Build lookup tables for all jobs
for jobName, jobCfg in pairs(Config.Jobs) do
    ValidRooms[jobName] = {}
    RoomVersions[jobName] = {}
    StaffVersions[jobName] = 1

    for i = 1, #jobCfg.Rooms do
        ValidRooms[jobName][jobCfg.Rooms[i]] = true
    end
end

local function notify(src, description, ntype)
    TriggerClientEvent('ox_lib:notify', src, {
        title = 'Hotel Keycards',
        description = description,
        type = ntype or 'inform'
    })
end

local function isValidRoom(jobName, room)
    return room and ValidRooms[jobName] and ValidRooms[jobName][room] == true
end

local function getJobConfig(jobName)
    return Config.Jobs[jobName]
end

local function hasJob(src, jobName)
    local Player = exports.qbx_core:GetPlayer(src)
    if not Player or not Player.PlayerData or not Player.PlayerData.job then
        return false
    end

    return Player.PlayerData.job.name == jobName
end

local function getRoomVersion(jobName, room)
    return (RoomVersions[jobName] and RoomVersions[jobName][room]) or 1
end

local function setRoomVersion(jobName, room, version)
    if not RoomVersions[jobName] then RoomVersions[jobName] = {} end
    RoomVersions[jobName][room] = version
end

local function getStaffVersion(jobName)
    return StaffVersions[jobName] or 1
end

local function setStaffVersion(jobName, version)
    StaffVersions[jobName] = version
end

local function getRoomMetadataType(jobName, room, version)
    return ('room_%s_%s_v%s'):format(jobName, room, version)
end

local function getStaffMetadataType(jobName, version)
    local jobCfg = getJobConfig(jobName)
    return ('%s_v%s'):format(jobCfg.StaffMetadataType, version)
end

local function buildMetadata(jobName, room, version)
    return {
        type = getRoomMetadataType(jobName, room, version),
        room = room,
        version = version,
        label = ('Zimmer %s'):format(room),
        description = ('Gewährt Zugang zu Zimmer %s.'):format(room)
    }
end

local function buildStaffMetadata(jobName)
    local jobCfg = getJobConfig(jobName)
    local version = getStaffVersion(jobName)
    return {
        type = getStaffMetadataType(jobName, version),
        version = version,
        label = jobCfg.StaffCardLabel or 'Mitarbeiterkarte',
        description = jobCfg.StaffCardDescription or 'Gewährt Zugang zu allen Zimmern.'
    }
end

local function buildDoorItems(jobName, room)
    local jobCfg = getJobConfig(jobName)
    local roomVersion = getRoomVersion(jobName, room)
    local staffVersion = getStaffVersion(jobName)
    return {
        { name = jobCfg.ItemName, metadata = getRoomMetadataType(jobName, room, roomVersion), remove = false },
        { name = jobCfg.ItemName, metadata = getStaffMetadataType(jobName, staffVersion), remove = false }
    }
end

local function getDoorName(jobName, room)
    local jobCfg = getJobConfig(jobName)
    return ('%s%s'):format(jobCfg.DoorNamePrefix, room)
end

local function syncDoorItems(jobName, room)
    local doorName = getDoorName(jobName, room)

    local ok, door = pcall(exports.ox_doorlock.getDoorFromName, exports.ox_doorlock, doorName)

    if not ok or not door then
        debugPrint(('syncDoorItems: Tür nicht gefunden: %s'):format(doorName))
        return false
    end

    local items = buildDoorItems(jobName, room)

    local editOk, editErr = pcall(exports.ox_doorlock.editDoor, exports.ox_doorlock, door.id, {
        items = items,
    })

    if not editOk then
        debugPrint(('syncDoorItems: Fehler beim Aktualisieren von %s: %s'):format(doorName, tostring(editErr)))
        return false
    end

    debugPrint(('syncDoorItems: Tür %s (id=%s) aktualisiert'):format(doorName, door.id))
    return true
end

local function syncAllDoors(jobName)
    debugPrint(('Synchronisiere alle Tür-Konfigurationen für Job: %s...'):format(jobName))
    local synced = 0

    for room in pairs(ValidRooms[jobName]) do
        if syncDoorItems(jobName, room) then
            synced = synced + 1
        end
    end

    debugPrint(('Synchronisierung abgeschlossen für %s: %d Türen aktualisiert'):format(jobName, synced))
end

local function syncAllJobDoors()
    for jobName in pairs(Config.Jobs) do
        syncAllDoors(jobName)
    end
end

local function initDatabase()
    MySQL.query.await([[
        CREATE TABLE IF NOT EXISTS hotel_room_versions (
            job VARCHAR(50) NOT NULL,
            room INT NOT NULL,
            version INT NOT NULL DEFAULT 1,
            PRIMARY KEY (job, room)
        )
    ]])

    MySQL.query.await([[
        CREATE TABLE IF NOT EXISTS hotel_staff_versions (
            job VARCHAR(50) NOT NULL PRIMARY KEY,
            version INT NOT NULL DEFAULT 1
        )
    ]])

    for jobName, jobCfg in pairs(Config.Jobs) do
        for room in pairs(ValidRooms[jobName]) do
            MySQL.insert.await([[
                INSERT INTO hotel_room_versions (job, room, version)
                VALUES (?, ?, 1)
                ON DUPLICATE KEY UPDATE room = room
            ]], { jobName, room })
        end

        MySQL.insert.await([[
            INSERT INTO hotel_staff_versions (job, version)
            VALUES (?, 1)
            ON DUPLICATE KEY UPDATE job = job
        ]], { jobName })
    end

    debugPrint('Datenbank initialisiert.')
end

local function loadRoomVersions()
    local rows = MySQL.query.await('SELECT job, room, version FROM hotel_room_versions')

    if rows then
        for i = 1, #rows do
            local r = rows[i]
            if not RoomVersions[r.job] then RoomVersions[r.job] = {} end
            RoomVersions[r.job][r.room] = r.version
        end
    end

    local staffRows = MySQL.query.await('SELECT job, version FROM hotel_staff_versions')

    if staffRows then
        for i = 1, #staffRows do
            StaffVersions[staffRows[i].job] = staffRows[i].version
        end
    end

    dataLoaded = true
    debugPrint('Zimmer- und Mitarbeiter-Versionen geladen.')
end

local function saveRoomVersion(jobName, room)
    local version = getRoomVersion(jobName, room)

    MySQL.update.await([[
        UPDATE hotel_room_versions
        SET version = ?
        WHERE job = ? AND room = ?
    ]], { version, jobName, room })
end

local function saveStaffVersion(jobName)
    local version = getStaffVersion(jobName)

    MySQL.update.await([[
        UPDATE hotel_staff_versions
        SET version = ?
        WHERE job = ?
    ]], { version, jobName })
end

local function canCarryKeycard(src, jobName, metadata)
    local jobCfg = getJobConfig(jobName)
    return exports.ox_inventory:CanCarryItem(src, jobCfg.ItemName, 1, metadata)
end

local function addKeycard(src, jobName, room)
    local version = getRoomVersion(jobName, room)
    local metadata = buildMetadata(jobName, room, version)
    local jobCfg = getJobConfig(jobName)

    if not canCarryKeycard(src, jobName, metadata) then
        return false, 'Inventar voll.'
    end

    local success = exports.ox_inventory:AddItem(src, jobCfg.ItemName, 1, metadata)

    if not success then
        return false, 'Keycard konnte nicht erstellt werden.'
    end

    return true
end

local function addStaffKeycard(src, jobName)
    local metadata = buildStaffMetadata(jobName)
    local jobCfg = getJobConfig(jobName)

    if not canCarryKeycard(src, jobName, metadata) then
        return false, 'Inventar voll.'
    end

    local success = exports.ox_inventory:AddItem(src, jobCfg.ItemName, 1, metadata)

    if not success then
        return false, 'Mitarbeiterkarte konnte nicht erstellt werden.'
    end

    return true
end

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then return end

    debugPrint('Starte Initialisierung...')

    initDatabase()
    loadRoomVersions()

    if GetResourceState('ox_doorlock') == 'started' then
        debugPrint('ox_doorlock bereits geladen, starte Tür-Synchronisierung...')
        syncAllJobDoors()
    end

    debugPrint('System bereit.')
end)

AddEventHandler('ox_doorlock:loaded', function()
    local maxWait = 50
    local waited = 0

    while not dataLoaded and waited < maxWait do
        Wait(100)
        waited = waited + 1
    end

    if not dataLoaded then
        debugPrint('Warnung: Versionen konnten nicht rechtzeitig geladen werden.')
        return
    end

    debugPrint('ox_doorlock geladen, starte Tür-Synchronisierung...')
    syncAllJobDoors()
end)

RegisterNetEvent('hotel:keycard:create', function(jobName, room)
    local src = source
    room = tonumber(room)

    local jobCfg = getJobConfig(jobName)
    if not jobCfg then
        notify(src, 'Ungültiger Job.', 'error')
        return
    end

    if not hasJob(src, jobName) then
        notify(src, 'Du bist nicht berechtigt, Keycards zu erstellen.', 'error')
        return
    end

    if not isValidRoom(jobName, room) then
        notify(src, 'Ungültige Zimmernummer.', 'error')
        return
    end

    local success, err = addKeycard(src, jobName, room)

    if not success then
        notify(src, err or 'Keycard konnte nicht erstellt werden.', 'error')
        return
    end

    notify(src, ('Keycard für Zimmer %s wurde erstellt.'):format(room), 'success')
end)

RegisterNetEvent('hotel:keycard:invalidate', function(jobName, room)
    local src = source
    room = tonumber(room)

    local jobCfg = getJobConfig(jobName)
    if not jobCfg then
        notify(src, 'Ungültiger Job.', 'error')
        return
    end

    if not hasJob(src, jobName) then
        notify(src, 'Du bist nicht berechtigt, Keycards zu deaktivieren.', 'error')
        return
    end

    if not isValidRoom(jobName, room) then
        notify(src, 'Ungültige Zimmernummer.', 'error')
        return
    end

    local newVersion = getRoomVersion(jobName, room) + 1
    setRoomVersion(jobName, room, newVersion)
    saveRoomVersion(jobName, room)
    syncDoorItems(jobName, room)

    notify(src, ('Alle alten Keycards für Zimmer %s wurden deaktiviert. Neue Version: %s'):format(room, newVersion), 'success')
end)

RegisterNetEvent('hotel:keycard:createStaff', function(jobName)
    local src = source

    local jobCfg = getJobConfig(jobName)
    if not jobCfg then
        notify(src, 'Ungültiger Job.', 'error')
        return
    end

    if not hasJob(src, jobName) then
        notify(src, 'Du bist nicht berechtigt, Mitarbeiterkarten zu erstellen.', 'error')
        return
    end

    local success, err = addStaffKeycard(src, jobName)

    if not success then
        notify(src, err or 'Mitarbeiterkarte konnte nicht erstellt werden.', 'error')
        return
    end

    notify(src, 'Mitarbeiterkarte wurde erstellt.', 'success')
end)

RegisterNetEvent('hotel:keycard:invalidateStaff', function(jobName)
    local src = source

    local jobCfg = getJobConfig(jobName)
    if not jobCfg then
        notify(src, 'Ungültiger Job.', 'error')
        return
    end

    if not hasJob(src, jobName) then
        notify(src, 'Du bist nicht berechtigt, Mitarbeiterkarten zu deaktivieren.', 'error')
        return
    end

    local newVersion = getStaffVersion(jobName) + 1
    setStaffVersion(jobName, newVersion)
    saveStaffVersion(jobName)

    -- Update all doors for this job since staff metadata changed
    syncAllDoors(jobName)

    notify(src, ('Alle alten Mitarbeiterkarten wurden deaktiviert. Neue Version: %s'):format(newVersion), 'success')
end)
