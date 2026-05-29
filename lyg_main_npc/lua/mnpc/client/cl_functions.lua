--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_main_npc/lua/mnpc/client/cl_functions.lua
	trace: addons/lyg_main_npc/lua/autorun/main_npc_loader.lua:31: in function 'recursiveLoad'
	addons/lyg_main_npc/lua/autorun/main_npc_loader.lua:41: in function 'recursiveLoad'
	addons/lyg_main_npc/lua/autorun/main_npc_loader.lua:47: in main chunk
]]

function MNPC:RX(x) return ScrW() / (1920/x) end 
function MNPC:RY(y) return ScrH() / (1080/y) end

function MNPC:OpenMenu()

	self:CloseCurrentMenu()

	local pnl = vgui.Create("MNPC:Menu")
	self.currentMenu = pnl 
	pnl:SetSize(MNPC:RX(385), MNPC:RY(360))
	pnl:Center()
	pnl:MakePopup()
	pnl:SetBackgroundColor(Color(29, 29, 29, 113))
	pnl:SetHeadColor(Color(255, 138, 8))
	pnl:SetButtonsColor(Color(255, 138, 8))
	pnl:SetHoveredButtonsColor(Color(0, 0, 0, 50))
	pnl:SetButtons(
	{
		{
			name = "Caisses",
			doClick = function()
				LocalPlayer():ConCommand("voidcases")
			end
		},
		{
			name = "Règles",
			doClick = function()
				gui.OpenURL("https://lyg.fr")
			end
		},
		{
			name = "Discord",
			doClick = function()
				gui.OpenURL("https://discord.gg/lyg")
			end
		},
		{
			name = "Fermer",
			color = color_red,
			doClick = function()
				pnl:Remove()
			end
		},
	})

end 

function MNPC:CloseCurrentMenu()

	if IsValid(self.currentMenu) then 

		self.currentMenu:Remove()

	end 

end 