--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistichandcuffs/lua/tbfy_rhandcuffs/cl_rhandcuffs.lua
	trace: addons/realistichandcuffs/lua/autorun/sh_loadrhandcuffs.lua:22: in main chunk
]]

local PLAYER = FindMetaTable("Player")

local RHC_BoneManipulations = {
	["Cuffed"] = {
		["ValveBiped.Bip01_R_UpperArm"] = Angle(-28, 18, -21),
		["ValveBiped.Bip01_L_Hand"] = Angle(0, 0, 119),
		["ValveBiped.Bip01_L_Forearm"] = Angle(15, 20, 40),
		["ValveBiped.Bip01_L_UpperArm"] = Angle(15, 26, 0),
		["ValveBiped.Bip01_R_Forearm"] = Angle(0, 50, 0),
		["ValveBiped.Bip01_R_Hand"] = Angle(45, 34, -15),
		["ValveBiped.Bip01_L_Finger01"] = Angle(0, 50, 0),
		["ValveBiped.Bip01_R_Finger0"] = Angle(10, 2, 0),
		["ValveBiped.Bip01_R_Finger1"] = Angle(-10, 0, 0),
		["ValveBiped.Bip01_R_Finger11"] = Angle(0, -40, 0),
		["ValveBiped.Bip01_R_Finger12"] = Angle(0, -30, 0)
	},
	["HandsUp"] = {
		["ValveBiped.Bip01_R_UpperArm"] = Angle(73, 35, 128),
		["ValveBiped.Bip01_L_Hand"] = Angle(-12, 12, 90),
		["ValveBiped.Bip01_L_Forearm"] = Angle(-28, -29, 44),
		["ValveBiped.Bip01_R_Forearm"] = Angle(-22, 1, 15),
		["ValveBiped.Bip01_L_UpperArm"] = Angle(-77, -46, 4),
		["ValveBiped.Bip01_R_Hand"] = Angle(33, 39, -21),
		["ValveBiped.Bip01_L_Finger01"] = Angle(0, 30, 0),
		["ValveBiped.Bip01_L_Finger1"] = Angle(0, 45, 0),
		["ValveBiped.Bip01_L_Finger11"] = Angle(0, 45, 0),
		["ValveBiped.Bip01_L_Finger2"] = Angle(0, 45, 0),
		["ValveBiped.Bip01_L_Finger21"] = Angle(0, 45, 0),
		["ValveBiped.Bip01_L_Finger3"] = Angle(0, 45, 0),
		["ValveBiped.Bip01_L_Finger31"] = Angle(0, 45, 0),
		["ValveBiped.Bip01_R_Finger0"] = Angle(-10, 0, 0),
		["ValveBiped.Bip01_R_Finger11"] = Angle(0, 30, 0),
		["ValveBiped.Bip01_R_Finger2"] = Angle(20, 25, 0),
		["ValveBiped.Bip01_R_Finger21"] = Angle(0, 45, 0),
		["ValveBiped.Bip01_R_Finger3"] = Angle(20, 35, 0),
		["ValveBiped.Bip01_R_Finger31"] = Angle(0, 45, 0)
	}
}

net.Receive("rhc_jailed", function()
	LocalPlayer().RHC_Arrested = CurTime()
end)

net.Receive("rhc_update_jailtime", function()
	local Bool, Time, SteamID, Nick = net.ReadBool(), net.ReadFloat(), net.ReadString(), net.ReadString()

	if Bool then
		RHC_ArrestedPlayers[SteamID] = {
			ATime = Time,
			ANick = Nick
		}
	else
		RHC_ArrestedPlayers[SteamID] = false
	end
end)

net.Receive("rhc_bonemanipulate", function()
	local Player, Type, Reset = net.ReadEntity(), net.ReadString(), net.ReadBool()

	if IsValid(Player) then
		for k, v in pairs(RHC_BoneManipulations[Type]) do
			local Bone = Player:LookupBone(k)

			if Bone then
				if Reset then
					Player:ManipulateBoneAngles(Bone, Angle(0, 0, 0))
				else
					Player:ManipulateBoneAngles(Bone, v)
				end
			end
		end

		if RHandcuffsConfig.DisablePlayerShadow then
			Player:DrawShadow(false)
		end
	end
end)

