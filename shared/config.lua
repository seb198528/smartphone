Config = {}

Config.Framework = 'QBCore'

Config.PropModel = 'prop_v_m_phone_01'
Config.AnimDict = 'cellphone@'
Config.Anim = 'cellphone_text_to_caller'

Config.PagerSound = 'sounds/notification.mp3' -- Chemin relatif au NUI

Config.Notify = {
    Wait = 'Wait ',
    Message = ' sec. until send a next message',
    Donthavepager = 'You do not have a smartphone',
    Invalidata = 'Please enter recipient and message correctly!'
}

Config.UITranslations = {
    error_while_loading_message = 'Error loading message',
    from = 'From: ',
    message_error = 'Message failed',
    no_messages = 'No messages',
    message_sent = 'Message sent!',
    message_failed = 'Failed to send!',
    sending_message = 'Sending.',
    sending_message2 = 'Sending..',
    sending_message3 = 'Sending...',
    save_contact = 'Save Contact',
    recipient_id = 'Phone Number',
    contact_name = 'Name',
    your_message = 'Message',
    call_ringing = 'Calling...',
    call_ended = 'Call ended',
    gps_set = 'GPS destination set!'
}

Config.MessageLimit = 20

Config.SpecialPager = {
    enable = true,
    jobnames = {
        'police',
        'ambulance',
        'ems'
    }
}

Config.SpecialNumbers = {
    ['911'] = {
        action = function(message)
            TriggerServerEvent('smartphone:sendEmergency', message)
            SendNUIMessage({ action = 'SmartphonesendMessage' })
        end
    },
    ['555-TAXI'] = {
        action = function()
            TriggerServerEvent('taxi:request')
        end
    }
}