local function notify(message)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(tostring(message))
    EndTextCommandThefeedPostTicker(false, false)
end

local function normalizeModelName(value)
    if type(value) ~= 'string' then
        return nil
    end

    local normalized = value:lower():gsub('^%s+', ''):gsub('%s+$', '')

    if normalized == '' then
        return nil
    end

    return normalized
end

local function fallbackLabelFromModel(model)
    local text = tostring(model or '')
    text = text:gsub('_', ' ')
    text = text:gsub('(%a)([%w_]*)', function(first, rest)
        return first:upper() .. rest:lower()
    end)

    return text
end

local function resolveVehicleLabel(modelName)
    local hash = joaat(modelName)

    if not IsModelInCdimage(hash) or not IsModelAVehicle(hash) then
        return nil
    end

    local displayName = GetDisplayNameFromVehicleModel(hash)
    local label = nil

    if displayName and displayName ~= '' and displayName ~= 'NULL' and displayName ~= 'CARNOTFOUND' then
        label = GetLabelText(displayName)

        if not label or label == '' or label == 'NULL' then
            label = displayName
        end
    end

    if not label or label == '' or label == 'NULL' or label == 'CARNOTFOUND' then
        label = fallbackLabelFromModel(modelName)
    end

    return label
end

local function resolveVehicleCategory(modelName)
    local hash = joaat(modelName)
    local classId = GetVehicleClassFromName(hash)

    return Config.ClassNames[classId] or ('class_%s'):format(tostring(classId))
end

RegisterNetEvent('s-vehicle-exporter:notify', function(message)
    notify(message)
end)

RegisterNetEvent('s-vehicle-exporter:collectAllVehicleModels', function()
    local rawModels = GetAllVehicleModels()
    local resolved = {}
    local seen = {}

    if type(rawModels) ~= 'table' then
        TriggerServerEvent('s-vehicle-exporter:submitResolvedModels', {})
        return
    end

    for index, modelName in ipairs(rawModels) do
        local normalized = normalizeModelName(modelName)

        if normalized and not seen[normalized] then
            local hash = joaat(normalized)

            if IsModelInCdimage(hash) and IsModelAVehicle(hash) then
                seen[normalized] = true

                resolved[#resolved + 1] = {
                    model = normalized,
                    label = resolveVehicleLabel(normalized),
                    category = resolveVehicleCategory(normalized)
                }
            end
        end

        if index % 100 == 0 then
            Wait(0)
        end
    end

    TriggerServerEvent('s-vehicle-exporter:submitResolvedModels', resolved)
end)