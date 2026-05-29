--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/sv_zgw_hooks.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:21: in function 'PreLoadFile'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:68: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

if CLIENT then return end

// Called before the player receives his money
hook.Add("zgw_PreSell","zgw_PreSell_test",function(ply,Money)
    /*
    if ply:IsSuperAdmin() then
        Money = Money * 2
    end
    */
    return Money
end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3

// Called after the player receives his money
hook.Add("zgw_PostSell","zgw_PostSell_test",function(ply,Money)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3

end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

// Called when a player finds random loot. Here you can spawn / call what ever you want
hook.Add("zgw_OnRandomLoot","zgw_OnRandomLoot_test",function(ply,pos)
	/*
	print("--------")
	print("Player: " .. tostring(ply))
	print("Dig Position: " .. tostring(pos))
	print("--------")
	*/
end)

// Gets called each time the player successfully shovels gold dirt from a goldvein in to a bucket
hook.Add("zgw_OnGoldShoveled","zgw_OnGoldShoveled_test",function(ply,dirt_amount,gold_perc,pos)
    /*
    print("--------")
    print("Player: " .. tostring(ply))
    print("Dig Position: " .. tostring(pos))
    print("Dirt Amount: " .. tostring(dirt_amount) .. "g")
    print("Gold Percentage: " .. tostring(gold_perc) .. "%")
    print("--------")
    */
end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e
