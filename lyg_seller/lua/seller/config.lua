--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_seller/lua/seller/config.lua
	trace: addons/lyg_seller/lua/autorun/seller_loader.lua:33: in function 'recursiveLoad'
	addons/lyg_seller/lua/autorun/seller_loader.lua:49: in main chunk
]]

SL.Config = SL.Config or {}

SL.Config.AdminGroups = {
    ["superadmin"] = true,
    ["users"] = true,
}

SL.Config.Commands = {
    spawnSeller = "!sl_spawn_seller",
    editSeller = "!sl_edit_seller",
    removeSeller = "!sl_remove_seller",
    respawnSellers = "!sl_respawn_sellers",
}

SL.Config.Prefix = "[LYG] "
SL.Config.PrefixColor = Color(255, 138, 8)