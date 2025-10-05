function MenuMain()
    -- Le bouton change de texte en fonction de l'état de adminStaffmode
    RageUI.Checkbox(
        adminStaffmode and "Désactiver le mode admin" or "Activer le mode admin",  -- Changer le texte ici
        nil,
        adminStaffmode, {}, {
            onSelected = function(Index)
                adminStaffmode = Index
            end,
            onChecked = function()
                -- Lorsque le mode admin est activé
                YveltStaffMode = true
                TriggerServerEvent('YveltAdmin:ChangeStaffMode', 'on')
                YveltHelper:onStaffModeON()
            end,
            onUnChecked = function()
                YveltHelper:onStaffModeOFF()
                if noclipActive then
                    ExecuteCommand('YveltNoclip')
                end
                YveltStaffMode = false
                isNameShown = false
                TriggerServerEvent('YveltAdmin:ChangeStaffMode', 'off')
                adminPseudo = false
                boolPseudo = false
                for i, v in pairs(YVELT.GamerTags) do
                    RemoveMpGamerTag(v.tags)
                end
                YVELT.GamerTags = {}
                SetEntityVisible(PlayerPedId(), true)
                boolHud = false
                boolInvincible = false
                boolSuperjump = false
                boolCoords = false
                boolSupersprint = false
            end
        }
    )

    -- Afficher les autres options du menu quand adminStaffmode est activé
    if adminStaffmode then
        -- Le bouton pour désactiver le mode admin sera déjà visible sous l'intitulé "Désactiver le mode admin"

        -- Les autres options du menu quand adminStaffmode est activé
        if YveltHelper:getAcces(player, 'subReports') then
            RageUI.Button('Liste des reports '..c..'('..ReportsInfos.Waiting..')', nil, {RightLabel = YveltConfig.RightLabel}, true, {
                onSelected = function()
                    Callback.triggerServerCallback('Yvelt:getReportList', function(table)
                        Reports = table
                        ReportsInfos.Waiting = 0
                        ReportsInfos.Taked = 0
                        for k, v in pairs(Reports) do
                            if v.state == 'waiting' then
                                ReportsInfos.Waiting = ReportsInfos.Waiting + 1
                            elseif v.state == 'taked' then
                                ReportsInfos.Taked = ReportsInfos.Taked + 1
                            end
                        end
                    end)
                end
            }, adminReports)
        else
            RageUI.Button('Liste des reports '..c..'('..ReportsInfos.Waiting..')', nil, {}, false, {})
        end

        if YveltHelper:getAcces(player, 'subPlayers') then
    -- Récupérer la liste des joueurs connectés
    local players = GetActivePlayers()
    local playerCount = #players -- Compter le nombre de joueurs

    -- Afficher le bouton avec le nombre de joueurs à droite
    RageUI.Button('Joueurs', nil, {RightLabel = tostring(playerCount)}, true, {
        onSelected = function()
            -- Ajoutez ici la logique pour ouvrir/administer les joueurs
            -- Ex. : YveltAdmin:retrievePlayers()
        end
    }, adminPlayers)
else
    RageUI.Button('Joueurs', nil, {}, false, {})
end

        if YveltHelper:getAcces(player, 'subPlayers') then
            RageUI.Button('Tous les joueurs', nil, {RightLabel = YveltConfig.RightLabel}, true, {
                onSelected = function()
                    -- YveltAdmin:retrievePlayers OLD
                end
            }, adminPlayers)
        else
            RageUI.Button('Tous les joueurs', nil, {}, false, {})
        end

        if YveltHelper:getAcces(player, 'subVehicle') then
            RageUI.Button('Véhicules', nil, { RightLabel = YveltConfig.RightLabel }, true, {}, adminVehicle)
        else
            RageUI.Button('Véhicules', nil, {}, false, {})
        end

        if YveltHelper:getAcces(player, 'subPersonnel') then
            RageUI.Button('Zone illégal', nil, { RightLabel = YveltConfig.RightLabel }, true, {}, adminillegal)
        else
            RageUI.Button('Zone illégal', nil, {}, false, {})
        end

        if YveltHelper:getAcces(player, 'subPersonnel') then
            RageUI.Button('Administrations', nil, { RightLabel = YveltConfig.RightLabel }, true, {}, adminPerso)
        else
            RageUI.Button('Administrations', nil, {}, false, {})
        end

        if player.rank == 'owner' then
            RageUI.Button('Ranks', nil, { RightLabel = YveltConfig.RightLabel }, true, {
                onSelected = function()
                    Callback.triggerServerCallback('YveltAdmin:getRanksList', function(ranks)
                        RanksList = ranks
                    end)
                end
            }, adminRanks)
        else
            RageUI.Button('Ranks', nil, {}, false, {})
        end
    end
end
