--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_fadingdoor/lua/weapons/gmod_tool/stools/fadingdoor.lua
	trace: gamemodes/sandbox/entities/weapons/gmod_tool/stool.lua:159: in main chunk
	[C]: in function 'include'
	gamemodes/sandbox/entities/weapons/gmod_tool/shared.lua:389: in main chunk
	[C]: in function 'include'
	gamemodes/sandbox/entities/weapons/gmod_tool/cl_init.lua:11: in main chunk
]]


TOOL.Category = "Construction"
TOOL.Name = "#tool.fadingdoor.name"

TOOL.ClientConVar["keygroup"] = KEY_PAD_0
TOOL.ClientConVar["toggle"] = "1"

TOOL.Information = {
	{name = "left"},
	{name = "reload"}
}

if CLIENT then
	language.Add("tool.fadingdoor.name", "Fading Door")
	language.Add("tool.fadingdoor.desc", "Make anything a fadingdoor")
	language.Add("tool.fadingdoor.left", "Attach or update a fadingdoor")
	language.Add("tool.fadingdoor.reload", "Remove the fadingdoor")

	local color_white = color_white
	local color_green = Color(100, 255, 100)
	local ent
	local should_reset = CurTime()
	local color = color_green
	hook.Add("PreDrawHalos", "fadingDoorHalos", function()
		if not ent then return end
		halo.Add({ent}, color, 10, 10)
		if should_reset > CurTime() then return end
		ent = nil
	end)

	function TOOL:Think()
		local tr = util.GetPlayerTrace(LocalPlayer())
		tr.mask = bit.bor(CONTENTS_SOLID, CONTENTS_MOVEABLE, CONTENTS_MONSTER, CONTENTS_WINDOW, CONTENTS_DEBRIS, CONTENTS_GRATE, CONTENTS_AUX)
		local trace = util.TraceLine(tr)
		if not trace.Hit or not IsValid(trace.Entity) then
			ent = nil
			return
		end

		ent = trace.Entity
		should_reset = CurTime() + .5
		if trace.Entity:GetNWBool("fadingDoor") then
			color = color_green
		else
			color = color_white
		end
	end
end

function TOOL:LeftClick(trace)
	if not IsValid(trace.Entity) or trace.Entity:IsPlayer() then return false end

	if CLIENT then return true end

	if not util.IsValidPhysicsObject(trace.Entity, trace.PhysicsBone) then return false end

	local ply = self:GetOwner()

	local key = self:GetClientNumber("keygroup")
	local toggle = self:GetClientNumber("toggle") == 1

	if trace.Entity:GetNWBool("fadingDoor") and trace.Entity.pl == ply then
		numpad.Remove(trace.Entity.NumDown)
		numpad.Remove(trace.Entity.NumUp)

		trace.Entity.NumDown = numpad.OnDown(ply, key, "fadingdoor_down", trace.Entity)
		trace.Entity.NumUp = numpad.OnUp(ply, key, "fadingdoor_up", trace.Entity)

		trace.Entity.fadeToggle = toggle

		return true
	end

	trace.Entity:SetNWBool("fadingDoor", true)
	trace.Entity.fadeToggle = toggle
	trace.Entity.pl = ply

	trace.Entity.NumDown = numpad.OnDown(ply, key, "fadingdoor_down", trace.Entity)
	trace.Entity.NumUp = numpad.OnUp(ply, key, "fadingdoor_up", trace.Entity)

	return true
end

function TOOL:Reload(trace)
	if not IsValid(trace.Entity) or trace.Entity:IsPlayer() then return false end

	if CLIENT then return true end

	if not util.IsValidPhysicsObject(trace.Entity, trace.PhysicsBone) then return false end

	local ply = self:GetOwner()

	if not trace.Entity:GetNWBool("fadingDoor") or trace.Entity.pl ~= ply then return false end

	numpad.Remove(trace.Entity.NumDown)
	numpad.Remove(trace.Entity.NumUp)

	trace.Entity:SetNWBool("fadingDoor", false)
	trace.Entity.fadeToggle = nil
	trace.Entity.pl = nil

	return true
end

function TOOL.BuildCPanel(CPanel)
	CPanel:AddControl("Header", {
		Description = "#tool.fadingdoor.desc"
	})

	CPanel:AddControl("CheckBox", {
		Label = "Toggle active",
		Command = "fadingdoor_toggle"
	})

	CPanel:AddControl("Numpad", {
		Label = "Button",
		Command = "fadingdoor_keygroup"
	})
end