--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/zfruitslicer/topping/sh_topping.lua
	trace: addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:33: in function 'LoadFiles'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:85: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

zfs = zfs or {}
zfs.Topping = zfs.Topping or {}

function zfs.Topping.GetData(id)
    return zfs.config.Toppings[id]
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zfs.Topping.IsValid(id)
    return zfs.Topping.GetData(id) ~= nil
end

function zfs.Topping.CanAdd(id, ply)
    local dat = zfs.Topping.GetData(id)
    local ranks = dat.Ranks_create

    if ranks and table.Count(ranks) > 0 and zclib.Player.RankCheck(ply, ranks) == false then
        zclib.Notify(ply, zclib.table.ToString(ranks), 3)
        zclib.Notify(ply, zfs.language.Shop.SelectTopping_WrongUlx02, 1)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7

        return false
    else
        return true
    end
end

function zfs.Topping.CanConsum(id, ply)
    local dat = zfs.Topping.GetData(id)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 597a892acf193b8f46a8eb9839ed62297494283674525009f3e5e66ed26c352b

    // Does the player have the right Ulx Group to Consume the topping of this Item?
    local Ranks_consume = dat.Ranks_consume
    if table.Count(Ranks_consume) > 0 then
        local permission = zclib.Player.RankCheck(ply,Ranks_consume)
        if permission == false then
            zclib.Notify(ply, zfs.language.Shop.Item_WrongUlx01 .. zclib.table.ToString(Ranks_consume), 3)
            zclib.Notify(ply, zfs.language.Shop.Item_WrongUlx02, 1)
            return false
        end
    end

    // Does the player have the right Job to Consume the topping of this Item?
    local Job_consume = dat.Job_consume
    if table.Count(Job_consume) > 0 then
        local JobPermission = Job_consume[zclib.Player.GetJobName(ply)]
        if (JobPermission == false or JobPermission == nil) then
            zclib.Notify(ply, zfs.language.Shop.Item_WrongJob01 .. zclib.table.ToString(Job_consume), 3)
            zclib.Notify(ply, zfs.language.Shop.Item_WrongJob02, 1)
            return false
        end
    end
    return true
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7
