local QBCore = exports['qb-core']:GetCoreObject()
local isPhoneOpen = false

-- Ouvrir/fermer le téléphone
CreateThread(function()
    while true do
        Wait(0)
        if IsControlJustPressed(0, Config.PhoneKey) then
            TogglePhone()
        end
    end
end)

function TogglePhone()
    isPhoneOpen = not isPhoneOpen
    SetNuiFocus(isPhoneOpen, isPhoneOpen)
    SendNUIMessage({
        action = isPhoneOpen and "OPEN_PHONE" or "CLOSE_PHONE",
        darkMode = Config.EnableDarkMode
    })

    if isPhoneOpen then
        FreezeEntityPosition(PlayerPedId(), true)
        PlaySound("button_click")
    else
        FreezeEntityPosition(PlayerPedId(), false)
    end
end

-- Notifications (ex: message, appel)
RegisterNetEvent('qb-smartphone:client:Notification', function(data)
    SendNUIMessage({
        action = "SHOW_NOTIFICATION",
        title = data.title or "Notification",
        text = data.text or "",
        duration = data.duration or Config.NotificationDuration
    })
    PlaySound("notification")
end)

-- Appel entrant
RegisterNetEvent('qb-smartphone:client:IncomingCall', function(caller)
    SendNUIMessage({
        action = "INCOMING_CALL",
        from = caller
    })
    PlaySound("call_ring", true) -- loop
end)

RegisterNetEvent('qb-smartphone:client:EndCall', function()
    SendNUIMessage({ action = "END_CALL" })
    StopSound("call_ring")
end)

-- Gestion sons
local soundHandles = {}
function PlaySound(name, loop)
    local soundFile = "sounds/" .. name .. ".mp3"
    if loop then
        soundHandles[name] = GetSoundId()
        PlaySoundFromUrl(soundHandles[name], "http://cfx.local/ui/" .. soundFile, true)
    else
        PlaySoundFrontend(-1, "HUD_MINI_GAME_SOUNDSET", "CONFIRM_BEEP", true)
        -- Alternative : utiliser PlaySoundFromUrl sans boucle
    end
end

function StopSound(name)
    if soundHandles[name] then
        StopSound(soundHandles[name])
        ReleaseSoundId(soundHandles[name])
        soundHandles[name] = nil
    end
end

-- Callbacks NUI
RegisterNUICallback('closePhone', function(_, cb)
    TogglePhone()
    cb('ok')
end)

RegisterNUICallback('openApp', function(data, cb)
    TriggerServerEvent('qb-smartphone:server:OpenApp', data.app)
    cb('ok')
end)

RegisterNUICallback('answerCall', function(_, cb)
    TriggerServerEvent('qb-smartphone:server:AnswerCall')
    cb('ok')
end)

RegisterNUICallback('declineCall', function(_, cb)
    TriggerServerEvent('qb-smartphone:server:DeclineCall')
    cb('ok')
end)