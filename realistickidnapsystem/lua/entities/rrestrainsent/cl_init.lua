--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistickidnapsystem/lua/entities/rrestrainsent/cl_init.lua
	trace: [C]
]]

include('shared.lua')

net.Receive("rks_sendrestrains", function()
	local Player, Restrains = net.ReadEntity(), net.ReadEntity()
	
	Restrains.RestrainedPlayer = Player
end)

function ENT:Initialize()
	self.CSBoneMani = RKidnapConfig.BoneManipulateClientside
end

function ENT:Think ()	
end

function ENT:Draw()
	local owner = self.RestrainedPlayer

	if owner == LocalPlayer() then return end	
	if !IsValid(owner) or !owner:IsPlayer() or !owner:Alive() then return end
	
	local boneindex = owner:LookupBone("ValveBiped.Bip01_R_Hand")
	if boneindex then
		local pos, ang = owner:GetBonePosition(boneindex)
		if pos and pos ~= owner:GetPos() then	

			ang:RotateAroundAxis(ang:Right(),25)
			ang:RotateAroundAxis(ang:Up(),0)
			ang:RotateAroundAxis(ang:Forward(),250)
				
			self:SetModelScale(1.2,0)	
			
			if self.CSBoneMani then
				self.Entity:SetPos(pos + ang:Right()*-5.5 + ang:Up()*-2.6 + ang:Forward()*0.3)
			else
				self.Entity:SetPos(pos + ang:Right()*-5.5 + ang:Up()*-2.6 + ang:Forward()*0.3)
			end
					
			self.Entity:SetAngles(ang)
		end
    end	
	self.Entity:DrawModel()
end

function ENT:OnRemove( )
end	
