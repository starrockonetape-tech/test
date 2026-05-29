--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/zfruitslicer/smoothie/sh_smoothie.lua
	trace: addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:33: in function 'LoadFiles'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:84: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

zfs = zfs or {}
zfs.Smoothie = zfs.Smoothie or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zfs.Smoothie.GetData(id)
	return zfs.config.Smoothies[id]
end

function zfs.Smoothie.IsValid(id)
	return zfs.Smoothie.GetData(id) ~= nil
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7

function zfs.Smoothie.GetColor(id)
	local dat = zfs.Smoothie.GetData(id)
	return dat.fruitColor or color_white
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f

// Returns how much health the player would get from this smoothie
function zfs.Smoothie.GetHealth(id)
	local dat = zfs.Smoothie.GetData(id)
	local _health = 0
	for k, v in pairs(dat.recipe) do
		if (v > 0) then
			_health = _health + zfs.Fruit.GetHealth(k)
		end
	end
	return _health
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 597a892acf193b8f46a8eb9839ed62297494283674525009f3e5e66ed26c352b

// This Calculates our Fruit varation Boni
function zfs.Smoothie.GetFruitVarationBoni(id)
	local SmoothieData = zfs.Smoothie.GetData(id)
	local FruitVariationCount = 0
	for k, v in pairs(SmoothieData.recipe) do
		if (v > 0) then
			FruitVariationCount = FruitVariationCount + 1
		end
	end
	return FruitVariationCount / table.Count(zfs.config.Fruits)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 597a892acf193b8f46a8eb9839ed62297494283674525009f3e5e66ed26c352b
