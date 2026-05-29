--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistickidnapsystem/lua/weapons/weapon_r_restrains/shared.lua
	trace: [C]
]]

if SERVER then
	AddCSLuaFile("shared.lua")
end

if CLIENT then
	SWEP.PrintName = "Restrains"
	SWEP.Slot = 2
	SWEP.SlotPos = 1
	SWEP.DrawAmmo = false
	SWEP.DrawCrosshair = false
end

SWEP.Author = "ToBadForYou"
SWEP.Instructions = "Left Click: Restrain/Release. \nRight Click: Force Players out of vehicle.\nReload: Blindfold/Gag/Inspect"
SWEP.Contact = ""
SWEP.Purpose = ""

SWEP.HoldType = "melee";
SWEP.ViewModel = "models/tobadforyou/c_flexcuffs.mdl";
SWEP.WorldModel = "models/tobadforyou/flexcuffs_deployed.mdl";
SWEP.UseHands = true

SWEP.ViewModelFOV = 62
SWEP.ViewModelFlip = false
SWEP.AnimPrefix	 = "melee"
SWEP.Category = "ToBadForYou"
SWEP.UID = 76561198108260455

SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = ""

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = 0
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = ""

function SWEP:Initialize() self:SetWeaponHoldType("melee") end
function SWEP:CanPrimaryAttack ( ) return true; end

local LangTbl = RKidnapConfig.Language[RKidnapConfig.LanguageToUse]
function SWEP:Think()
	local PlayerToRestrain = self.AttemptToRestrain
	if IsValid(PlayerToRestrain) then
		local vm = self.Owner:GetViewModel();
		local ResetSeq, Time1 = vm:LookupSequence("Reset")
		
		if self.RestrainingRagdoll then
			if PlayerToRestrain:GetPos():Distance(self.Owner:GetPos()) > 200 then
				PlayerToRestrain = nil
				vm:SendViewModelMatchingSequence(ResetSeq)	
				vm:SetPlaybackRate(1.8)
				self.RestrainingRagdoll = false
			elseif CurTime() >= self.AttemptRestrainFinish then
				if SERVER then
					PlayerToRestrain.LastRKSRestrained = self.Owner
					PlayerToRestrain.RKSRestrained = true
				end
				PlayerToRestrain.RagdollRestrained = true
				self.AttemptToRestrain = nil
				vm:SendViewModelMatchingSequence(ResetSeq)	
				vm:SetPlaybackRate(1.8)
				self.RestrainingRagdoll = false
			end
		else
			local TraceEnt = self.Owner:GetEyeTrace().Entity
			if !IsValid(TraceEnt) or TraceEnt != PlayerToRestrain or TraceEnt:GetPos():Distance(self.Owner:GetPos()) > RKidnapConfig.RestrainRange then
				PlayerToRestrain.RKS_BeingRestrained = false
				self.AttemptToRestrain = nil
				vm:SendViewModelMatchingSequence(ResetSeq)	
				vm:SetPlaybackRate(2)	
			elseif CurTime() >= self.AttemptRestrainFinish then
				if SERVER then
					PlayerToRestrain:RKSRestrain(self.Owner)
				end
				PlayerToRestrain.RKS_BeingRestrained = false
				self.AttemptToRestrain = nil			
				vm:SendViewModelMatchingSequence(ResetSeq)	
				vm:SetPlaybackRate(1.8)
			end	
		end	
	end	
end

function SWEP:PrimaryAttack()	
	local Player = self.Owner
	local Trace = Player:GetEyeTrace()
		
	self.Weapon:SetNextPrimaryFire(CurTime() + 3)
	if !Player:RKS_CanRestrain() then if SERVER then TBFY_Notify(Player, 1, 4, "This job can't use this SWEP.") end return end
	self.Weapon:EmitSound("npc/vort/claw_swing" .. math.random(1, 2) .. ".wav")
	Player:SetAnimation(PLAYER_ATTACK1)	
	
	local TPlayer = Trace.Entity
	local Distance = Player:EyePos():Distance(TPlayer:GetPos());
	if Distance > 200 or !IsValid(TPlayer) then return false; end
	if TPlayer:GetNWBool("rhc_cuffed", false) then
		if SERVER then
			TBFY_Notify(Player, 1, 4, LangTbl.CantRestrainCuffed)
		end
		return
	end
	
	local RTime = Player:RKS_GetRestrainTime()
	if TPlayer:IsPlayer() and !IsValid(self.AttemptToRestrain) then
		if TPlayer:RKSImmune() then if SERVER then TBFY_Notify(Player, 1, 4, LangTbl.JobCantBeRestrained) end return end
		
		if TPlayer:GetNWBool("rks_restrained", false) then
			if SERVER then
				TPlayer:RKSRestrain(Player)
			end
		else
			self.AttemptToRestrain = TPlayer
			self.AttemptRestrainFinish = CurTime() + RTime
			self.AttemptRestrainStart = CurTime()
			TPlayer.RKS_BeingRestrained = true
			
			local vm = Player:GetViewModel();
			local DeploySeq, Time = vm:LookupSequence("Deploy")
	
			vm:SendViewModelMatchingSequence(DeploySeq)	
			vm:SetPlaybackRate(1.8)			
		end
	elseif !TPlayer.RagdollRestrained and TPlayer:GetNWBool("CanRKSRestrain", false) and !IsValid(self.AttemptToRestrain) then
		self.RestrainingRagdoll = true
		self.AttemptToRestrain = TPlayer
		self.AttemptRestrainFinish = CurTime() + RTime
		self.AttemptRestrainStart = CurTime()
		local vm = Player:GetViewModel();
		local DeploySeq, Time = vm:LookupSequence("Deploy")
	
		vm:SendViewModelMatchingSequence(DeploySeq)	
		vm:SetPlaybackRate(1.8)	
	end
