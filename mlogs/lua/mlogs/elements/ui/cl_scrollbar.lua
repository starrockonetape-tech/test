--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_scrollbar.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:79: in main chunk
]]

local BaseClass = baseclass.Get("DVScrollBar")
local PANEL = {}

function PANEL:Init()
	self:SetHideButtons(true)
end

vgui.Register("mLogs_scrollBar", PANEL, "DVScrollBar")