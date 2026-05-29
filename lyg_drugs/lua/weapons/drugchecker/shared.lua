--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_drugs/lua/weapons/drugchecker/shared.lua
	trace: [C]
]]

AddCSLuaFile()

SWEP.PrintName = "Recherche drogue"
SWEP.Author = "Léo"
SWEP.Instructions = "Clique gauche pour fouiller\nClique droit pour confisquer"
SWEP.Contact = ""
SWEP.Purpose = ""

SWEP.Slot = 4
SWEP.SlotPos = 1
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = false

SWEP.WorldModel = ""

SWEP.ViewModelFOV = 62
SWEP.ViewModelFlip = false

SWEP.Spawnable = true
SWEP.Category = "[LYG] Drogue"

SWEP.Primary.Delay = 0.3
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = ""

SWEP.Secondary.Delay = 0.3
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = 0
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = ""

function SWEP:Initialize()
    self:SetHoldType("normal")
end

function SWEP:Deploy()
    if CLIENT or not IsValid(self:GetOwner()) then return true end
    self:GetOwner():DrawWorldModel(false)
    return true
end

function SWEP:Holster()
    return true
end

function SWEP:PreDrawViewModel()
    return true
end

function SWEP:PrimaryAttack()

    if CLIENT then return end 

    local owner = self:GetOwner()

    if not IsValid(owner) then return end 

    local trace = owner:GetEyeTrace()
    local target = trace.Entity

    if not target:IsPlayer() then return end
    if owner:GetPos():Distance(trace.HitPos) > 80 then return end 

    local drugs = LYGDrugs.playersDrugs
    if not drugs[target] or table.IsEmpty(drugs[target]) then 
        owner:ChatPrint("Cette personne n'a pas de drogue.")
    else
        owner:ChatPrint("Cette personne possède de la drogue.")
    end 

end 

function SWEP:SecondaryAttack()

    if CLIENT then return end 

    local owner = self:GetOwner()

    if not IsValid(owner) then return end 

    local trace = owner:GetEyeTrace()
    local target = trace.Entity

    if not target:IsPlayer() then return end
    if owner:GetPos():Distance(trace.HitPos) > 80 then return end 

    local drugs = LYGDrugs.playersDrugs

    if not drugs[target] or table.IsEmpty(drugs[target]) then 
        owner:ChatPrint("Cette personne n'a pas de drogue.")
        return
    end 

    drugs[target] = {}
    owner:ChatPrint("Drogue confisquée.")

end 
