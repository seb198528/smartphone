fx_version 'cerulean'
game 'gta5'

author 'RP Dev Team'
description 'Smartphone RP - QBCore Style'
version '2.0.0'

shared_script 'config.lua'

client_scripts {
    'client/main.lua'
}

server_script 'server/main.lua'

ui_page 'ui/index.html'

files {
    'ui/index.html',
    'ui/style.css',
    'ui/app.js',
    'ui/sounds/notification.mp3',
    'ui/sounds/call_ring.mp3',
    'ui/sounds/button_click.mp3',
    'ui/images/icons/messages.png',
    'ui/images/icons/contacts.png',
    'ui/images/icons/calls.png',
    'ui/images/icons/gallery.png',
    'ui/images/icons/gps.png',
    'ui/images/icons/settings.png',
    'ui/images/gallery/img1.jpg',
    'ui/images/gallery/selfie.jpg',
    'ui/images/phone_bg_dark.jpg',
    'ui/images/phone_bg_light.jpg'
}

dependencies {
    'qb-core'
}