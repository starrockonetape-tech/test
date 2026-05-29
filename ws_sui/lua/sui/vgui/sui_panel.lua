--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_sui/lua/sui/vgui/sui_panel.lua
	trace: addons/ws_sui/lua/sui/cl_base.lua:717: in function 'new'
	addons/scb/lua/autorun/scb.lua:44: in main chunk
]]

local PANEL = {}

sui.scaling_functions(PANEL)

function PANEL:Init()
	self:ScaleInit()
end

sui.register("Panel", PANEL, "Panel")