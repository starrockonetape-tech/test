--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_seller/lua/seller/meta.lua
	trace: addons/lyg_seller/lua/autorun/seller_loader.lua:33: in function 'recursiveLoad'
	addons/lyg_seller/lua/autorun/seller_loader.lua:49: in main chunk
]]

local playerMeta = FindMetaTable("Player")

function playerMeta:SL_IsStaff() 

    return SL.Config.AdminGroups[self:GetUserGroup()] or false

end 