-- Ajoute ceci en haut du fichier (avant toutes les fonctions utilisant l'input)
function KeyboardInput(title, textEntry, inputText, maxLength)
    AddTextEntry('FMMC_KEY_TIP1', textEntry or title or '')
    DisplayOnscreenKeyboard(1, "FMMC_KEY_TIP1", title or "", inputText or "", "", "", "", maxLength or 100)
    while UpdateOnscreenKeyboard() == 0 do
        DisableAllControlActions(0)
        Wait(0)
    end
    if UpdateOnscreenKeyboard() == 1 then
        local result = GetOnscreenKeyboardResult()
        Wait(50)
        return result
    end
    return nil
end

-- (ensuite, le reste de ton fichier, avec les remplacements)
function MenuPlayers()
    if YveltHelper:getAcces(player, 'subStaffs') then
        RageUI.Button('Voir la liste des staffs', nil, { RightLabel = YveltConfig.RightLabel }, true, {
            onSelected = function()
                Callback.triggerServerCallback('YveltAdmin:getStaffs', function(cb, cb2)
                    StaffListtt = cb
                    Identifier = cb2
                end)
            end
        }, adminStaffs)
    end
    if playersList ~= nil and playersStaffsList ~= nil then
    end
    RageUI.List("Filtrer", YveltRechercheSys, YveltRechercheSysIndex, nil, {RightLabel = ""}, true, {
        onListChange = function(Index)
            YveltRechercheSysIndex = Index
            YveltRecherche = YveltRechercheSysIndex
        end,
        onSelected = function(Index)
            --{"Pseudo", "ID", "Prénom", "Nom"}
            if YveltRecherche == 1 then
                YveltRechercheEcrit = KeyboardInput('Pseudo', 'Entrez le pseudo', '', 50)
            elseif YveltRecherche == 2 then
                YveltRechercheEcrit = KeyboardInput('Id', "Entrez l'ID", '', 10)
            elseif YveltRecherche == 3 then
                YveltRechercheEcrit = KeyboardInput('Métier', 'Entrez le métier', '', 50)
            elseif YveltRecherche == 4 then
                YveltRechercheEcrit = KeyboardInput('Id unique', "Entrez l'ID unique", '', 50)
            end
            if not YveltRechercheEcrit then
                YveltRechercheEcrit = nil
                YveltHelper:clientNotification('~g~La recherche a été annulé !')
            end
            if YveltRechercheEcrit ~= nil then
                YveltHelper:clientNotification('~g~Recherche configuré sur "'..YveltRechercheEcrit..'"')
            end
        end
    })
    if YveltRechercheEcrit then
        RageUI.Button('~r~Annuler la recherche', nil, {RightBadge = RageUI.BadgeStyle.Alert}, true, {
            onSelected = function()
                YveltRechercheEcrit = nil
            end		
        })
    end
    if YveltRechercheEcrit then
        Separator('Résulatat(s) de votre recherche')
    elseif YveltShowStaff then
        Separator('Staff(s) connecté(s)')
    else
    end
    if PlayersList then
        for k, v in pairs(PlayersList) do
            if YveltShowInZone then
                for _, player in ipairs(GetActivePlayers()) do
                    if GetPlayerServerId(player) == v.source then
                        if YveltRechercheEcrit then
                            if YveltRecherche == 1 then
                                if string.find(v.name, YveltRechercheEcrit) then
                                    if colorsText[v.rankColor] then
                                        RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    else
                                        RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    end
                                end
                            elseif YveltRecherche == 2 then
                                if string.find(v.source, YveltRechercheEcrit) then
                                    if colorsText[v.rankColor] then
                                        RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    else
                                        RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    end
                                end
                            elseif YveltRecherche == 3 then
                                if string.find(v.job1, YveltRechercheEcrit) then
                                    if colorsText[v.rankColor] then
                                        RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    else
                                        RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    end
                                end
                            elseif YveltRecherche == 4 then
                                if string.find(v.uid, YveltRechercheEcrit) then
                                    if colorsText[v.rankColor] then
                                        RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    else
                                        RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    end
                                end
                            end
                        else
                            if colorsText[v.rankColor] then
                                RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            else
                                RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            end
                        end
                    end
                end
            elseif YveltShowStaff then
                if YveltRechercheEcrit then
                    if YveltRecherche == 1 then
                        if string.find(v.name, YveltRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            else
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            end
                        end
                    elseif YveltRecherche == 2 then
                        if string.find(v.source, YveltRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            else
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            end
                        end
                    elseif YveltRecherche == 3 then
                        if string.find(v.job1, YveltRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            else
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            end
                        end
                    elseif YveltRecherche == 4 then
                        if string.find(v.uid, YveltRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            else
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            end
                        end
                    end
                else
                    if colorsText[v.rankColor] then
                        if v.rankName ~= 'user' then
                            RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                onSelected = function()
                                    selectedPlayer = k
                                end
                            }, adminGestPlayer)
                        end
                    else
                        if v.rankName ~= 'user' then
                            RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                onSelected = function()
                                    selectedPlayer = k
                                end
                            }, adminGestPlayer)
                        end
                    end
                end
            else
                if YveltRechercheEcrit then
                    if YveltRecherche == 1 then
                        if string.find(v.name, YveltRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            else
                                RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            end
                        end
                    elseif YveltRecherche == 2 then
                        if string.find(v.source, YveltRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            else
                                RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            end
                        end
                    elseif YveltRecherche == 3 then
                        if string.find(v.job1, YveltRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            else
                                RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            end
                        end
                    elseif YveltRecherche == 4 then
                        if string.find(v.uid, YveltRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            else
                                RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            end
                        end
                    end
                else
                    if colorsText[v.rankColor] then
                        RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                            onSelected = function()
                                selectedPlayer = k
                            end
                        }, adminGestPlayer)
                    else
                        RageUI.Button(v.name..' '..v.rankLabel, 'Métier : '..c..''..v.job1..'~s~\nOrganisation : '..c..''..v.job2..'~s~\nUnique ID : '..c..''..v.uid..'', {RightLabel = v.source..' '..YveltConfig.RightLabel}, true, {
                            onSelected = function()
                                selectedPlayer = k
                            end
                        }, adminGestPlayer)
                    end
                end
            end
        end
    end
end

function menuGestPlayer()
    local s = PlayersList[selectedPlayer]
    if s then
        if colorsText[s.rankColor] then
            --RageUI.Separator(s.name..' ~s~'..colorsText[s.rankColor]..''..s.rankLabel)
            --RageUI.Separator('ID Temporaire : '..c..''..s.source..'~s~ | ID Unique : '..c..''..s.uid..'') 
        else
            --RageUI.Separator(s.name..' ~s~[Joueur]')
           --RageUI.Separator('ID Temporaire : '..c..''..s.source..'~s~ | ID Unique : '..c..''..s.uid..'') 
        end
        if YveltHelper:getAcces(player, 'spectate') then
            RageUI.Checkbox("Spectate", nil, spectate, {}, {
                onSelected = function(Index)
                    spectate = Index
                end,
                onChecked = function()
                    spectate = true
                    boolSpect(s.source, PlayersList[selectedPlayer], s.name)
                end,
                onUnChecked = function()
                    spectate = false
                end
            })
        else
            RageUI.Button('Spectate', nil, {}, false, {})
        end 
        if YveltHelper:getAcces(player, 'teleportation') then
            RageUI.Button('Goto', nil, { RightLabel = YveltConfig.RightLabel }, true, {
                onSelected = function()
                    TriggerServerEvent('YveltAdmin:Teleport', 'goto', s.source)
                end
            })
            RageUI.Button('Goto en noclip', nil, { RightLabel = YveltConfig.RightLabel }, true, {
                onSelected = function()
                    TriggerServerEvent('YveltAdmin:Teleport', 'goto', s.source)
                end
            })
            RageUI.Button('Bring', nil, { RightLabel = YveltConfig.RightLabel }, true, {
                onSelected = function()
                    TriggerServerEvent('YveltAdmin:Teleport', 'bring', s.source)
                end
            })
            RageUI.Button('Bring Back', nil, { RightLabel = YveltConfig.RightLabel }, true, {
                onSelected = function()
                    TriggerServerEvent('YveltAdmin:Teleport', 'bringback', s.source)
                end
            })
        else
            RageUI.Button('Téléportation', nil, {}, false, {})
            RageUI.Button('Téléportation(s) custom', nil, {}, false, {})
        end
        if YveltHelper:getAcces(player, 'sendMsg') then
            RageUI.Button('Message', nil, {RightLabel = YveltConfig.RightLabel}, true, {
                onSelected = function()
                    local YveltMsg = KeyboardInput('Envoyer un message', 'Message à envoyer', '', 200)
                    if YveltMsg and YveltMsg ~= '' then
                        ExecuteCommand('msg '..s.source..' '..YveltMsg)
                    else
                        YveltHelper:clientNotification('~r~Vous avez annulé l\'action')
                    end
                end		
            })
        else
            RageUI.Button('Envoyer un message', nil, {}, false, {})
        end
        RageUI.Button('~r~Liste des Sanctions~s~', nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                sanctionSelectedId = s.source
                sanctionSelectedName = s.name
                Callback.triggerServerCallback('YveltAdmin:getSanctionsOfPlayer', function(list)
                    adminSanctions = list
                end, s.uid)
            end        
        }, adminGestPlayerSanctions)
        RageUI.Button('~r~Ban~s~', nil, { RightLabel = YveltConfig.RightLabel }, true, {
            onSelected = function()
                YveltSanction = KeyboardInput('Temps du ban', 'Ex: 1j, 1h, 30m, 0 pour permanent', '', 10)
                YveltSanction2 = KeyboardInput('Raison du ban', 'Raison du ban', '', 200)
                if YveltSanction and YveltSanction2 then
                    ExecuteCommand('ban '..PlayersList[selectedPlayer].source..' '..YveltSanction..' '..YveltSanction2)
                else
                    YveltHelper:clientNotification('~r~L\'action a été annulé')
                end
            end
        })
        RageUI.Button('~y~Avertissement~s~', nil, { RightLabel = YveltConfig.RightLabel }, true, {
    onSelected = function()
        local raison = KeyboardInput('Raison de l\'avertissement', 'Entrez la raison du warn', '', 200)
        if raison and raison ~= '' then
            ExecuteCommand('warn '..PlayersList[selectedPlayer].source..' '..raison)
            YveltHelper:clientNotification('~y~Avertissement envoyé : ~s~'..raison)
        else
            YveltHelper:clientNotification('~r~Avertissement annulé (raison obligatoire)')
        end
    end
})

        RageUI.Button('~y~Kick~s~', nil, { RightLabel = YveltConfig.RightLabel }, true, {
            onSelected = function()
                YveltSanction = KeyboardInput('Raison du kick', 'Raison du kick', '', 200)
                if YveltSanction then
                    ExecuteCommand('kick '..PlayersList[selectedPlayer].source..' '..YveltSanction)
                else
                    YveltHelper:clientNotification('~r~L\'action a été annulé')
                end
            end
        })
        RageUI.Button('~r~Jail~s~', nil, { RightLabel = YveltConfig.RightLabel }, true, {
            onSelected = function()
                YveltSanction = KeyboardInput('Temps de jail', 'Ex: 1j, 1h, 30m', '', 10)
                YveltSanction2 = KeyboardInput('Raison du jail', 'Raison du jail', '', 200)
                if YveltSanction and YveltSanction2 then
                    ExecuteCommand('jail '..PlayersList[selectedPlayer].source..' '..YveltSanction..' '..YveltSanction2)
                else
                    YveltHelper:clientNotification('~r~L\'action a été annulé')
                end
            end
        })
        RageUI.Button('Revive', nil, { RightLabel = YveltConfig.RightLabel }, true, {
            onSelected = function()
                YveltHelper:revivePlayer(s.source, s.name)
            end
        })
        RageUI.Button('Heal', nil, { RightLabel = YveltConfig.RightLabel }, true, {
            onSelected = function()
                YveltHelper:healPlayer(s.source, s.name)
            end
        })
    
    if adminSanctions == nil then
    else
        if #adminSanctions ~= 0 then
            for k, v in pairs(adminSanctions) do
                RageUI.Button(v.sanctionType..' par le staff "'..v.staff..'"', "Raison : "..v.sanctionDesc.."\nLe "..v.date, {RightLabel = '(ID : '..v.id..')'}, true, {
                    onSelected = function()
                        --A FINIR FDP
                    end		
                })
            end
        else
            RageUI.Separator()
            RageUI.Separator('~g~Aucune sanction pour ce joueur')
            RageUI.Separator()
        end
    end
        if YveltHelper:getAcces(player, 'spawnVeh') then
        else
            RageUI.Button('Donner un véhicule au joueur', nil, {}, false, {})
        end
        RageUI.Button('Inventaire', nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                sanctionSelectedId = s.source
                sanctionSelectedName = s.name
                Callback.triggerServerCallback('YveltAdmin:getInventoryOfPlayer', function(list, list2)
                    adminInventory = list
                    adminInventory2 = list2
                end, s.source)
            end		
        }, adminGestPlayerInventory)
        if YveltHelper:getAcces(player, 'give') then
            RageUI.Button('Give', nil, {RightLabel = YveltConfig.RightLabel}, true, {
                onSelected = function()
                    sanctionSelectedId = s.source
                    sanctionSelectedName = s.name
                    Callback.triggerServerCallback('YveltAdmin:getItems', function(list)
                        itemsList = list
                    end)
                end		
            }, adminGestPlayerItems)
        else
            RageUI.Button('Give', nil, {}, false, {})
        end
        YveltHelper:CustomMenuPlayers(PlayersList[selectedPlayer])
        for k, v in pairs(YveltMenus.players) do
            if v.type == 'button' then
                if v.perm then
                    if YveltHelper:getAcces(player, v.perm) then
                        if subMenu then
                            RageUI.Button(v.name, v.desc, v.rightLabel, true, {
                                onActive = function()
                                    v.onActive()
                                end,
                                onSelected = function()
                                    v.onSelected()
                                end
                            }, subMenu)
                        else
                            RageUI.Button(v.name, v.desc, v.rightLabel, true, {
                                onActive = function()
                                    v.onActive()
                                end,
                                onSelected = function()
                                    v.onSelected()
                                end
                            })
                        end
                    else
                        RageUI.Button(v.name, v.desc, {}, false, {})
                    end
                else
                    if subMenu then
                        RageUI.Button(v.name, v.desc, v.rightLabel, true, {
                            onActive = function()
                                v.onActive()
                            end,
                            onSelected = function()
                                v.onSelected()
                            end
                        }, subMenu)
                    else
                        RageUI.Button(v.name, v.desc, v.rightLabel, true, {
                            onActive = function()
                                v.onActive()
                            end,
                            onSelected = function()
                                v.onSelected()
                            end
                        })
                    end
                end
            elseif v.type == 'separator' then
                RageUI.Separator(v.name)
            else
                RageUI.Button('~r~Erreur de configuration', nil, {}, false, {})
            end
        end
    else
        RageUI.Separator()
        RageUI.Separator('~r~Ce joueur n\'est plus connecté')
        RageUI.Separator()
    end
end

function menuGestPlayerItems()
    if YveltHelper:getAcces(player, 'give') then
        RageUI.Button('Give', nil, {RightLabel = YveltConfig.RightLabel}, true, {
            onSelected = function()
                local YveltMsg = KeyboardInput("Nom de l'item", "Nom de l'item", "", 50)
                local YveltMsg2 = KeyboardInput('Quantité', 'Quantité', '', 5)
                givePlayer(sanctionSelectedId, YveltMsg, YveltMsg2)
            end		
        })
        if itemsList then
            RageUI.List("Filtrer par lettre", LettresItems, LettresItemsIndex, nil, {}, true, {
                onListChange = function(Index)
                    LettresItemsIndex = Index
                end
            })
            if LettresItemsIndex == 1 then
                for k, v in pairs(itemsList) do
                    RageUI.Button(v.label..' ~c~('..v.name..')', nil, {RightLabel = YveltConfig.RightLabel}, true, {
                        onSelected = function()
                            local YveltMsg2 = KeyboardInput('Quantité', 'Quantité', '', 5)
                            givePlayer(sanctionSelectedId, v.name, YveltMsg2)
                        end
                    })
                end
            else
                for k, v in pairs(itemsList) do
                    local premierCaractere = string.sub(v.label, 1, 1)
                    if string.lower(premierCaractere) == LettresItems[LettresItemsIndex] then
                        RageUI.Button(v.label..' ~c~('..v.name..')', nil, {RightLabel = YveltConfig.RightLabel}, true, {
                            onSelected = function()
                                local YveltMsg2 = KeyboardInput('Quantité', 'Quantité', '', 5)
                                givePlayer(sanctionSelectedId, v.name, YveltMsg2)
                            end
                        })
                    end
                end 
            end
        else
            RageUI.Button('Filtrer par lettre', nil, {}, false, {})
            RageUI.Separator('')
            RageUI.Separator('~r~Chargement des items...')
            RageUI.Separator('')
        end
    else
        RageUI.Separator('Anti-triche YveltAdmin :)')
        RageUI.Separator('Anti-triche YveltAdmin :)')
        RageUI.Separator('Anti-triche YveltAdmin :)')
        RageUI.Separator('Anti-triche YveltAdmin :)')
        RageUI.Separator('Anti-triche YveltAdmin :)')
        RageUI.Separator('Anti-triche YveltAdmin :)')
        RageUI.Separator('Anti-triche YveltAdmin :)')
        RageUI.Separator('Anti-triche YveltAdmin :)')
        RageUI.Separator('Anti-triche YveltAdmin :)')
        RageUI.Separator('Anti-triche YveltAdmin :)')
    end
end

function menuGestPlayerInventory()
    local s = PlayersList[selectedPlayer]
    if s then
        if colorsText[s.rankColor] then
            RageUI.Separator(s.name..' ~s~'..colorsText[s.rankColor]..''..s.rankLabel)
            RageUI.Separator('ID Temporaire : '..c..''..s.source..'~s~ | ID Unique : '..c..''..s.uid..'') 
        else
            RageUI.Separator(s.name..' ~s~[Joueur]')
            RageUI.Separator('ID Temporaire : '..c..''..s.source..'~s~ | ID Unique : '..c..''..s.uid..'') 
        end
        Separator('Inventaire du joueur')
        if adminInventory and adminInventory2 then
            for k, v in pairs(adminInventory) do
                if v.count ~= 0 then
                    RageUI.List(v.label..' '..c..'x'..v.count..' ~c~('..v.name..')', YveltGestinventory, (YveltGestinventory.Index or 1), false, {}, true, {
                        onListChange = function(Index)
                            YveltGestinventory.Index = Index
                        end,
                        onSelected = function(Index)
                            if YveltGestinventory.Index == 1 then
                                if YveltHelper:getAcces(player, 'prendre') then
                                    -- prendre
                                    local YveltInventory = KeyboardInput('Quantité que vous voulez prendre', 'Quantité', '', 5)
                                    if tonumber(YveltInventory) then
                                        if tonumber(YveltInventory) > v.count then
                                            YveltHelper:clientNotification('~r~Impossible de prendre plus de '..v.label)
                                        else
                                            TriggerServerEvent('Yvelt:GestInventoryPlayer', 'rob', tonumber(YveltInventory), v, sanctionSelectedId)
                                        end
                                    else
                                        YveltHelper:clientNotification('~r~Vous devez entrer un nombre !')
                                    end
                                else
                                    YveltHelper:clientNotification('~r~Vous avez pas la permission !')
                                end
                            else
                                if YveltHelper:getAcces(player, 'delete') then
                                    -- suppr
                                    local YveltInventory = KeyboardInput('Quantité que vous voulez supprimer', 'Quantité', '', 5)
                                    if tonumber(YveltInventory) then
                                        if tonumber(YveltInventory) > v.count then
                                            YveltHelper:clientNotification('~r~Impossible de prendre plus de '..v.label)
                                        else
                                            TriggerServerEvent('Yvelt:GestInventoryPlayer', 'delete', tonumber(YveltInventory), v, sanctionSelectedId)
                                        end
                                    else
                                        YveltHelper:clientNotification('~r~Vous devez entrer un nombre !')
                                    end
                                else
                                    YveltHelper:clientNotification('~r~Vous avez pas la permission !')
                                end
                            end
                        end
                    })
                end
            end
            for k, v in pairs(adminInventory2) do
                if v.name then
                    RageUI.List(v.label..' '..c..'x'..v.ammo..' ~c~('..v.name..')', YveltGestinventory, (YveltGestinventory.Index or 1), false, {}, true, {
                        onListChange = function(Index)
                            YveltGestinventory.Index = Index
                        end,
                        onSelected = function(Index)
                            if YveltGestinventory.Index == 1 then
                                -- prendre
                                if YveltHelper:getAcces(player, 'prendre') then
                                    TriggerServerEvent('Yvelt:GestInventoryPlayer', 'rob2', v.ammo, v, sanctionSelectedId)
                                else
                                    YveltHelper:clientNotification('~r~Vous avez pas la permission !')
                                end
                            else
                                -- suppr
                                if YveltHelper:getAcces(player, 'delete') then
                                    TriggerServerEvent('Yvelt:GestInventoryPlayer', 'delete2', v.ammo, v, sanctionSelectedId)
                                else
                                    YveltHelper:clientNotification('~r~Vous avez pas la permission !')
                                end
                            end
                        end
                    })
                else
                    RageUI.Button('Arme inconnue ?', 'Cette arme n\'a pas été reconnu', {}, false, {})
                end
            end
        else
            RageUI.Separator()
            RageUI.Separator('~r~Chargement de l\'inventaire')
            RageUI.Separator()
        end
    else
        RageUI.Separator()
        RageUI.Separator('~r~Ce joueur n\'est plus connecté')
        RageUI.Separator()
    end
end

-- FIN du fichier (reste inchangé)
