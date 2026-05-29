--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/lyg_gendarmerie/modules/chest/cl_menu.lua
	trace: addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:6: in function 'ClientFile'
	addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:41: in main chunk
]]

local orange = Color(255, 138, 8)

net.Receive("LYGGM:OpenChestFinance", function()
    local frame = vgui.Create("DFrame")
    frame:SetSize(500, 180)
    frame:SetTitle("")
    frame:Center()
    frame:MakePopup()
    frame:ShowCloseButton(false)

    frame.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 200))
        draw.RoundedBoxEx(6, 0, 0, 8, h, orange,true,false,true,false)
    end

    local closeButton = vgui.Create("DButton", frame)
    closeButton:SetText("X")
    closeButton:SetFont(LYGUI.getFont(12))
    closeButton:SetSize(40, 40)
    closeButton:SetPos(frame:GetWide() - 50, 10)
    closeButton.Paint = function(self, w, h)
        if self:IsHovered() then
            draw.RoundedBox(6, 0, 0, w, h, Color(174, 99, 0))
        else
            draw.RoundedBox(6, 0, 0, w, h, orange)
        end
    end
    closeButton:SetTextColor(Color(255, 255, 255))
    closeButton.DoClick = function()
        frame:Close()
    end

    
    local amount = net.ReadString()

    local amountLabel = vgui.Create("DLabel", frame)
    amountLabel:SetPos(110, 30)
    amountLabel:SetSize(280, 25)
    amountLabel:SetText(amount .. "€")
    amountLabel:SetFont(LYGUI.getFont(12))
    amountLabel:SetColor(color_white)
    amountLabel:SetContentAlignment(5)

    local amountEntry = vgui.Create("DTextEntry", frame)
	amountEntry:SetPos(frame:GetWide() / 2 - 150 , 70)
	amountEntry:SetSize(300, 40)
	amountEntry:SetNumeric(false)
	amountEntry:SetDrawLanguageID(false)
	amountEntry:SetNumeric(true)
	amountEntry:SetTextColor(color_white)
	amountEntry:SetFont(LYGUI.getFont(8))
	amountEntry:SetDrawBackground(true)

	amountEntry.Paint = function(self, w, h)
		surface.SetDrawColor(color_white)
		draw.RoundedBox(8, 0, 0, w, h, Color(5,5,5,44))
		self:DrawTextEntryText(color_white, color_black, color_white)
	end



    local takeButton = vgui.Create("DButton", frame)
    takeButton:SetSize(100, 40)
    takeButton:SetPos(frame:GetWide() / 2 - 50, 125)
    takeButton:SetText("Prendre")
    takeButton:SetTextColor(color_white)
    takeButton:SetFont(EPLIB.Fonts.Get(8))

    function takeButton.Paint(s, w, h)
        draw.RoundedBox(6, 0, 0, w, h, s:IsHovered() and Color(41, 187, 119) or Color(55, 224, 111))
        EPLIB.UI.drawRoundedMaterial(1, 1, w-2, h-2, 8, EPLIB.Materials.Get("line_patern"), Color(129,129,129,82), w, 100)
    end 

    function takeButton.DoClick()
        local amountValue = tonumber(amountEntry:GetValue()) or 0

        net.Start("LYGGM:GM")
            net.WriteUInt(2, 6)
            net.WriteFloat(amountValue)
        net.SendToServer()
        frame:Close()
    end

end)



