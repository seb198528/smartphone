local QBCore = exports['qb-core']:GetCoreObject()

-- Exemple : envoie une notification à un joueur
RegisterCommand("notif", function(source, args)
    local src = source
    local msg = table.concat(args, " ")
    TriggerClientEvent('qb-smartphone:client:Notification', src, {
        title = "Test",
        text = msg,
        duration = 5000
    })
end, true)

-- Appel simulé
RegisterCommand("call", function(source)
    local src = source
    local players = QBCore.Functions.GetPlayers()
    for _, id in pairs(players) do
        if id ~= src then
            local Player = QBCore.Functions.GetPlayer(id)
            TriggerClientEvent('qb-smartphone:client:IncomingCall', id, Player.PlayerData.charinfo.firstname)
            break
        end
    end
end, true)

-- Logs d'app
RegisterNetEvent('qb-smartphone:server:OpenApp', function(appName)
    local src = source
    print(("[SMARTPHONE] Joueur %s a ouvert l'app: %s"):format(GetPlayerName(src), appName))
end)

RegisterNetEvent('qb-smartphone:server:AnswerCall', function()
    local src = source
    print(("[SMARTPHONE] Appel accepté par %s"):format(GetPlayerName(src)))
end)

RegisterNetEvent('qb-smartphone:server:DeclineCall', function()
    local src = source
    print(("[SMARTPHONE] Appel refusé par %s"):format(GetPlayerName(src)))
end)