end

function SWEP:SecondaryAttack()
	if SERVER then 
		self.Weapon:SetNextSecondaryFire(CurTime() + 1)
		local Player = self.Owner
		local Trace = Player:GetEyeTrace()
	
		local TVehicle = Trace.Entity
		local Distance = Player:GetPos():Distance(TVehicle:GetPos());
		if Distance > 300 then return false; end	
		if IsValid(TVehicle) and TVehicle:IsVehicle() then
			if TVehicle.IsSimfphyscar then
				if !Player.RKSDragging then
					if istable(TVehicle.pSeat) then
						for i = 1, table.Count(TVehicle.pSeat) do
							if IsValid(TVehicle.pSeat[i]) then
								
								local Driver = TVehicle.pSeat[i]:GetDriver()
								
								if IsValid(Driver) then
									if Driver.RKRestrained then 
										local DraggedByP = Driver.RKSDraggedBy
										if IsValid(DraggedByP) then
											DraggedByP.RKSDragging = nil
										end
										Driver.RKSDraggedBy = nil
										Driver:ExitVehicle()
									end
								end
							end
						end
					end
				elseif Player.RKSDragging then
					local PlayerDragged = Player.RKSDragging
					if IsValid(PlayerDragged) then
						local SeatsTBL = TVehicle.pSeat
						if #SeatsTBL < 1 then TBFY_Notify(Player, 1, 4, LangTbl.NoSeats) if !IsValid(TVehicle:GetDriver()) then PlayerDragged:EnterVehicle(TVehicle) TBFY_Notify(Player, 1, 4, LangTbl.PlayerPutInDriver) end return end
						for k,v in pairs(SeatsTBL) do
							local SeatsDist = Player:GetPos():Distance(v:GetPos())
							if SeatsDist < 80 then
								PlayerDragged:EnterVehicle(v)
								break
							end
						end
					end				
				end						
			elseif vcmod1 then 
				if !Player.RKSDragging then
					for k,v in pairs(TVehicle:VC_GetPlayers()) do
						if v.RKRestrained then 
							local DraggedByP = v.RKSDraggedBy
							if IsValid(DraggedByP) then
								DraggedByP.RKSDragging = nil
							end
							v.RKSDraggedBy = nil
							v:ExitVehicle()
						end
					end
				elseif Player.RKSDragging then
					local PlayerDragged = Player.RKSDragging
					if IsValid(PlayerDragged) then
						local SeatsTBL = TVehicle:VC_GetSeatsAvailable()
						if #SeatsTBL < 1 then TBFY_Notify(Player, 1, 4, LangTbl.NoSeats) if !IsValid(TVehicle:GetDriver()) then PlayerDragged:EnterVehicle(TVehicle) TBFY_Notify(Player, 1, 4, LangTbl.PlayerPutInDriver) end return end
						for k,v in pairs(SeatsTBL) do
							local SeatsDist = Player:GetPos():Distance(v:GetPos())
							if SeatsDist < 80 then
								PlayerDragged:EnterVehicle(v)
								break
							end
						end
					end				
				end
			elseif NOVA_Config then
				if !Player.RKSDragging then
					local Passengers = TVehicle:CMGetAllPassengers()
					for k,v in pairs(Passengers) do
						if v and v:IsPlayer() and v.RKRestrained then
							local DraggedByP = v.RKSDraggedBy
							if IsValid(DraggedByP) then
								DraggedByP.RKSDragging = nil
							end
							v.RKSDraggedBy = nil
							v:ExitVehicle()	
						end	
					end
				elseif Player.RKSDragging then
					local PlayerDragged = Player.RKSDragging
					if IsValid(PlayerDragged) then
						local SeatsTBL = table.Copy(TVehicle.CmodSeats)
						for k,v in pairs(SeatsTBL) do
							local Driver = v:GetDriver()
							if IsValid(Driver) and Driver:IsPlayer() then
								SeatsTBL[k] = nil
							end
						end
						if table.Count(SeatsTBL) < 1 then TBFY_Notify(Player, 1, 4, LangTbl.NoSeats) if !IsValid(TVehicle:GetDriver()) then PlayerDragged:EnterVehicle(TVehicle) TBFY_Notify(Player, 1, 4, LangTbl.PlayerPutInDriver) end return end
						for k,v in pairs(SeatsTBL) do
							local SeatsDist = Player:GetPos():Distance(v:GetPos())
							if SeatsDist < 80 then
								PlayerDragged:EnterVehicle(v)
								break
							end
						end
					end				
				end
			elseif TVehicle.Seats then
				if !Player.RKSDragging then
					local Seats = TVehicle.Seats
					for k,v in pairs(Seats) do
						local Passenger = v:GetDriver()
						if IsValid(Passenger) and Passenger.RKRestrained then
							local DraggedByP = Passenger.RKSDraggedBy
							if IsValid(DraggedByP) then
								DraggedByP.RKSDragging = nil
							end
							Passenger.RKSDraggedBy = nil
							Passenger:ExitVehicle()	
						end	
					end				
				elseif Player.RKSDragging then
					local PlayerDragged = Player.RKSDragging
					if IsValid(PlayerDragged) then
						local SeatsTBL = TVehicle.Seats
						SeatsTBL[1] = nil
						for k,v in pairs(SeatsTBL) do
							local Driver = v:GetDriver()
							if IsValid(Driver) and Driver:IsPlayer() then
								SeatsTBL[k] = nil
							end
						end
						if #SeatsTBL < 1 then TBFY_Notify(Player, 1, 4, LangTbl.NoSeats) return end
						for k,v in pairs(SeatsTBL) do
							local SeatsDist = Player:GetPos():Distance(v:GetPos())
							if SeatsDist < 150 then
								PlayerDragged:EnterVehicle(v)
								break
							end
						end
					end					
				end	
			elseif Player.RKSDragging then
				local DragPlayer = Player.RKSDragging
				if IsValid(DragPlayer) then
					DragPlayer:EnterVehicle(TVehicle)
				end	
			elseif IsValid(TVehicle:GetDriver()) and TVehicle:GetDriver().RKRestrained then
				TVehicle:GetDriver():ExitVehicle()				
			end	
		end
	end			
