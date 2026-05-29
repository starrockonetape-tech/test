--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra/client/chat.lua
	trace: addons/lyg_infra/lua/infra_load/cl_infra_load.lua:28: in main chunk
	[C]: in function 'include'
	addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

net.Receive("InfraChat", function()
	local color = net.ReadColor(false)
	local text = net.ReadString()

	chat.AddText(color, text)
end)


local duration = 5
local gray800 = Color(90, 92, 105)
local color28 = Color(168,168,168,12)
local function drawGlobalMessage(message)
	surface.SetFont(EPLIB.Fonts.Get(10))
	local tW, tH = surface.GetTextSize(message)

	local sH = ScrH()

	local frame = vgui.Create("DFrame")
	frame:SetSize(tW + 22, tH + 16)
	frame:CenterHorizontal()
	frame:SetY(sH / 6)
	frame:SetTitle("")
	frame:SetDraggable(false)
	frame:ShowCloseButton(false)
	frame:MakePopup()
	frame:SetKeyboardInputEnabled(false)
	frame:SetMouseInputEnabled(false)

	frame:DockPadding(8, 4, 8, 4)

	frame.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(236, 137, 6))
		draw.RoundedBox(2, 2, 0, w-4, h, Color(46, 46, 46))
		EPLIB.UI.drawRoundedMaterial(2, 0, w-4, h, 8, EPLIB.Materials.Get("line_big_patern"), color28, w, w)
	end

	local text = vgui.Create("DLabel", frame)
	text:SetFont(EPLIB.Fonts.Get(10))
	text:SetText(message)
	text:Dock(FILL)
	text:SetColor(color_white)

	timer.Simple(duration, function()
		if IsValid(frame) then
			frame:Remove()
		end
	end)
end

net.Receive("InfraGlobalMessage", function()
	drawGlobalMessage(net.ReadString())
end)

hook.Add("ChatText", "InfraRemoveSystemMessages", function(index, name, text, type)
    if type == "joinleave" then
        return true
    end
	if type == "namechange" then
        return true
    end
end)


