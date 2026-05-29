--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/sh_zgo2_config_mule.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:19: in function 'PreLoadFile'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:80: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.config = zgo2.config or {}
zgo2.config.Mules = {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

local function AddMule(data) return table.insert(zgo2.config.Mules,data) end

AddMule({
	// Name of the transfer service
	name = "Fernando",
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

	// How much does the transfer of weed cost per g
	cost = 3,

	// How much weed will be lost on the way (This value scales by distance, the further the destination is away the more weed will be lost but never more then this defined value)
	spillage = 10, // 10%
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

	// How fast is this transfer server
	speed = 1,

	// Thumbnail image of the mule
	img = Material("materials/zerochain/zgo2/mules/Fernando.png", "noclamp smooth"),
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

	/*
	What job can use this mule
	jobs = {
		[TEAM_OTHER] = true,
	},

	// What rank can use this mule
	ranks = {
		["superadmin"] = true,
	},
	*/
})

AddMule({
	name = "Emilia",
	cost = 5,
	spillage = 5,
	speed = 1.25,
	img = Material("materials/zerochain/zgo2/mules/Emilia.png", "noclamp smooth")
})

// The transporter movie reference
AddMule({
	name = "Frank",
	cost = 15,
	spillage = 1,
	speed = 5,
	img = Material("materials/zerochain/zgo2/mules/Frank.png", "noclamp smooth"),
	jobs = zgo2.config.Jobs.Pro,
})

AddMule({
	name = "High Tony",
	cost = 1,
	spillage = 25,
	speed = 1.25,
	img = Material("materials/zerochain/zgo2/mules/Tony.png", "noclamp smooth")
})




// NOTE This Mule will be used if mules are disabled, since we need some travel informations
if zgo2.config.Marketplace.DisableMules then
	zgo2.config.Mules[ 6666 ] = {
		name = "Generic",
		cost = 0,
		spillage = 0,
		speed = 15,
	}
end