end

if CLIENT then
function SWEP:Reload()
	if self.NextRPress and self.NextRPress > CurTime() then return end
	self.NextRPress = CurTime() + 1
	
	local Player = self.Owner
	
	local Trace = Player:GetEyeTrace()
		
	self.Weapon:SetNextPrimaryFire(CurTime() + 3)
		
	local TPlayer = Trace.Entity
	local Distance = Player:EyePos():Distance(TPlayer:GetPos());
	if Distance > 100 then return false; end	
	
	if TPlayer:GetNWBool("rks_restrained", false) then	
		local OptionsMenu = vgui.Create("DMenu")
		if Player:RKS_CanBlind() then
			OptionsMenu:AddOption(LangTbl.Blindfold, function() net.Start("rks_blindfold") net.WriteEntity(TPlayer) net.SendToServer() end)
		end
		if Player:RKS_CanGag() then
			OptionsMenu:AddOption(LangTbl.Gag, function() net.Start("rks_gag") net.WriteEntity(TPlayer) net.SendToServer() end)
		end
		if Player:RKS_CanSteal() then
			OptionsMenu:AddOption(LangTbl.Inspect, function() net.Start("rks_inspect") net.WriteEntity(TPlayer) net.SendToServer() end)
		end
		OptionsMenu:Open()
		
		OptionsMenu:SetPos(ScrW()/2,ScrH()/2)
	end
end	

function SWEP:DrawHUD()
    local PlayerToRestrain = self.AttemptToRestrain
	if !IsValid(PlayerToRestrain) then return end

    local time = self.AttemptRestrainFinish - self.AttemptRestrainStart
    local curtime = CurTime() - self.AttemptRestrainStart
    local percent = math.Clamp(curtime / time, 0, 1)	
    local w = ScrW()
    local h = ScrH()
	local Nick = ""
	if self.RestrainingRagdoll then
		Nick = LangTbl.KnockedOutPlayer
	else 
		Nick = PlayerToRestrain:Nick()
	end
	
	local TPercent = math.Round(percent*100)
	local TextToDisplay = string.format(LangTbl.RestrainingText, Nick)
    draw.DrawText(TextToDisplay .. "(" .. TPercent .. "%)", "Trebuchet24", w/2, h/2, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)	
end
end