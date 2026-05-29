--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_printer/lua/ep_printer/client/cl_function.lua
	trace: addons/lyg_printer/lua/autorun/ep_printer_loader.lua:8: in function 'ClientFile'
	addons/lyg_printer/lua/autorun/ep_printer_loader.lua:34: in main chunk
]]

function EPPrinter:DrawCPrinter(self)
    for i = 1, 4 do
        if self:GetEPLibNWVar("Printer" .. i, 0) ~= 0 then
            if not IsValid(self["ClientModel" .. i]) then
                self["ClientModel" .. i] = ClientsideModel("models/jimmytxi/lpdrp/printers/printer.mdl", RENDERGROUP_OPAQUE)
                self["ClientModel" .. i]:SetNoDraw(true)
            end
            
            local pos = self:GetPos() + self:GetUp() * EPPrinter.Config.pos[i] + self:GetForward() * 2 + self:GetRight() * 11
            local ang = self:GetAngles()
        
            self["ClientModel" .. i]:SetPos(pos)
            self["ClientModel" .. i]:SetAngles(ang)
            render.SetColorModulation(EPPrinter.Config.printer[self:GetEPLibNWVar("Printer" .. i, 0)].color.r / 255, EPPrinter.Config.printer[self:GetEPLibNWVar("Printer" .. i, 0)].color.g / 255, EPPrinter.Config.printer[self:GetEPLibNWVar("Printer" .. i, 0)].color.b / 255)
            self["ClientModel" .. i]:DrawModel()
            render.SetColorModulation(1, 1, 1) 

        else
            if IsValid(self["ClientModel" .. i]) then
                self["ClientModel" .. i]:Remove()
                self["ClientModel" .. i] = nil
            end
        end
    end
end