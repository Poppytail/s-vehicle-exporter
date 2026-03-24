fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 's-vehicle-exporter'
author 'Poppytail'
description 'Exports all vehicle models from server into JSON and Catalog.RegisterVehicle Lua lines using /exportvehicles'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}