--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra/client/logo.lua
	trace: addons/lyg_infra/lua/infra_load/cl_infra_load.lua:30: in main chunk
	[C]: in function 'include'
	addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

local Icon = vgui.Create("HTML")
Icon:SetPos(ss(10), ss(5))
Icon:SetSize(ss(120), ss(75))
Icon:SetHTML([[
	<html><head><style>body{
        background-attachment: fixed;
        background-image: url("https://static.lyg.fr/materials/logo/darkrp.png");
        background-repeat: repeat;
		background-size: 100% 100%;
        overflow: hidden;
    }</style></head><body></body></html>
]])
Icon:SetMouseInputEnabled(false)