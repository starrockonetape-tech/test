--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistic_cardealer/lua/realistic_cardealer/vgui/cl_dtextentry.lua
	trace: addons/realistic_cardealer/lua/autorun/rcd_loader.lua:87: in main chunk
]]

/*
    Addon id: 2b813340-177c-4a18-81fa-1b511607ebec
    Version: v1.8.3 (stable)
*/

local PANEL = {}

function PANEL:Init()
    self.entry = vgui.Create("DTextEntry", self)
    self.entry:Dock(FILL)
    self.entry:DockMargin(RCD.ScrW*0.0035, 0, 0, 0)
    self.entry:SetText("")
    self.entry:SetDrawLanguageID(false)
    self.entry:SetFont("RCD:Font:13")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
    
    self.entry.RCDPlaceHolder = ""
    self.entry.RCDBackgroundColor = RCD.Colors["white5"]
    self.entry.RCDRounded = 0

    self.entry.Paint = function(pnl,w,h)
        pnl:DrawTextEntryText(RCD.Colors["white100"], RCD.Colors["white100"], RCD.Colors["white100"])
    end

    self.entry.OnGetFocus = function()
        if string.Trim(self.entry:GetValue()) == "" or tostring(self.entry:GetValue()) == tostring(self.entry.RCDPlaceHolder) then
            self.entry:SetValue("")
        end
    end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
    
    self.entry.OnLoseFocus = function()
        if string.Trim(self.entry:GetValue()) == "" then
            self.entry:SetText(self.entry.RCDPlaceHolder)
        end
    end
end

function PANEL:BackGroundColor(color)
    self.entry.RCDBackgroundColor = color
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2a987c3ca5dbaf32b433ba980380741d2036ab94a1a7c490907192f1509f2029

function PANEL:SetPlaceHolder(text)
    self.entry.RCDPlaceHolder = text
    self.entry:SetText(self.entry.RCDPlaceHolder)
end

function PANEL:SetNumeric()
    self.entry:SetNumeric(true)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2a987c3ca5dbaf32b433ba980380741d2036ab94a1a7c490907192f1509f2029

function PANEL:SetRounded(number)
    self.entry.RCDRounded = (number or 0)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 70305369d6987e849793f19c9eaa33b33accabcd215f4daeef8397ff44191353

function PANEL:GetText()
    return self.entry:GetText()
end

function PANEL:SetText(text)
    return self.entry:SetText(text)
end

function PANEL:Paint(w,h) 
    draw.RoundedBox(self.entry.RCDRounded, 0, 0, w, h, self.entry.RCDBackgroundColor)
end

derma.DefineControl("RCD:TextEntry", "RCD TextEntry", PANEL, "DPanel")
