--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/sh_zfs_config_fruits.lua
	trace: addons/zeros_fruitslicer/lua/zfruitslicer/util/cl_settings.lua:8: in main chunk
	[C]: in function 'include'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:47: in function 'LoadFiles'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:78: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

zfs = zfs or {}
zfs.config = zfs.config or {}
zfs.config.Fruits = {}
local function AddFruit(data) return table.insert(zfs.config.Fruits,data) end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7

ZFS_FRUIT_APPLE = AddFruit({
	Name = "Apple",
	Model = "models/zerochain/fruitslicerjob/fs_apple.mdl",
	Icon = Material("materials/zfruitslicer/ui/ingrediens/zfs_apple.png", "smooth"),

	// How much Health/Energy does the fruits give the player
	Health = 3,

	CutEffect = "zfs_banana",
	CutSound = "zfs_sfx_apple",
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f

	// How many Knife hits does it take to Finish this fruit
	PrepareAmount = 8,

	// This Sets the bodygroup of the fruit entity to a sliced form for the mixer
	SlicedBG = 8,

	// Rotates the fruit on the up axis
	AngleOffset = -90,

	// Once the fruit reaches this bodygroup we change the color of it to white
	ChangeColorAtBodygroup = -1
})

ZFS_FRUIT_BANANA = AddFruit({
	Name = "Banana",
	Model = "models/zerochain/fruitslicerjob/fs_banana.mdl",
	Icon = Material("materials/zfruitslicer/ui/ingrediens/zfs_banana.png", "smooth"),
	Health = 5,
	CutEffect = "zfs_banana",
	CutSound = "zfs_sfx_banana",
	PrepareAmount = 5,
	SlicedBG = 3,
	AngleOffset = 0,
	ChangeColorAtBodygroup = 1,
	OnSpawn = function(ent)
		ent:SetColor(HSVToColor(math.random(45, 65), 1, 1))
	end,
})

ZFS_FRUIT_COCONUT = AddFruit({
	Name = "Coconut",
	Model = "models/zerochain/fruitslicerjob/fs_coconut.mdl",
	Icon = Material("materials/zfruitslicer/ui/ingrediens/zfs_coconut.png", "smooth"),
	Health = 10,
	CutEffect = "zfs_coconut",
	CutSound = "zfs_sfx_coconut",
	CutFinishSound = "zfs_sfx_coconut_finish",
	PrepareAmount = 6,
	SlicedBG = 2,
	AngleOffset = 90,
	ChangeColorAtBodygroup = 5,
	OnSpawn = function(ent)
		ent:SetColor(HSVToColor(math.random(70, 100), 1, 1))
	end,
})

ZFS_FRUIT_KIWI = AddFruit({
	Name = "Kiwi",
	Model = "models/zerochain/fruitslicerjob/fs_kiwi.mdl",
	Icon = Material("materials/zfruitslicer/ui/ingrediens/zfs_kiwi.png", "smooth"),
	Health = 3,
	CutEffect = "zfs_kiwi",
	CutSound = "zfs_sfx_banana",
	PrepareAmount = 8,
	SlicedBG = 5,
	AngleOffset = -90,
	ChangeColorAtBodygroup = -1,
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f

ZFS_FRUIT_LEMON = AddFruit({
	Name = "Lemon",
	Model = "models/zerochain/fruitslicerjob/fs_lemon.mdl",
	Icon = Material("materials/zfruitslicer/ui/ingrediens/zfs_lemon.png", "smooth"),
	Health = 1,
	CutEffect = "zfs_banana",
	CutSound = "zfs_sfx_banana",
	PrepareAmount = 8,
	SlicedBG = 4,
	AngleOffset = -90,
	ChangeColorAtBodygroup = -1,
})

ZFS_FRUIT_MELON = AddFruit({
	Name = "Melon",
	Model = "models/zerochain/fruitslicerjob/fs_melon.mdl",
	Icon = Material("materials/zfruitslicer/ui/ingrediens/zfs_watermelon.png", "smooth"),
	Health = 15,
	CutEffect = "zfs_melon",
	CutSound = "zfs_sfx_melon",
	CutFinishSound = "zfs_sfx_melon_finish",
	PrepareAmount = 5,
	SlicedBG = 0,
	AngleOffset = 0,
	ChangeColorAtBodygroup = -1,
})

ZFS_FRUIT_POMEGRANATE = AddFruit({
	Name = "Pomegranate",
	Model = "models/zerochain/fruitslicerjob/fs_pomegranate.mdl",
	Icon = Material("materials/zfruitslicer/ui/ingrediens/zfs_pomegranate.png", "smooth"),
	Health = 7,
	CutEffect = "zfs_melon",
	CutSound = "zfs_sfx_pomegranate",
	CutFinishSound = "zfs_sfx_pomegranate_finish",
	PrepareAmount = 6,
	SlicedBG = 1,
	AngleOffset = 0,
	ChangeColorAtBodygroup = -1,
})

ZFS_FRUIT_ORANGE = AddFruit({
	Name = "Orange",
	Model = "models/zerochain/fruitslicerjob/fs_orange.mdl",
	Icon = Material("materials/zfruitslicer/ui/ingrediens/zfs_orange.png", "smooth"),
	Health = 1,
	CutEffect = "zfs_orange",
	CutSound = "zfs_sfx_banana",
	PrepareAmount = 8,
	SlicedBG = 6,
	AngleOffset = -90,
	ChangeColorAtBodygroup = -1,
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

ZFS_FRUIT_STRAWBERRYS = AddFruit({
	Name = "Strawberrys",
	Model = "models/zerochain/fruitslicerjob/fs_strawberry.mdl",
	Icon = Material("materials/zfruitslicer/ui/ingrediens/zfs_strawberry.png", "smooth"),
	Health = 2,
	CutEffect = "zfs_strawberry",
	CutSound = "zfs_sfx_banana",
	PrepareAmount = 8,
	SlicedBG = 7,
	AngleOffset = -90,
	ChangeColorAtBodygroup = -1,
})