surface.CreateFont("RHCHUDTEXT", {
	size = 23,
	weight = 400,
	antialias = true,
	shadow = false,
	font = "Coolvetica"
})

net.Receive("tbfy_surr", function(Player, len)
	local SurrTime = net.ReadFloat()

	if SurrTime == 0 then
		LocalPlayer().Surrendering = false
	else
		LocalPlayer().Surrendering = SurrTime
	end
end)

hook.Add("HUDPaint", "TBFY_Surr", function()
	local ST = LocalPlayer().Surrendering

	if ST then
		local W, H = ScrW(), ScrH()
		local TimeLeft = math.Round(ST - CurTime(), 1)
		draw.SimpleTextOutlined("Surrendering - " .. TimeLeft, "RHCHUDTEXT", ScrW() / 2, ScrH() / 2, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, 2, Color(0, 0, 0, 255))
	end
end)

hook.Add("HUDPaint", "rhc_arrested", function()
	local Player = LocalPlayer()
	local W, H = ScrW(), ScrH()

	if Player:RHC_IsArrested() then
		local STime = Player.RHC_Arrested or 0
		local ATime = Player:RHC_GetATime()
		local TimeLeft = math.Round(STime + ATime - CurTime())
		draw.SimpleTextOutlined("You are arrested for another: " .. TimeLeft .. " seconds.", "RHCHUDTEXT", W / 2, H / 12, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP, 1, Color(0, 0, 0, 255))
	end
end)

--Whacky way to add text without overriding the function completely
hook.Add("loadCustomDarkRPItems", "rhc_set_drawPINFO", function()
	local OldDrawPlayerInfo = PLAYER.drawPlayerInfo

	function RHC_AddInCuffs(self)
		if RHandcuffsConfig.DisplayOverheadCuffed and self:GetNWBool("rhc_cuffed", false) then
			local pos = self:EyePos()
			pos.z = pos.z + 10
			pos = pos:ToScreen()

			if not self:getDarkRPVar("wanted") then
				pos.y = pos.y - 50
			end

			draw.DrawText("Handcuffed", "RHCHUDTEXT", pos.x + 1, pos.y - 19, Color(0, 0, 0, 255), 1)
			draw.DrawText("Handcuffed", "RHCHUDTEXT", pos.x, pos.y - 20, Color(255, 255, 255, 255), 1)
		end

		OldDrawPlayerInfo(self)
	end

	PLAYER.drawPlayerInfo = RHC_AddInCuffs
end)

net.Receive("rhc_send_inspect_information", function()
	local Player, WepAmount = net.ReadEntity(), net.ReadFloat()
	local WepTbl = {}

	for i = 1, WepAmount do
		local TID = net.ReadFloat()
		local WepC = net.ReadString()

		if WepC and WepC ~= "" then
			WepTbl[TID] = WepC
		end
	end

	local InsMenu = vgui.Create("rhc_inspect_menu")
	InsMenu:SetupInfo(Player, WepTbl)

	if itemstore and RHandcuffsConfig.ItemStoreIllegalItemsEnabled then
		local ItemAmount = net.ReadFloat()
		local iItems = {}

		for i = 1, ItemAmount do
			local ID, N, M = net.ReadFloat(), net.ReadString(), net.ReadString()

			iItems[ID] = {
				Name = N,
				Model = M
			}
		end

		InsMenu:SetupItems(iItems)
	end

	LocalPlayer().LastInspect = Player
end)

surface.CreateFont("rhc_inspect_headline", {
	font = "Arial",
	size = 20,
	weight = 1000,
	antialias = true,
})

surface.CreateFont("rhc_inspect_information", {
	font = "Arial",
	size = 20,
	weight = 100,
	antialias = true,
})

surface.CreateFont("rhc_inspect_confiscate_weapon", {
	font = "Arial",
	size = 11,
	weight = 1000,
	antialias = true,
})

