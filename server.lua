local jsonFile = 'saved_coords.json'

if not LoadResourceFile(GetCurrentResourceName(), jsonFile) then
    SaveResourceFile(GetCurrentResourceName(), jsonFile, '[]', -1)
end

local function loadCoords()
    local data = LoadResourceFile(GetCurrentResourceName(), jsonFile)
    return json.decode(data) or {}
end

local function saveCoords(coords)
    SaveResourceFile(GetCurrentResourceName(), jsonFile, json.encode(coords, { indent = true }), -1)
end

RegisterCommand('savepos', function(source)
    if source == 0 then
        print('This command can only be used in-game')
        return
    end

    local ped = GetPlayerPed(source)
    local coords = GetEntityCoords(ped)

    local saved = loadCoords()
    table.insert(saved, ("vector3(%.2f, %.2f, %.2f)"):format(coords.x, coords.y, coords.z))

    saveCoords(saved)

    lib.notify(source, {
        title = 'Coords Saver',
        description = ('Saved position #%d: %.2f, %.2f, %.2f'):format(#saved, coords.x, coords.y, coords.z),
        type = 'success'
    })
end)
