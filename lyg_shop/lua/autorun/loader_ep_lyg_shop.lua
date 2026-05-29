--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua
	trace: [C]
]]

LYGShop = LYGShop or {}

function LYGShop.ClientFile(folder, file)
	if SERVER then
		AddCSLuaFile("lyg_shop/" .. folder .. "/" .. file)
	else
		include("lyg_shop/" .. folder .. "/" .. file)
	end
	print("[LYGShop] Loaded client file:", folder, file)
end

function LYGShop.SharedFile(folder, file)
	if SERVER then
		AddCSLuaFile("lyg_shop/" .. folder .. "/" .. file)
	end

	include("lyg_shop/" .. folder .. "/" .. file)
end

function LYGShop.ServerFile(folder, file)
	if SERVER then
		local path = "lyg_shop/" .. folder .. "/" .. file
		include(path)
	end
end
LYGShop.SharedFile("shared", "sh_config.lua")
LYGShop.SharedFile("shared", "sh_config_camo.lua")
LYGShop.SharedFile("shared", "sh_config_items.lua")
LYGShop.SharedFile("shared", "sh_config_boxes.lua")
LYGShop.SharedFile("shared", "sh_config_shop.lua")

LYGShop.ServerFile("server", "sv_logs.lua")
LYGShop.ServerFile("server", "sv_coins.lua")
LYGShop.ServerFile("server", "sv_functions.lua")
LYGShop.ServerFile("server", "sv_shop.lua")
LYGShop.ServerFile("server", "sv_inventory.lua")
LYGShop.ServerFile("server", "sv_camo.lua")
LYGShop.ServerFile("server", "sv_dances.lua")
LYGShop.ServerFile("server", "sv_deathcard.lua")
LYGShop.ServerFile("server", "sv_market.lua")
LYGShop.ServerFile("server", "sv_limited_offers.lua")
LYGShop.ServerFile("server/modules/camo", "sv_core.lua")
LYGShop.ServerFile("server/modules/dance", "sv_core.lua")
LYGShop.ServerFile("server/modules/card", "sv_core.lua")

LYGShop.ClientFile("client", "cl_core.lua")
LYGShop.ClientFile("client/ui", "cl_main.lua")
LYGShop.ClientFile("client/ui/pages", "cl_inventory.lua")
LYGShop.ClientFile("client/ui/pages", "cl_shop.lua")
LYGShop.ClientFile("client/ui/pages", "cl_unbox.lua")
LYGShop.ClientFile("client/ui/pages", "cl_preview.lua")
LYGShop.ClientFile("client/ui/pages", "cl_camo.lua")
LYGShop.ClientFile("client/ui/pages", "cl_dance.lua")
LYGShop.ClientFile("client/ui/pages", "cl_deathcard.lua")
LYGShop.ClientFile("client/ui/pages", "cl_boxmaker.lua")
LYGShop.ClientFile("client/ui/pages", "cl_buyhistory.lua")
LYGShop.ClientFile("client/ui/pages", "cl_whitelist.lua")
LYGShop.ClientFile("client/ui/pages", "cl_market.lua")

LYGShop.ClientFile("client/ui/pages/shop", "cl_rank.lua")
LYGShop.ClientFile("client/ui/pages/shop", "cl_car.lua")
LYGShop.ClientFile("client/ui/pages/shop", "cl_box.lua")
LYGShop.ClientFile("client/ui/pages/shop", "cl_subscribe.lua")
LYGShop.ClientFile("client/ui/pages/shop", "cl_other.lua")
LYGShop.ClientFile("client/ui/pages/shop", "cl_buy.lua")
LYGShop.ClientFile("client/ui/pages/shop", "cl_limited_offers.lua")

LYGShop.ClientFile("client/modules/animation", "cl_core.lua")
LYGShop.ClientFile("client/modules/camouflage", "cl_camo.lua")

LYGShop.ClientFile("client/ui/components", "cl_item_card.lua")
