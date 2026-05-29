--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/sh_zfs_config_smoothies.lua
	trace: addons/zeros_fruitslicer/lua/zfruitslicer/util/cl_settings.lua:9: in main chunk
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
zfs.config.Smoothies = {}

local function AddSmoothie(data) table.insert(zfs.config.Smoothies,data) end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7

/*

	This creates all the smoothies that can be made in the shop

*/

AddSmoothie({
	// The Name of our FruitCup
	Name = "Monster Melon",

	// The Base Price of the FruitCup, This value can change depending on the fruit varation if zfs.config.FruitPriceMultiplier is true
	Price = 1500,

	// The Icon of the FruitCup
	Icon = Material("materials/zfruitslicer/ui/fs_ui_monstermelon.png","smooth"),

	// The Info of the FruitCup
	Info = "A Tasty Melon Cup with Rainbows, Sparks and a fruity melon smell.",

	// The Color of the Fruitcup
	fruitColor = Color(254, 84, 78),

	// What Fruits are needed do make the Smoothie
	// Dont add more then 22 fruits max or it gets complicated
	recipe = {
		[ZFS_FRUIT_MELON] = 3,
	}
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f

AddSmoothie({
	Name = "General Banana",
	Price = 1200,
	Icon = Material("materials/zfruitslicer/ui/fs_ui_generalbanana.png","smooth"),
	Info = "A tasty Bananas Smoothie full of Rainbows.",
	fruitColor = Color(255, 223, 126),
	recipe = {
		[ZFS_FRUIT_BANANA] = 5,
	}
})

AddSmoothie({
	Name = "Chianka Cup",
	Price = 2500,
	Icon = Material("materials/zfruitslicer/ui/fs_ui_chikichanga.png","smooth"),
	Info = "A tropical yummi sweet Cup of Hawai.",
	fruitColor = Color(221, 112, 161),
	recipe = {
		[ZFS_FRUIT_BANANA] = 1,
		[ZFS_FRUIT_COCONUT] = 3,
		[ZFS_FRUIT_POMEGRANATE] = 2,
	}
})

AddSmoothie({
	Name = "Super Fruit Cup",
	Price = 5000,
	Icon = Material("materials/zfruitslicer/ui/fs_ui_superfruit.png","smooth"),
	Info = "The Ultimate Vitamin Bomb!",
	fruitColor = Color(140, 119, 219),
	recipe = {
		[ZFS_FRUIT_MELON] = 1,
		[ZFS_FRUIT_BANANA] = 3,
		[ZFS_FRUIT_COCONUT] = 1,
		[ZFS_FRUIT_POMEGRANATE] = 1,
		[ZFS_FRUIT_STRAWBERRYS] = 1,
		[ZFS_FRUIT_KIWI] = 2,
		[ZFS_FRUIT_LEMON] = 1,
		[ZFS_FRUIT_ORANGE] = 2,
		[ZFS_FRUIT_APPLE] = 2
	}
})

AddSmoothie({
	Name = "Strawberry Bomb",
	Price = 3000,
	Icon = Material("materials/zfruitslicer/ui/fs_ui_strawberrybomb.png","smooth"),
	Info = "Taste the blood of your Enemys!",
	fruitColor = Color(174, 36, 56),
	recipe = {
		[ZFS_FRUIT_STRAWBERRYS] = 5,
	}
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 597a892acf193b8f46a8eb9839ed62297494283674525009f3e5e66ed26c352b
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

AddSmoothie({
	Name = "Lava Burst Delight",
	Price = 3000,
	Icon = Material("materials/zfruitslicer/ui/fs_ui_lavaburst.png","smooth"),
	Info = "The Power of the Earth combined in a Fruity Delight!",
	fruitColor = Color(255, 119, 0),
	recipe = {
		[ZFS_FRUIT_MELON] = 1,
		[ZFS_FRUIT_BANANA] = 2,
		[ZFS_FRUIT_STRAWBERRYS] = 2,
		[ZFS_FRUIT_APPLE] = 4
	}
})

AddSmoothie({
	Name = "Rouges Vortex",
	Price = 4000,
	Icon = Material("materials/zfruitslicer/ui/fs_ui_fruitrougesvortex.png","smooth"),
	Info = "A Vortex of tasty red fruits!",
	fruitColor = Color(199, 48, 62),
	recipe = {
		[ZFS_FRUIT_MELON] = 1,
		[ZFS_FRUIT_POMEGRANATE] = 5,
		[ZFS_FRUIT_STRAWBERRYS] = 2,
		[ZFS_FRUIT_APPLE] = 3
	}
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3
