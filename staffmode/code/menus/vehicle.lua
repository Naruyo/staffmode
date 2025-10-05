local colour_index = {
    primary = {1,5},
    secondary = {1,5}
}

local selectedPrimaryColor = {
    r = 0,
    g = 0,
    b = 0,
}

-- ======== FONCTION INPUT NATIF =========
function KeyboardInput(entryTitle, textEntry, inputText, maxLength)
    AddTextEntry(entryTitle, textEntry)
    DisplayOnscreenKeyboard(1, entryTitle, "", inputText, "", "", "", maxLength)
    while UpdateOnscreenKeyboard() == 0 do
        DisableAllControlActions(0)
        Wait(0)
    end
    if GetOnscreenKeyboardResult() then
        return GetOnscreenKeyboardResult()
    end
    return nil
end
-- ======================================

function MenuVehicle()
    if IsControlPressed(0, 19) then
        SetMouseCursorActiveThisFrame()
    end

    if YveltHelper:getAcces(player, 'spawnVeh') then
        RageUI.Button("Spawn un véhicule", nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                local modelName = KeyboardInput("vehicle_name", "Nom du véhicule :", "", 20)
                if modelName and modelName ~= "" then
                    YveltHelper:spawnVehicle(modelName)
                else
                    ESX.ShowNotification("~r~Nom du véhicule invalide.")
                end
            end
        })
    else
        RageUI.Button('Spawn un véhicule', nil, {}, false, {})
    end

    if YveltHelper:getAcces(player, 'delVeh') then
        RageUI.Button("Supprimer le véhicule", nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                local playerPed = PlayerPedId()
                local vehicle = ESX.Game.GetClosestVehicle(GetEntityCoords(playerPed))
                if DoesEntityExist(vehicle) then
                    deleteVeh(vehicle)
                end
            end
        })
    else
        RageUI.Button('Supprimer le véhicule', nil, {}, false, {})
    end

    if YveltHelper:getAcces(player, 'repairVeh') then
        RageUI.Button("Réparer le véhicule", nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                local playerPed = PlayerPedId()
                local vehicle = ESX.Game.GetClosestVehicle(GetEntityCoords(playerPed))
                if DoesEntityExist(vehicle) then
                    repairVeh(vehicle)
                end
            end
        })
    else
        RageUI.Button('Réparer le véhicule', nil, {}, false, {})
    end

    if YveltHelper:getAcces(player, 'cleanVeh') then
        RageUI.Button("Nettoyer le véhicule", nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                local playerPed = PlayerPedId()
                local vehicle = ESX.Game.GetClosestVehicle(GetEntityCoords(playerPed))
                if DoesEntityExist(vehicle) then
                    cleanVeh(vehicle)
                end
            end
        })
    else
        RageUI.Button('Nettoyer le véhicule', nil, {}, false, {})
    end

    if YveltHelper:getAcces(player, 'plateVeh') then
        RageUI.Button("Changer la plaque", nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                local playerPed = PlayerPedId()
                local vehicle = ESX.Game.GetClosestVehicle(GetEntityCoords(playerPed))
                local newPlate = KeyboardInput("plate_change", "Nouvelle plaque :", "", 8)
                if DoesEntityExist(vehicle) and newPlate and newPlate ~= "" then
                    plateVeh(vehicle, newPlate)
                else
                    ESX.ShowNotification("~r~Plaque invalide.")
                end
            end
        })
    else
        RageUI.Button('Changer la plaque', nil, {}, false, {})
    end

    if YveltHelper:getAcces(player, 'fuelVeh') then
        RageUI.Button("Essence maximum", nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                local playerPed = PlayerPedId()
                local vehicle = ESX.Game.GetClosestVehicle(GetEntityCoords(playerPed))
                if DoesEntityExist(vehicle) then
                    gazVeh(vehicle)
                end
            end
        })
    else
        RageUI.Button('Essence maximum', nil, {}, false, {})
    end

    if YveltHelper:getAcces(player, 'retournerVeh') then
        RageUI.Button("Freeze/Unfreeze", nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                local playerPed = PlayerPedId()
                local vehicle = ESX.Game.GetClosestVehicle(GetEntityCoords(playerPed))
                if DoesEntityExist(vehicle) then
                    retournerVeh(vehicle)
                end
            end
        })
    else
        RageUI.Button('Freeze/Unfreeze', nil, {}, false, {})
    end

    if YveltHelper:getAcces(player, 'retournerVeh') then
        RageUI.Button("Retourner le véhicule", nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                local playerPed = PlayerPedId()
                local vehicle = ESX.Game.GetClosestVehicle(GetEntityCoords(playerPed))
                if DoesEntityExist(vehicle) then
                    retournerVeh(vehicle)
                end
            end
        })
    else
        RageUI.Button('Retourner le véhicule', nil, {}, false, {})
    end

    YveltHelper:CustomMenuVehicle()
    for k, v in pairs(YveltMenus.vehicle) do
        if v.type == 'button' then
            RageUI.Button(v.name, v.desc, v.rightLabel or {}, true, {
                onActive = function()
                    if v.onActive then v.onActive() end
                end,
                onSelected = function()
                    if v.onSelected then v.onSelected() end
                end
            })
        elseif v.type == 'separator' then
            RageUI.Separator(v.name)
        else
            RageUI.Button('~r~Erreur de configuration', nil, {}, false, {})
        end
    end
end
