--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_duplicator/lua/weapons/gmod_tool/stools/epduplicator.lua
	trace: gamemodes/sandbox/entities/weapons/gmod_tool/stool.lua:159: in main chunk
	[C]: in function 'include'
	gamemodes/sandbox/entities/weapons/gmod_tool/shared.lua:389: in main chunk
	[C]: in function 'include'
	gamemodes/sandbox/entities/weapons/gmod_tool/cl_init.lua:11: in main chunk
]]

TOOL.Category = "Construction"
TOOL.Name = "Zone Duplicator"
TOOL.Command = nil
TOOL.ConfigName = ""

if CLIENT then
    language.Add("tool.epduplicator.name", "Zone Duplicator")
    language.Add("tool.epduplicator.desc", "Sauvegarde une zone avec tous vos props")
    language.Add("tool.epduplicator.0", "Clic gauche: Point 1 | Clic droit: Point 2 | R: Menu")
end

function TOOL:LeftClick(trace)
    if not IsValid(self:GetOwner()) then return false end
    
    if CLIENT then
        LocalPlayer().EPDup_Point1 = trace.HitPos
        surface.PlaySound("buttons/button15.wav")
    end
    
    return true
end

function TOOL:RightClick(trace)
    if not IsValid(self:GetOwner()) then return false end
    
    if CLIENT then
        if not LocalPlayer().EPDup_Point1 then
            notification.AddLegacy("Définissez d'abord le point 1 !", NOTIFY_ERROR, 3)
            surface.PlaySound("buttons/button10.wav")
            return false
        end
        
        LocalPlayer().EPDup_Point2 = trace.HitPos
        surface.PlaySound("buttons/button14.wav")
        
        EPDup.requestPropsInZone(LocalPlayer().EPDup_Point1, LocalPlayer().EPDup_Point2)
    end
    
    return true
end

function TOOL:Reload(trace)
    if CLIENT then
        EPDup.openManageMenu()
    end
    return false
end

if CLIENT then
    function TOOL:DrawToolScreen(width, height)
        surface.SetDrawColor(35, 35, 40)
        surface.DrawRect(0, 0, width, height)
        
        draw.SimpleText("Zone Duplicator", EPLIB.Fonts.Get(12, "Gotham Bold"), width / 2, 30, Color(255, 255, 255), TEXT_ALIGN_CENTER)
        surface.SetDrawColor(color_white)
        LYGLIB.DrawMaterial("logoSlim.png", width / 2 - 64, 95, 128, 128)
        local constructions = table.Count(EPDup.SavedConstructions)
        draw.SimpleText(constructions .. " construction(s)", EPLIB.Fonts.Get(9, "Gotham Bold"), width / 2, 70, EPLIB.Colors.Get("orange"), TEXT_ALIGN_CENTER)
        draw.SimpleText("Crée par Evan Pole", EPLIB.Fonts.Get(7, "Gotham Bold"), width / 2, 220, Color(173, 173, 173, 203), TEXT_ALIGN_CENTER)
    end
    
    hook.Add("PostDrawTranslucentRenderables", "EPDup:DrawZone", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end
        if not ply:GetActiveWeapon():IsValid() then return end
        if ply:GetActiveWeapon():GetClass() ~= "gmod_tool" then return end
        if ply:GetActiveWeapon():GetMode() ~= "epduplicator" then return end
        
        if ply.EPDup_Point1 then
            render.SetMaterial(Material("models/debug/debugwhite"))
            render.DrawBox(ply.EPDup_Point1, Angle(0, 0, 0), Vector(-5, -5, -5), Vector(5, 5, 5), Color(255, 165, 0))
            
            local trace = ply:GetEyeTrace()
            if trace.Hit then
                local min = Vector(
                    math.min(ply.EPDup_Point1.x, trace.HitPos.x),
                    math.min(ply.EPDup_Point1.y, trace.HitPos.y),
                    math.min(ply.EPDup_Point1.z, trace.HitPos.z)
                )
                local max = Vector(
                    math.max(ply.EPDup_Point1.x, trace.HitPos.x),
                    math.max(ply.EPDup_Point1.y, trace.HitPos.y),
                    math.max(ply.EPDup_Point1.z, trace.HitPos.z)
                )
                
                local center = (min + max) / 2
                local size = max - min
                
                render.DrawWireframeBox(center, Angle(0, 0, 0), -size / 2, size / 2, Color(255, 153, 0, 100), true)
            end
        end
    end)
end

function TOOL.BuildCPanel(CPanel)
    CPanel:AddControl("Header", {Description = "Zone Duplicator"})
    CPanel:AddControl("Label", {Text = "Clic gauche: Point 1"})
    CPanel:AddControl("Label", {Text = "Clic droit: Point 2 et sauvegarder"})
    CPanel:AddControl("Label", {Text = "R: Menu de gestion"})
    CPanel:AddControl("Label", {Text = ""})
    CPanel:AddControl("Label", {Text = "Nécessite Pack Builder+ pour fonctionner"})
end