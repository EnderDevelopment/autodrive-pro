fx_version 'cerulean'
game 'gta5'

author 'EnderDevelopment'
description 'F5 Tablet: tune vehicle performance and handling in real time'
version '1.0.0'

client_scripts {
    'config.lua',
    'client/main.lua'
}

server_scripts {
    'config.lua',
    'server/main.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/ui.js',
    'html/style.css'
}

lua54 'yes'
