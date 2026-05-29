--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/logger/cl_defs.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:28: in main chunk
]]

mLogs.logger.defCards = mLogs.logger.defCards or {}
mLogs.logger.localState = mLogs.logger.localState or {}
mLogs.logger.localStateMutations = mLogs.logger.localStateMutations or {}

function mLogs.setDefinitionCard(Type, card)
	mLogs.logger.defCards[Type] = card
end

function mLogs.getDefinitionCard(Type)
	return mLogs.logger.defCards[Type] or false
end

function mLogs.logger.createTag(str, icon)
	return {
		icon = icon,
		str = str
	}
end

function mLogs.logger.createCard(header, desc, img, tags)
	return {
		header = header,
		desc = desc,
		img = img,
		tags = tags
	}
end

function mLogs.logger.updateLocalState()
	for k, v in pairs(mLogs.logger.localStateMutations) do
		v(mLogs.logger.localState)
	end
end

function mLogs.logger.addLocalStateMutation(mutation)
	table.insert(mLogs.logger.localStateMutations, mutation)
end

mLogs.logger.addLocalStateMutation(function(state)
	local tab = {}

	for k, v in pairs(player.GetAll()) do
		if not IsValid(v) then return end
		tab[v:SteamID()] = v
	end

	state.players = tab
end)

mLogs.logger.updateLocalState()

mLogs.setDefinitionCard("player", function(pnl, data)
	if (not data.sid) then return end
	local ply = mLogs.logger.localState.players[data.sid]
	local sid64 = util.SteamIDTo64(data.sid or "")
	local img = pnl:Add("AvatarImage")
	img:SetSteamID(sid64, 64)
	img:SetMouseInputEnabled(true)
	img:SetCursor("hand")

	img.OnMousePressed = function(s, e)
		if (e == MOUSE_LEFT) then
			gui.OpenURL("https://steamcommunity.com/profiles/" .. sid64 .. "/")
		end
	end

	local tags = {}

	if (ply) then
		table.insert(tags, mLogs.logger.createTag(mLogs.getLang("user_online"), "icon16/user_green.png"))
	else
		table.insert(tags, mLogs.logger.createTag(mLogs.getLang("user_offline"), "icon16/user_red.png"))
	end

	local defs = mLogs.logger.defInfo["player"]

	for key, info in pairs(data) do
		if (defs[key] and defs[key].icon) then
			local t = tostring(info)

			if (key == "armor" or key == "hp") then
				t = string.sub(info, 3)
			end

			table.insert(tags, mLogs.logger.createTag(defs[key].name .. ": " .. t, defs[key].icon))
		end
	end

	return mLogs.logger.createCard(data.name or "", data.sid or "", img, tags)
end)

local function createModelCard(pnl, title, desc, mdl)
	local img

	if (util.IsValidModel(mdl)) then
		img = pnl:Add("ModelImage")
		img:SetModel(mdl)
	else
		img = pnl:Add("DPanel")

		img.Paint = function(self, w, h)
			surface.SetDrawColor(color_white)
			surface.SetMaterial(mLogs.getPNG("icon16/cross.png"))
			surface.DrawTexturedRect(w * 0.5 - 8, h * 0.5 - 8, 16, 16)
		end
	end

	return mLogs.logger.createCard(title or "", desc or "", img)
end

mLogs.setDefinitionCard("vehicle", function(pnl, data)
	if (not data.veh) then return end
	local vehData = list.Get("Vehicles")[data.veh]
	if (vehData and vehData.Name and vehData.Model) then return createModelCard(pnl, vehData.Name, data.class or "", vehData.Model) end
end)

mLogs.setDefinitionCard("entity", function(pnl, data)
	if (not (data.class and data.model)) then return end

	return createModelCard(pnl, mLogs.upper(data.class == "prop_physics" and mLogs.getLogTranslation("prop") or (list.Get("SpawnableEntities")[data.class] and list.Get("SpawnableEntities")[data.class].PrintName) or mLogs.getLogTranslation("entity")), data.class == "prop_physics" and data.model or data.class, data.model)
end)

mLogs.setDefinitionCard("weapon", function(pnl, data)
	if (not data.class) then return end
	local wepData = weapons.GetStored(data.class)
	if (wepData and wepData.PrintName and wepData.WorldModel) then return createModelCard(pnl, wepData.PrintName, data.class or "", wepData.WorldModel) end
end)