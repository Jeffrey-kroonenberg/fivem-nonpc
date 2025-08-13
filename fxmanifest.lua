fx_version 'cerulean'
game 'gta5'

author 'Dragen Development'
description 'Dynamic NPC System - Adjusts NPC density based on player count'
version '1.0.0'

client_scripts {
    'client/main.lua',
    'client/npc_manager.lua',
    'client/vehicle_manager.lua'
}

server_scripts {
    'server/main.lua',
    'server/player_counter.lua'
}

shared_scripts {
    'config.lua'
}

dependencies {
    'es_extended'
}
