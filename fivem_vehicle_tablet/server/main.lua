RegisterNetEvent('vehicletablet:checkAccess', function()
    local src = source
    local allowed = false

    if Config.AccessMode == 'everyone' then
        allowed = true
    elseif Config.AccessMode == 'ace' then
        allowed = IsPlayerAceAllowed(src, Config.AcePermission)
    elseif Config.AccessMode == 'admins' then
        local ids = GetPlayerIdentifiers(src)
        for _, ident in ipairs(ids) do
            for _, admin in ipairs(Config.Admins) do
                if ident == admin then
                    allowed = true
                    break
                end
            end
            if allowed then break end
        end
    end

    TriggerClientEvent('vehicletablet:accessResult', src, allowed)
end)

-- Sanity check for tuning values coming from NUI
function ValidateValue(option, value)
    if type(value) ~= 'number' then return false end
    return value >= option.min and value <= option.max
end

RegisterNetEvent('vehicletablet:apply', function(values)
    local src = source
    if type(values) ~= 'table' then return end
    for _, opt in ipairs(Config.Options) do
        local v = values[opt.key]
        if v ~= nil and not ValidateValue(opt, v) then
            return -- drop invalid payload
        end
    end
    TriggerClientEvent('vehicletablet:applyValues', src, values)
end)
