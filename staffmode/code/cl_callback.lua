-- SERVER SIDE

local registeredCallbacks = {}

Callback = Callback or {}

-- Enregistrement d'un callback serveur
Callback.registerServerCallback = function(name, fn)
    if registeredCallbacks[name] then
        print('Ce callback existe déjà ! ('..name..')')
    else
        registeredCallbacks[name] = fn
    end
end

-- Appel d'un callback depuis le client
RegisterNetEvent('Yvelt:triggerServerCallbackSend')
AddEventHandler('Yvelt:triggerServerCallbackSend', function(name, ...)
    local _src = source
    if not registeredCallbacks[name] then
        print('Callback n\'existe pas ! ('..name..')')
        return
    end

    local fn = registeredCallbacks[name]
    local results = fn(_src, ...)

    if type(results) ~= 'table' then
        results = {results}
    end

    TriggerClientEvent('Yvelt:triggerServerCallbackReceive', _src, name, table.unpack(results))
end)

-- ==========================
-- CALLBACK pour prendre en charge un report
-- ==========================
Callback.registerServerCallback("Yvelt:takeReport", function(src, reportId)
    if not Reports then Reports = {} end
    local report = Reports[reportId]

    if not report then
        return false, "Report introuvable"
    end

    if report.state ~= "waiting" then
        return false, "Ce report est déjà pris en charge"
    end

    report.state = "taked"
    report.takedBy = GetPlayerName(src)

    -- On notifie le joueur qui a créé le report si besoin
    if report.source then
        TriggerClientEvent('Yvelt:Notify', report.source, "Ton report a été pris en charge par "..report.takedBy)
    end

    -- On renvoie la confirmation au client
    return true, report
end)

-- CALLBACK pour récupérer la liste des reports
Callback.registerServerCallback("Yvelt:getReportList", function(src)
    if not Reports then Reports = {} end
    return Reports
end)
