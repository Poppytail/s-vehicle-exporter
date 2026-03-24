Config = {}

Config.Command = 'exportvehicles'

Config.OutputJsonPath = 'vehicle_catalog.json'
Config.OutputLuaPath = 'vehicle_catalog.lua'

Config.RequireAce = false
Config.AcePermission = 'command.exportvehicles'

Config.Debug = false

Config.IgnoreResources = {
    ['_cfx_internal'] = true,
    ['chat'] = true,
    ['hardcap'] = true,
    ['mapmanager'] = true,
    ['monitor'] = true,
    ['rconlog'] = true,
    ['sessionmanager'] = true,
    ['spawnmanager'] = true,
    ['s-vehicle-exporter'] = true
}

Config.ClassNames = {
    [0] = 'compact',
    [1] = 'sedan',
    [2] = 'suv',
    [3] = 'coupe',
    [4] = 'muscle',
    [5] = 'sports classic',
    [6] = 'sports',
    [7] = 'super',
    [8] = 'motorcycle',
    [9] = 'off-road',
    [10] = 'industrial',
    [11] = 'utility',
    [12] = 'van',
    [13] = 'cycle',
    [14] = 'boat',
    [15] = 'helicopter',
    [16] = 'plane',
    [17] = 'service',
    [18] = 'emergency',
    [19] = 'military',
    [20] = 'commercial',
    [21] = 'train',
    [22] = 'open wheel'
}