surface.CreateFont("rhc_inspect_stealmoney", {
	font = "Arial",
	size = 14,
	weight = 1000,
	antialias = true,
})

surface.CreateFont("rhc_inspect_weaponname", {
	font = "Arial",
	size = 14,
	weight = 100,
	antialias = true,
})

local MainPanelColor = Color(255, 255, 255, 200)
local HeaderColor = Color(50, 50, 50, 255)
local SecondPanelColor = Color(215, 215, 220, 255)
local ButtonColor = Color(50, 50, 50, 255)
local ButtonColorHovering = Color(75, 75, 75, 200)
local ButtonColorPressed = Color(150, 150, 150, 200)
local ButtonOutline = Color(0, 0, 0, 200)
local PANEL = {}

function PANEL:Init()
	self.ButtonText = ""
	self.BColor = ButtonColor
	self.Font = "rhc_inspect_headline"
	self:SetText("")
end

function PANEL:UpdateColours()
	if self:IsDown() or self.m_bSelected then
		self.BColor = ButtonColorPressed

		return
	end

	if self.Hovered and not self:GetDisabled() then
		self.BColor = ButtonColorHovering

		return
	end

	self.BColor = ButtonColor

	return
end

function PANEL:SetBText(Text)
	self.ButtonText = Text
end

function PANEL:SetBFont(Font)
	self.Font = Font
end

