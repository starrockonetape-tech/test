--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_f4/lua/ep_f4/modules/cmd/cl_panel.lua
	trace: addons/lyg_f4/lua/autorun/load_ep_f4___.lua:7: in function 'ClientFile'
	addons/lyg_f4/lua/autorun/load_ep_f4___.lua:37: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Run'
	addons/lyg_load/lua/lyg_load/client/cl_load.lua:464: in function 'func'
	lua/includes/extensions/net.lua:34: in function <lua/includes/extensions/net.lua:19>
]]

local function IsGendarme(ply)
    return IsValid(ply) and ply:IsPlayer() and DarkRP and ply.isCP and ply:isCP()
end

function EPF4.FrameCmd()
	return function(parent)
		local contentArea = vgui.Create("DPanel", parent)
		contentArea:Dock(FILL)
		contentArea.Paint = function(self, w, h)
			-- draw.SimpleText("Menu des Commandes", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(10), ss(9), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			-- draw.SimpleText("Utilisez les commandes disponibles ci-dessous", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(10), ss(29), Color(170,170,170), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end

		local scrollPanel = vgui.Create("DScrollPanel", contentArea)
		scrollPanel:Dock(FILL)
		scrollPanel:DockMargin(0, ss(60), 0, ss(20))

		local gridLayout = vgui.Create("DIconLayout", scrollPanel)
		gridLayout:Dock(FILL)
		gridLayout:SetSpaceX(ss(15))
		gridLayout:SetSpaceY(ss(10))
		gridLayout:SetBorder(ss(5))

		local function CreateCustomInput(title, description, onConfirm)
			local frame = vgui.Create("DFrame")
			frame:SetTitle("")
			frame:SetSize(ss(350), ss(150))
			frame:Center()
			frame:ShowCloseButton()
			frame:MakePopup()
			frame.Paint = function(self, w, h)
				draw.RoundedBox(ss(6), 0, 0, w, h, Color(73, 73, 73))
				draw.RoundedBox(ss(6), ss(1), ss(1), w - ss(2), h - ss(2), Color(31, 31, 31, 204))
				draw.SimpleText(title, EPLIB.Fonts.Get(7.5), ss(10), ss(15), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				draw.SimpleText(description, EPLIB.Fonts.Get(6.5), w / 2, h / 3, Color(165,165,165), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
			EPLIB.Materials.Get("GiftPatern")
			local buttonClose = vgui.Create("DButton", frame)
			buttonClose:SetSize(ss(20), ss(20))
			buttonClose:SetPos(frame:GetWide() - ss(25), ss(5))

			buttonClose:SetText("")
			buttonClose.Paint = function(self, w, h)
				draw.RoundedBox(ss(4), 0, 0, w, h, EPLIB.Colors.Get("orange"))
				draw.SimpleText("X", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
			buttonClose.DoClick = function()
				frame:Remove()
			end

			local textEntry = vgui.Create("DTextEntry", frame)
			textEntry:Dock(TOP)
			textEntry:DockMargin(ss(10), ss(50), ss(10), ss(10))

			local confirmButton = vgui.Create("DButton", frame)
			confirmButton:Dock(BOTTOM)
			confirmButton:DockMargin(ss(10), ss(10), ss(10), ss(10))
			confirmButton:SetText("")
			confirmButton.Paint = function(self, w, h)
				draw.RoundedBox(ss(6), 0, 0, w, h, Color(112, 112, 112))
				draw.RoundedBox(ss(6), ss(1), ss(1), w - ss(2), h - ss(2), Color(31, 31, 31, 105))
				draw.SimpleText("Utiliser", EPLIB.Fonts.Get(6.5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
			confirmButton.DoClick = function()
				local inputText = textEntry:GetValue()
				if inputText ~= "" then
					onConfirm(inputText)
					frame:Close()
				else
					notification.AddLegacy("Veuillez entrer une valeur.", NOTIFY_ERROR, 2)
				end
			end
		end

		local categories = {
			{
				name = "Général",
				icon = "icon16/user.png",
				condition = function() return true end,
				commands = {
					{
						name = "Drop Argent",
						description = "Déposer de l'argent au sol.",
						action = function()
							CreateCustomInput(
								"Déposer de l'argent",
								"Combien d'argent voulez-vous déposer ?",
								function(amount)
									RunConsoleCommand("say", "/dropmoney " .. tonumber(amount))
								end
							)
						end
					},
					{
						name = "Changer de Nom",
						description = "Changer votre nom de joueur.",
						action = function()
							CreateCustomInput(
								"Changer de Nom",
								"Entrez votre nouveau nom :",
								function(newName)
									RunConsoleCommand("say", "/rpname " .. newName)
								end
							)
						end
					},
					{
						name = "Déposer un item",
						description = "Déposer l'item que vous avez en main.",
						action = function()
							RunConsoleCommand("say", "/drop")
						end
					},
					{
						name = "Changer de skin",
						description = "Ici vous pouvez changer de skin de personnage.",
						action = function()
							RunConsoleCommand("LYG_BodyGroup")
						end
					},
					{
						name = "License d'arme",
						description = "Demander une license d'arme.",
						action = function()
							RunConsoleCommand("say", "/requestlicense")
						end
					}
				}
			},
			{
				name = "Gendarmerie",
				icon = "icon16/shield.png",
				condition = function()
					if not IsGendarme(LocalPlayer()) then
						return false
					end
					return true
				end,
				commands = {
					{
						name = "Ouvrir Patrouille",
						description = "Ouvrir le menu de patrouille.",
						action = function()
							RunConsoleCommand("lyg_gm_openPatrouille")
						end
					},
					{
						name = "Carte Patrouille",
						description = "Ouvrir la carte de patrouille.",
						action = function()
							RunConsoleCommand("lyg_gm_openPatrolMap")
						end
					}
				}
			}
		}

		for _, category in ipairs(categories) do
			if category.condition() then
				local categoryHeader = gridLayout:Add("DPanel")
				categoryHeader:SetSize(ss(880), ss(40))
				categoryHeader.Paint = function(self, w, h)
					draw.RoundedBox(ss(6), 0, 0, w, h, Color(36, 36, 36))
					draw.SimpleText(category.name, EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(15), h / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				end

				for _, cmd in ipairs(category.commands) do
			local commandCard = gridLayout:Add("DPanel")
			commandCard:SetSize(ss(430), ss(60))
			commandCard.Paint = function(self, w, h)
				draw.RoundedBox(ss(6), 0, 0, w, h, Color(73, 73, 73))
				draw.RoundedBox(ss(6), ss(1), ss(1), w - ss(2), h - ss(2), Color(31, 31, 31, 204))
				draw.SimpleText(cmd.name, EPLIB.Fonts.Get(6.5), ss(10), ss(20), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				draw.SimpleText(cmd.description, EPLIB.Fonts.Get(5.5), ss(10), ss(40), Color(150, 150, 150), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			end

			local actionButton = vgui.Create("DButton", commandCard)
			actionButton:SetSize(ss(80), ss(30))
			actionButton:SetPos(ss(340), ss(15))
			actionButton:SetText("")
			actionButton:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
			actionButton.Paint = function(self, w, h)
				draw.RoundedBox(ss(6), 0, 0, w, h, Color(112, 112, 112))
				draw.RoundedBox(ss(6), ss(1), ss(1), w - ss(2), h - ss(2), Color(31, 31, 31, 105))
				draw.SimpleText("Utiliser", EPLIB.Fonts.Get(6.5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end

			actionButton.DoClick = cmd.action
				end
			end
		end
	end
end
