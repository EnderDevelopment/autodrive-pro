local tabletOpen = false

local function getVehicle()
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped, false)
    if veh == 0 then
        veh = GetVehiclePedIsTryingToEnter(ped)
    end
    if veh == 0 then
        -- last vehicle if not currently in one
        veh = GetPlayersLastVehicle(ped)
    end
    return veh ~= 0 and veh or nil
end

local function allowedClass(veh)
    local cls = GetVehicleClass(veh)
    for _, c in ipairs(Config.AllowedClasses) do
        if c == cls then return true end
    end
    return false
end

local function openTablet()
    local veh = getVehicle()
    if not veh then
        TriggerEvent('chat:addMessage', { args = { '^1[Tablet]', 'Nisi u vozilu.' } })
        return
    end
    if not allowedClass(veh) then
        TriggerEvent('chat:addMessage', { args = { '^1[Tablet]', 'Ova klasa vozila ne moze da se tunira.' } })
        return
    end

    tabletOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'open',
        vehicleName = GetLabelText(GetDisplayNameFromVehicleModel(GetEntityModel(veh))),
        options = Config.Options
    })
end

local function closeTablet()
    tabletOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

RegisterNetEvent('vehicletablet:accessResult', function(allowed)
    if allowed then
        openTablet()
    else
        TriggerEvent('chat:addMessage', { args = { '^1[Tablet]', 'Nemas pristup tabletu.' } })
    end
end)

RegisterCommand('vehicletablet', function()
    if tabletOpen then closeTablet() return end
    if Config.AccessMode == 'everyone' then
        openTablet()
    else
        TriggerServerEvent('vehicletablet:checkAccess')
    end
end, false)

RegisterKeyMapping('vehicletablet', 'Open vehicle tablet', 'keyboard', Config.OpenKey)

RegisterNUICallback('close', function(_, cb)
    closeTablet()
    cb('ok')
end)

RegisterNUICallback('apply', function(data, cb)
    local veh = getVehicle()
    if not veh or not tabletOpen then cb('no') return end

    -- find option config for each key
    local clean = {}
    for _, opt in ipairs(Config.Options) do
        local v = data[opt.key]
        if v ~= nil and type(v) == 'number' and v >= opt.min and v <= opt.max then
            clean[opt.key] = v
        end
    end

    TriggerServerEvent('vehicletablet:apply', clean)
    cb('ok')
end)

RegisterNUICallback('reset', function(_, cb)
    local veh = getVehicle()
    if not veh then cb('no') return end
    -- restore original handling by re-reading model handling
    local model = GetEntityModel(veh)
    SetVehicleHandlingFloat(veh, 'CHandlingData', 'fInitialDriveForce', GetVehicleHandlingFloat(model, 'CHandlingData', 'fInitialDriveForce'))
    SetVehicleHandlingFloat(veh, 'CHandlingData', 'fDriveInertia', GetVehicleHandlingFloat(model, 'CHandlingData', 'fDriveInertia'))
    SetVehicleHandlingFloat(veh, 'CHandlingData', 'fTractionCurveMax', GetVehicleHandlingFloat(model, 'CHandlingData', 'fTractionCurveMax'))
    SetVehicleHandlingFloat(veh, 'CHandlingData', 'fBrakeForce', GetVehicleHandlingFloat(model, 'CHandlingData', 'fBrakeForce'))
    SetVehicleHandlingFloat(veh, 'CHandlingData', 'fSuspensionForce', GetVehicleHandlingFloat(model, 'CHandlingData', 'fSuspensionForce'))
    SetVehicleHandlingInt(veh, 'CHandlingData', 'nInitialDriveGears', GetVehicleHandlingInt(model, 'CHandlingData', 'nInitialDriveGears'))
    cb('ok')
end)

RegisterNetEvent('vehicletablet:applyValues', function(values)
    local veh = getVehicle()
    if not veh then return end

    if values.maxspeed then SetVehicleHandlingFloat(veh, 'CHandlingData', 'fInitialDriveForce', values.maxspeed) end
    if values.accel then SetVehicleHandlingFloat(veh, 'CHandlingData', 'fDriveInertia', values.accel) end
    if values.grip then SetVehicleHandlingFloat(veh, 'CHandlingData', 'fTractionCurveMax', values.grip) end
    if values.brake then SetVehicleHandlingFloat(veh, 'CHandlingData', 'fBrakeForce', values.brake) end
    if values.deform then SetVehicleHandlingFloat(veh, 'CHandlingData', 'fSuspensionForce', values.deform) end
    if values.gearcount then SetVehicleHandlingInt(veh, 'CHandlingData', 'nInitialDriveGears', math.floor(values.gearcount)) end
end)

AddEventHandler('onResourceStop', function(res)
    if res == GetCurrentResourceName() then
        if tabletOpen then
            SetNuiFocus(false, false)
        end
    end
end)