function PANEL:Paint(W, H)
	draw.RoundedBox(4, 0, 0, W, H, self.BColor)
	draw.SimpleText(self.ButtonText, self.Font, W / 2, H / 2, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

vgui.Register("rhc_inspect_button", PANEL, "DButton")
local PANEL = {}

function PANEL:Init()
	self.Name = ""
	self.WID = 0
	self.ConfisItem = vgui.Create("rhc_inspect_button", self)
	self.ConfisItem:SetBText("CONFISCATE")
	self.ConfisItem:SetBFont("rhc_inspect_confiscate_weapon")

	self.ConfisItem.DoClick = function()
		if not RHandcuffsConfig.DisableConfiscations then
			net.Start("rhc_confiscate_weapon")
			net.WriteEntity(LocalPlayer().LastInspect)
			net.WriteFloat(self.WID)
			net.SendToServer()
			self:Remove()
		else
			LocalPlayer():ChatPrint("Confiscation has been disabled by the server owner.")
		end
	end

	self.WModel = vgui.Create("ModelImage", self)
end

function PANEL:Paint(W, H)
	draw.SimpleText(self.Name, "rhc_inspect_weaponname", W / 2, 0, Color(0, 0, 0, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
end

function PANEL:PerformLayout(W, H)
	self.ConfisItem:SetPos(2.5, H - 20)
	self.ConfisItem:SetSize(W - 5, 15)
	self.WModel:SetPos(2.5, 10)
	self.WModel:SetSize(W - 15, W - 15)
end

function PANEL:SetInfo(Wep, ID)
	local SWEPTable = weapons.GetStored(Wep)

	if SWEPTable then
		if SWEPTable.WorldModel then
			self.WModel:SetModel(SWEPTable.WorldModel)
		else
			LocalPlayer():ChatPrint("Invalid SWEP Model for: " .. Wep)
		end

		if SWEPTable.PrintName then
			self.Name = SWEPTable.PrintName
		else
			LocalPlayer():ChatPrint("Invalid SWEP Name for: " .. Wep)
		end
	else
		LocalPlayer():ChatPrint("Invalid SWEP Table for: " .. Wep)
	end

	self.WID = ID
end

vgui.Register("rhc_weapon", PANEL)
local PANEL = {}

function PANEL:Init()
	self.Name = ""
	self.SlotID = 0
	self.ConfisItem = vgui.Create("rhc_inspect_button", self)
	self.ConfisItem:SetBText("CONFISCATE")
	self.ConfisItem:SetBFont("rhc_inspect_confiscate_weapon")

	self.ConfisItem.DoClick = function()
		if not RHandcuffsConfig.DisableConfiscations then
			net.Start("rhc_confiscate_item")
			net.WriteEntity(LocalPlayer().LastInspect)
			net.WriteFloat(self.SlotID)
			net.SendToServer()
			self:Remove()
		else
			LocalPlayer():ChatPrint("Confiscation has been disabled by the server owner.")
		end
	end

	self.WModel = vgui.Create("ModelImage", self)
end

function PANEL:Paint(W, H)
	draw.SimpleText(self.Name, "rhc_inspect_weaponname", W / 2, 0, Color(0, 0, 0, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
end

function PANEL:PerformLayout(W, H)
	self.ConfisItem:SetPos(2.5, H - 20)
	self.ConfisItem:SetSize(W - 5, 15)
	self.WModel:SetPos(2.5, 10)
	self.WModel:SetSize(W - 15, W - 15)
end

function PANEL:SetItemInfo(ID, Name, model)
	if model then
		self.WModel:SetModel(model)
	end

	self.Name = Name
	self.SlotID = ID
end

vgui.Register("rhc_item", PANEL)
local PANEL = {}

function PANEL:Init()
	self:ShowCloseButton(false)
	self:SetTitle("")
	self:MakePopup()
	self.Name = "INVALID"
	self.Job = "INVALID"
	self.SteamID = "INVALID"
	self.Wallet = 0
	self.WepItems = {}
	self.iItems = {}
	self.TopDPanel = vgui.Create("DPanel", self)

	self.TopDPanel.Paint = function(selfp, W, H)
		draw.RoundedBoxEx(8, 0, 0, W, H, HeaderColor, true, true, false, false)
		draw.SimpleText("Inspecting: " .. self.Name, "rhc_inspect_headline", W / 2, H / 2, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	self.InfoDPanel = vgui.Create("DPanel", self)

	self.InfoDPanel.Paint = function(selfp, W, H)
		draw.RoundedBoxEx(8, 0, 0, W, H, SecondPanelColor, false, false, true, true)
		local TW, TH = surface.GetTextSize("Name: ")
		draw.SimpleText("Name:", "rhc_inspect_headline", 5, 10, Color(0, 0, 0, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText(self.Name, "rhc_inspect_information", 5 + TW, 10, Color(0, 0, 0, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		TW, TH = surface.GetTextSize("SteamID: ")
		draw.SimpleText("SteamID:", "rhc_inspect_headline", 5, 25, Color(0, 0, 0, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText(self.SteamID, "rhc_inspect_information", 5 + TW, 25, Color(0, 0, 0, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		TW, TH = surface.GetTextSize("Job: ")
		draw.SimpleText("Job:", "rhc_inspect_headline", 5, 40, Color(0, 0, 0, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText(self.Job, "rhc_inspect_information", 5 + TW, 40, Color(0, 0, 0, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		TW, TH = surface.GetTextSize("Wallet: ")
		draw.SimpleText("Wallet:", "rhc_inspect_headline", 5, 55, Color(0, 0, 0, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText(self.Wallet, "rhc_inspect_information", 5 + TW, 55, Color(0, 0, 0, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	self.WeaponHeader = vgui.Create("DPanel", self)

	self.WeaponHeader.Paint = function(selfp, W, H)
		draw.RoundedBoxEx(8, 0, 0, W, H, HeaderColor, true, true, false, false)
		draw.SimpleText("illegal Weapons", "rhc_inspect_headline", W / 2, H / 2, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	self.WeaponList = vgui.Create("DScrollPanel", self)

	self.WeaponList.Paint = function(selfp, W, H)
		draw.RoundedBoxEx(4, 0, 0, W - 15, H, SecondPanelColor, false, false, true, true)
	end

	self.WeaponList.VBar.Paint = function() end
	self.WeaponList.VBar.btnUp.Paint = function() end
	self.WeaponList.VBar.btnDown.Paint = function() end
	self.WeaponList.VBar.btnGrip.Paint = function() end

	if itemstore and RHandcuffsConfig.ItemStoreIllegalItemsEnabled then
		self.ItemHeader = vgui.Create("DPanel", self)

		self.ItemHeader.Paint = function(selfp, W, H)
			draw.RoundedBoxEx(8, 0, 0, W, H, HeaderColor, true, true, false, false)
			draw.SimpleText("illegal Items", "rhc_inspect_headline", W / 2, H / 2, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		self.ItemList = vgui.Create("DScrollPanel", self)

		self.ItemList.Paint = function(selfp, W, H)
			draw.RoundedBoxEx(4, 0, 0, W - 15, H, SecondPanelColor, false, false, true, true)
		end

		self.ItemList.VBar.Paint = function() end
		self.ItemList.VBar.btnUp.Paint = function() end
		self.ItemList.VBar.btnDown.Paint = function() end
		self.ItemList.VBar.btnGrip.Paint = function() end
	end

	self.CloseButton = vgui.Create("rhc_inspect_button", self)
	self.CloseButton:SetBText("X")

	self.CloseButton.DoClick = function()
		self:Remove()
	end
end

function PANEL:SetupItems(Items)
	for k, v in pairs(Items) do
		local Item = vgui.Create("rhc_item", self.ItemList)
		Item:SetItemInfo(k, v.Name, v.Model)
		self.iItems[k] = Item
	end
end

function PANEL:SetupInfo(Player, WepTbl)
	self.Name = Player:Nick()
	self.Job = Player:getDarkRPVar("job")
	self.SteamID = Player:SteamID()
	self.Wallet = DarkRP.formatMoney(Player:getDarkRPVar("money"))
	local jobTable = {}

	if DarkRP then
		jobTable = Player:getJobTable()
	end

	for k, v in pairs(WepTbl) do
		if not RHandcuffsConfig.BlackListedWeapons[v] then
			if RHandcuffsConfig.AllowConfiscatingJobWeapons or (jobTable.weapons and not table.HasValue(jobTable.weapons, v)) then
				local Wep = vgui.Create("rhc_weapon", self.WeaponList)
				Wep:SetInfo(v, k)
				self.WepItems[k] = Wep
			end
		end
	end
end

local TopH = 25
local InfoH = 75
local WeaponListH = 180
local ItemListH = 180

function PANEL:Paint(W, H)
	draw.RoundedBoxEx(8, 0, TopH, W, H - TopH, MainPanelColor, false, false, true, true)
end

local WepsPerLine = 4
local Width, Height, Padding = 300, 330, 5

function PANEL:PerformLayout()
	local Height = TopH * 2 + InfoH + WeaponListH

	if itemstore and RHandcuffsConfig.ItemStoreIllegalItemsEnabled then
		Height = Height + ItemListH + TopH
	end

	self:SetPos(ScrW() / 2 - Width / 2, ScrH() / 2 - Height / 2)
	self:SetSize(Width, Height)
	self.TopDPanel:SetPos(0, 0)
	self.TopDPanel:SetSize(Width, TopH)
	self.InfoDPanel:SetPos(Padding, TopH + Padding)
	self.InfoDPanel:SetSize(Width - Padding * 2, InfoH - Padding * 2)
	self.WeaponHeader:SetPos(Padding, TopH + InfoH)
	self.WeaponHeader:SetSize(Width - Padding * 2, TopH)
	self.WeaponList:SetPos(Padding, TopH * 2 + InfoH)
	self.WeaponList:SetSize(Width + Padding, WeaponListH - Padding)
	local WAvailable = self.WeaponList:GetWide() - 15
	local WepWSize = WAvailable / WepsPerLine
	local NumSlots = 0
	local CRow = 0

	for k, v in pairs(self.WepItems) do
		if IsValid(v) then
			if NumSlots >= WepsPerLine then
				NumSlots = 0
				CRow = CRow + 1
			end

			v:SetPos(WepWSize * (NumSlots), CRow * (WepWSize + 15))
			v:SetSize(WepWSize, WepWSize + 15)
			NumSlots = NumSlots + 1
		end
	end

	if itemstore and RHandcuffsConfig.ItemStoreIllegalItemsEnabled then
		self.ItemHeader:SetPos(Padding, TopH * 2 + InfoH + WeaponListH)
		self.ItemHeader:SetSize(Width - Padding * 2, TopH)
		self.ItemList:SetPos(Padding, TopH * 3 + InfoH + ItemListH)
		self.ItemList:SetSize(Width + Padding, ItemListH - Padding)
		local NumSlots = 0
		local CRow = 0

		for k, v in pairs(self.iItems) do
			if IsValid(v) then
				if NumSlots >= WepsPerLine then
					NumSlots = 0
					CRow = CRow + 1
				end

				v:SetPos(WepWSize * (NumSlots), CRow * (WepWSize + 15))
				v:SetSize(WepWSize, WepWSize + 15)
				NumSlots = NumSlots + 1
			end
		end
	end

	self.CloseButton:SetPos(Width - TopH, TopH / 2 - 9)
	self.CloseButton:SetSize(20, 20)
end

vgui.Register("rhc_inspect_menu", PANEL, "DFrame")

hook.Add("tbfy_InitSetup", "RHC_InitSetup", function()
	local CatName = "Realistic Handcuffs"
	TBFY_SH:SetupCategory(CatName)
	local NPCData = RHandcuffsConfig.NPCData
	TBFY_SH:SetupEntity(CatName, "Bailer", "npc_bailer", NPCData["npc_bailer"].Model)
	TBFY_SH:SetupEntity(CatName, "Jailer", "npc_jailer", NPCData["npc_jailer"].Model)

	TBFY_SH:SetupCustomFunctionL(CatName, "npc_jailer", function(SWEP)
		if SWEP.CurStage == 1 then
			if IsValid(SWEP.GhostEnt) then
				SWEP.CurStage = 2
				net.Start("tbfy_spawn_entity")
				net.WriteString(SWEP.CurEnt)
				net.WriteVector(SWEP.GhostEnt:GetPos())
				net.WriteAngle(SWEP.GhostEnt:GetAngles())
				net.SendToServer()
			end
		elseif SWEP.CurStage == 2 then
			local PTrace = LocalPlayer():GetEyeTrace()
			net.Start("RHC_add_npc_jailpos")
			net.WriteVector(PTrace.HitPos)
			net.SendToServer()
		elseif SWEP.CurStage == 3 then
			local PTrace = LocalPlayer():GetEyeTrace()
			net.Start("RHC_add_npc_unjailpos")
			net.WriteVector(PTrace.HitPos)
			net.SendToServer()
		end
	end)

	TBFY_SH:SetupCustomFunctionR(CatName, "npc_jailer", function(SWEP)
		if SWEP.CurStage == 2 then
			SWEP.CurStage = 3
		elseif SWEP.CurStage == 3 then
			SWEP.CurStage = 1
		end
	end)

	TBFY_SH:SetupCustomFunctionDraw(CatName, "npc_jailer", function(SWEP)
		if SWEP.CurStage == 2 then
			draw.SimpleTextOutlined("Left Click: Set jail position for NPC (Where you are aiming)", "Trebuchet24", ScrW() / 2, 5, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP, 2, Color(0, 0, 0, 255))
			draw.SimpleTextOutlined("Right Click: Finish setting jail positions", "Trebuchet24", ScrW() / 2, 30, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP, 2, Color(0, 0, 0, 255))
		elseif SWEP.CurStage == 3 then
			draw.SimpleTextOutlined("Left Click: Set unjail position for NPC (Where you are aiming)", "Trebuchet24", ScrW() / 2, 5, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP, 2, Color(0, 0, 0, 255))
			draw.SimpleTextOutlined("Right Click: Finish setting unjail positions", "Trebuchet24", ScrW() / 2, 30, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP, 2, Color(0, 0, 0, 255))
		end
	end)

	TBFY_SH:SetupCMDButton(CatName, "Save NPCs", "save_rhc_npcs")
	TBFY_SH:SetupCMDButton(CatName, "Add Jail Position", "add_rhc_jaillocation")
	TBFY_SH:SetupCMDButton(CatName, "Remove All Jail Positions", "remove_rhc_jaillocations")
	TBFY_SH:SetupCMDButton(CatName, "Add Unjail Position", "add_rhc_unjaillocation")
	TBFY_SH:SetupCMDButton(CatName, "Remove All Unjail Positions", "remove_rhc_unjaillocations")
end)