--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/entities/cw_dropped_weapon/shared.lua
	trace: addons/ws_cw/lua/entities/cw_dropped_weapon/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "cw_attpack_base"
ENT.PrintName = "Dropped CW 2.0 weapon"
ENT.Author = "Spy"
ENT.Spawnable = false
ENT.AdminSpawnable = false
ENT.pickupDotProduct = 0.98 -- closer to 1 - need to look in a more general direction towards the weapon
ENT.giveAttachmentsOnPickup = true -- whether the player should be given the attachments that are attached on the weapon upon pickup (if he is not given them, then upon pickup, the attachments the player does not have will not be attached)

function ENT:SetupDataTables()
	self:NetworkVar("String", 0, "WepClass")
end

function ENT:canPickup(activator)
	local canPickupWeapon = not activator:HasWeapon(self:GetWepClass())
	local canPickupAttachments = false
	
	if self.giveAttachmentsOnPickup then
		canPickupAttachments = not CustomizableWeaponry:hasSpecifiedAttachments(activator, self.stringAttachmentIDs)
	end
	
	return canPickupWeapon, canPickupAttachments
end

function ENT:getAttachments()
	return self.containedAttachments, self.stringAttachmentIDs
end