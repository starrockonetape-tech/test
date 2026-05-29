--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_adminstick/lua/weapons/adminstick/shared.lua
	trace: [C]
]]

AddCSLuaFile()

if SERVER then
	include("sv_init.lua")
end

SWEP.PrintName = "Admin Stick"
SWEP.Author = "DJTB & Evan Pole"
SWEP.Instructions = ""
SWEP.Slot = 0
SWEP.SlotPos = 4

SWEP.Spawnable = true

SWEP.ViewModel = "models/jimmytxi/lpdrp/models/c_poele.mdl"
SWEP.WorldModel = "models/jimmytxi/lpdrp/models/w_poele.mdl"
SWEP.ViewModelFOV = 65
SWEP.DrawAmmo = false

SWEP.UseHands = true
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "none"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = true
SWEP.Secondary.Ammo = "none"

function SWEP:Initialize()
	self:SetHoldType("grenade")



	if CLIENT then return end
	self:SetLagCompensated(true)
end

local swing = Sound("WeaponFrag.Roll")

function SWEP:PrimaryAttack()
	self:SetNextPrimaryFire(CurTime() + 1)

	local sequence = self.Owner:GetViewModel():LookupSequence("Punch")
	self.Owner:GetViewModel():SendViewModelMatchingSequence(sequence)
	self.Owner:GetViewModel():SetPlaybackRate(2) -- Double the animation speed

	local ply = self:GetOwner()
	ply:SetAnimation(PLAYER_ATTACK1)

	-- local vm = ply:GetViewModel()
	-- vm:SendViewModelMatchingSequence(vm:SelectWeightedSequence(ACT_VM_MISSCENTER))

	self:EmitSound(swing)

	if CLIENT then return end

	self:Execute(ply)

end

function SWEP:SecondaryAttack()
	if SERVER then return end

	self:OpenMenu()

	self:SetNextSecondaryFire(CurTime() + 1)

	return true
end

function SWEP:OnDrop() end

function SWEP:Deploy()
	self:SetNextPrimaryFire(CurTime() + .5)
	local sequence = self.Owner:GetViewModel():LookupSequence("deploy_idle")
	self.Owner:GetViewModel():SendViewModelMatchingSequence(sequence)
	return true
end


function SWEP:Reload()
	local sequence = self.Owner:GetViewModel():LookupSequence("Flex")
	self.Owner:GetViewModel():SendViewModelMatchingSequence(sequence)
	return true
end

function SWEP:Holster()
	return true
end

function SWEP:OnRemove()
	return true
end

if not CLIENT then return end

local mode = CreateClientConVar("adminstick_mode", "heal", true, true)

local actions = {
	{"warns", "Casier", "shield_go"},
	{"return", "Return", "arrow_undo"},
	{"door_open", "Open door", "door_open"},
	{"door_close", "Close door", "door"},
	{"heal", "Soigner/Rep", "heart"},
	{"armor", "Armure", "shield"},
	{"freeze", "Freeze", "controller_delete"},
	{"menu", "Menu Staff", "book"},
	{"logs", "Menu Logs", "script"},
	{"removecar", "Sup Voiture", "car"}
}

local opened = false

function SWEP:OpenMenu()
	if opened then return end
	opened = true

	local frame = vgui.Create("DFrame")
	frame:SetTitle("")
	frame:SetSize(280, 300)
	frame:Center()
	frame:MakePopup()
	frame:SetDraggable(false)
	frame:ShowCloseButton(false)
	frame.OnClose = function()
		opened = false
	end
	frame.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(30, 30, 30, 200))
		draw.SimpleText("Admin Stick", EPLIB.Fonts.Get(6), w / 2, 10, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
	end

	local list = vgui.Create("DIconLayout", frame)
	list:Dock(FILL)
	list:SetSpaceY(8)
	list:SetSpaceX(8)
	list:DockMargin(10, 10, 10, 10)

	for i = 1, #actions do
		local btn = list:Add("DButton")
		btn:SetSize(120, 40)
		btn:SetText("")
		btn:SetIcon("icon16/" .. actions[i][3] .. ".png")
		btn.DoClick = function()
			mode:SetString(actions[i][1])
			frame:Close()
		end
		btn.Paint = function(self, w, h)
			draw.RoundedBox(4, 0, 0, w, h, Color(50, 50, 50, 200))
			draw.SimpleText(actions[i][2], EPLIB.Fonts.Get(5), 35, h / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
	end
end
