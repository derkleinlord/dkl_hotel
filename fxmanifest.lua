fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'hotel_keycards'
description 'Hotel Keycard System - Multi-Job Support (QBX)'
author 'DerKleinLord'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/*.lua'
}

dependencies {
    'qbx_core',
    'ox_lib',
    'ox_inventory',
    'ox_target',
    'ox_doorlock',
    'oxmysql'
}