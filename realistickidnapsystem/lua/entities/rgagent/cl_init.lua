--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistickidnapsystem/lua/entities/rgagent/cl_init.lua
	trace: [C]
]]

include('shared.lua')

net.Receive("rks_sendgag", function()
	local Player, Gag, Female = net.ReadEntity(), net.ReadEntity(), net.ReadBool()
	
	Gag.BlindfoldedPlayer = Player
	Gag.Female = Female
	if IsValid(Player) then
		Gag.Model = Player:GetModel()
	end
end)

function ENT:Think ()	
end

function ENT:Draw()
	local owner = self.BlindfoldedPlayer

	if owner == LocalPlayer() then return end	
	if !IsValid(owner) or !owner:IsPlayer() or !owner:Alive() then return end
	
	local boneindex = owner:LookupBone("ValveBiped.Bip01_Head1")
	if boneindex then
		local pos, ang = owner:GetBonePosition(boneindex)
		if pos and pos ~= owner:GetPos() then	

			ang:RotateAroundAxis(ang:Right(),90)
			ang:RotateAroundAxis(ang:Up(),-90)
			ang:RotateAroundAxis(ang:Forward(),180)
				
			local Adjust = RKidnapConfig.AdjustGag[self.Model]
			if Adjust then
				self:SetModelScale(Adjust[1],0)
				self.Entity:SetPos(pos + ang:Right()*Adjust[2] + ang:Up()*Adjust[3] + ang:Forward()*Adjust[4])	
			elseif self.Female then	
				self:SetModelScale(1.1,0)
				self.Entity:SetPos(pos + ang:Right()*0 + ang:Up()*0.3 + ang:Forward()*0.7 )	
			else
				self:SetModelScale(1.1,0)
				self.Entity:SetPos(pos + ang:Right()*0 + ang:Up()*0.5 + ang:Forward()*0.7 )	
			end
					
			self.Entity:SetAngles(ang)
		end
    end	
	self.Entity:DrawModel()
end

function ENT:OnRemove( )
end	
