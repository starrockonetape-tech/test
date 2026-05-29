--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/zfruitslicer/fruit/sh_fruit.lua
	trace: addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:33: in function 'LoadFiles'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:86: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

zfs = zfs or {}
zfs.Fruit = zfs.Fruit or {}

function zfs.Fruit.GetData(id)
    return zfs.config.Fruits[id]
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3

function zfs.Fruit.GetIcon(id)
    local dat = zfs.Fruit.GetData(id)
    return dat.Icon
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7

function zfs.Fruit.GetHealth(id)
    local dat = zfs.Fruit.GetData(id)
    return dat.Health or 0
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 597a892acf193b8f46a8eb9839ed62297494283674525009f3e5e66ed26c352b
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zfs.Fruit.GetSlicedBG(id)
    local dat = zfs.Fruit.GetData(id)
    return dat.SlicedBG or 0
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3
