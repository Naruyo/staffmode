function Menuillegal()

RageUI.List('Téléportations rapide', YveltConfig.Fastillegal, IndexFasttravel, nil, {}, true, {
            onListChange = function(Index, Item)
                IndexFasttravel = Index;
            end,
            onSelected = function(Index, Item)
                SetEntityCoords(PlayerPedId(), Item.Position)
            end
        }) 
    end