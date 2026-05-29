--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/entities/epj_chest/cl_init.lua
	trace: [C]
]]

EPJewelry.Stencil = EPJewelry.Stencil or {}
EPJewelry.Stencil.Model = EPJewelry.Stencil.Model or {}
include("shared.lua")

local color_background = Color(39, 39, 39)
local color_header = Color(140, 0, 255)
local color_box = Color(54, 54, 54)
local color_text = Color(255, 255, 255)
local color_text_faded = Color(255, 255, 255, 156)
local color_bar_bg = Color(54, 54, 54)
local color_bar_fill = Color(140, 0, 255)
local color_bar_text = Color(255, 255, 255, 119)
local color_locked = Color(236, 43, 43)
local color_open = Color(87, 241, 125)
local color_lockdown = Color(255, 100, 0)
local color_interact = Color(200, 200, 200, 86)

function ENT:Draw()
	render.SuppressEngineLighting(true)
	self:DrawModel()
	render.SuppressEngineLighting(false)
	
	if self:GetPos():DistToSqr(LocalPlayer():GetPos()) > 250000 then return end

	local pos = self:GetPos() + self:GetRight() * 40 + self:GetUp() * 20 + self:GetForward() * 10
	local ang = self:GetAngles()
	ang:RotateAroundAxis(ang:Up(), 100)
	ang:RotateAroundAxis(ang:Forward(), 90)
	
	cam.Start3D2D(pos, ang, 0.05)
		draw.RoundedBox(6, 0, 0, 400, 250, color_background)
		draw.RoundedBoxEx(6, 0, 0, 400, 15, color_header, true, true, false, false)

		draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.vault"), EPLIB.Fonts.Get(14), 200, 30, color_text, TEXT_ALIGN_CENTER)
		
		draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.jewelry"), EPLIB.Fonts.Get(9), 200, 70, color_text_faded, TEXT_ALIGN_CENTER)
    
		local jewelryCount = self:GetEPLibNWVar("jewelry", 0)
		local maxJewelry = 5
		
		draw.RoundedBox(4, 50, 100, 300, 30, color_bar_bg)
		local fillWidth = (jewelryCount / maxJewelry) * 300
		draw.RoundedBox(4, 50, 100, fillWidth, 30, color_bar_fill)
		draw.SimpleText(jewelryCount.."/"..maxJewelry, EPLIB.Fonts.Get(8), 200, 115, color_bar_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		
		draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.status"), EPLIB.Fonts.Get(9), 200, 145, color_text_faded, TEXT_ALIGN_CENTER)
		
		local isOpen = self:GetEPLibNWVar("locked", 0) == 1
		local lockoutEnd = self:GetEPLibNWVar("lockout_time", 0)
		local isAlarm = self:GetEPLibNWVar("alarm", 0) == 1
		
		local statusText = EPLIB.Lang.Get("EPJewelry.ui.locked")
		local statusColor = color_locked
		
		if lockoutEnd > CurTime() then
			local remainingTime = math.ceil(lockoutEnd - CurTime())
			statusText = EPLIB.Lang.Get("EPJewelry.ui.lockdown"):format(remainingTime)
			statusColor = color_lockdown
			
			if isAlarm then
				local pulse = math.abs(math.sin(CurTime() * 5))
				statusColor = Color(255, 50 + pulse * 50, 0)
			end
		elseif isOpen then
			statusText = EPLIB.Lang.Get("EPJewelry.ui.open")
			statusColor = color_open
		end
		
		draw.RoundedBox(8, 100, 175, 200, 38, statusColor)
		draw.RoundedBox(8, 102, 178, 196, 32, Color(54, 54, 54, 157))
		draw.SimpleText(statusText, EPLIB.Fonts.Get(7), 200, 185, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

		local useKey = string.upper(input.LookupBinding("+use") or "E")
		local interactText = isOpen and EPLIB.Lang.Get("EPJewelry.ui.use_take"):format(useKey) or EPLIB.Lang.Get("EPJewelry.ui.use_crack"):format(useKey)
		draw.SimpleText(interactText, EPLIB.Fonts.Get(6), 200, 225, color_interact, TEXT_ALIGN_CENTER)
	cam.End3D2D()
end

function ENT:Initialize()
	self.inside = ClientsideModel("models/jimmytxi/lyg/jewelry_robbery/vault_stencil.mdl", RENDERGROUP_OPAQUE)
	self.inside:SetPos(self:GetPos())
	self.inside:SetAngles(self:GetAngles())
	self.inside:SetNoDraw(true)
	
	self.posConfig = {
		{pos = Vector(-10, 0, 17.3), ang = Angle(0, -90, 0)},
		{pos = Vector(-10, 0, 6), ang = Angle(0, -90, 0)},
		{pos = Vector(-10, 0, -5), ang = Angle(0, -90, 0)},
		{pos = Vector(-10, 0, -17), ang = Angle(0, -90, 0)},
		{pos = Vector(-10, 0, -28), ang = Angle(0, -90, 0)}
	}
	
	self.jewelryProps = {}
	self.lastItemTypes = {}

	EPJewelry.Stencil.Model[self:EntIndex()] = self
end

function ENT:UpdateJewelryProps()
	if not self.lastItemTypes then self.lastItemTypes = {} end
	if not self.jewelryProps then self.jewelryProps = {} end
	if not self.posConfig then return end
	
	local hasChanges = false
	for i = 1, 5 do
		local itemType = self:GetEPLibNWVar("chest_item" .. i, "")
		if self.lastItemTypes[i] ~= itemType then
			hasChanges = true
			break
		end
	end
	
	if not hasChanges then return end
	
	if not self.pendingJewelryUpdate then
		self.pendingJewelryUpdate = true
		timer.Simple(0.15, function()
			if not IsValid(self) then return end
			self.pendingJewelryUpdate = false
			self:ApplyJewelryProps()
		end)
	end
end

function ENT:ApplyJewelryProps()
	if not self.lastItemTypes then self.lastItemTypes = {} end
	if not self.jewelryProps then self.jewelryProps = {} end
	if not self.posConfig then return end
	
	for i = 1, 5 do
		local itemType = self:GetEPLibNWVar("chest_item" .. i, "")
		
		if self.lastItemTypes[i] ~= itemType then
			self.lastItemTypes[i] = itemType
		
			if IsValid(self.jewelryProps[i]) then
				self.jewelryProps[i]:Remove()
				self.jewelryProps[i] = nil
			end
			
			if itemType and itemType ~= "" then
				local itemConfig = EPJewelry.Config.Item[itemType]
				if itemConfig then
					local prop = ClientsideModel(itemConfig.model, RENDERGROUP_TRANSLUCENT)
					if IsValid(prop) then
						prop:SetNoDraw(true)
						prop:SetModelScale(0.8, 0)
						prop:SetColor(itemConfig.color)
						prop.offset = self.posConfig[i].pos
						prop.angle = self.posConfig[i].ang
						self.jewelryProps[i] = prop
					end
				end
			end
		end
	end
end


function ENT:Think()
	if not IsValid(self.inside) then return end
	self.inside:SetPos(self:GetPos())
	self.inside:SetAngles(self:GetAngles())
	
	self:UpdateJewelryProps()
	
	if self.jewelryProps then
		for i, prop in pairs(self.jewelryProps) do
			if IsValid(prop) then
				local pos = self:GetPos() + self:GetForward() * prop.offset.x + self:GetRight() * prop.offset.y + self:GetUp() * prop.offset.z
				prop:SetPos(pos)
				local ang = self:GetAngles()
				ang:RotateAroundAxis(ang:Up(), prop.angle.y)
				ang:RotateAroundAxis(ang:Right(), prop.angle.p)
				ang:RotateAroundAxis(ang:Forward(), prop.angle.r)
				prop:SetAngles(ang)
			end
		end
	end
end

function ENT:OnRemove()
	if IsValid(self.inside) then self.inside:Remove() end
	
	if self.jewelryProps then
		for i, prop in pairs(self.jewelryProps) do
			if IsValid(prop) then
				prop:Remove()
			end
		end
		self.jewelryProps = nil
	end
	
	EPJewelry.Stencil.Model[self:EntIndex()] = nil
end

net.Receive("EPJewelry:StartLockpick", function()
    local chest = net.ReadEntity()
    
    if not IsValid(chest) then return end
    
    EPJewelry.Minigame.StartMaze(
        function()
            net.Start("EPJewelry:LockpickResult")
                net.WriteEntity(chest)
                net.WriteBool(true)
            net.SendToServer()
        end,
        function()
            net.Start("EPJewelry:LockpickResult")
                net.WriteEntity(chest)
                net.WriteBool(false)
            net.SendToServer()
        end
    )
end)

