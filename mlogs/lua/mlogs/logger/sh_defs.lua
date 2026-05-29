--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/logger/sh_defs.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:18: in main chunk
]]

local function addInfoToParser(data)
	return {"(", CLIENT and mLogs.config.colors.info, data or "", color_white, ")"}
end

local function doDefCheck(parser, def, data, tab, override)
	if (data[def] and (override or (override == nil and mLogs.isDefinitionInfoEnabled(parser, def)))) then
		table.Add(tab, addInfoToParser(data[def]))
	end
end

local parser = "player"

mLogs.setDefinitionParser(parser, function(data, forceOptions)
	local tab = {CLIENT and mLogs.config.colors.player, (data.name or ""), color_white}

	table.Add(tab, addInfoToParser(data.sid or ""))

	for _, def in pairs(mLogs.logger.defInfoQ["player"] or {}) do
		doDefCheck("player", def, data, tab, forceOptions[def])
	end

	return tab
end)

mLogs.setDefinitionInfo(parser, "steamname", "Steam Name", false, "icon16/tag_blue.png")
mLogs.setDefinitionInfo(parser, "team", "Team", true, "icon16/group.png")
mLogs.setDefinitionInfo(parser, "hp", "Health", false, "icon16/heart.png")
mLogs.setDefinitionInfo(parser, "armor", "Armor", false, "icon16/shield.png")
mLogs.setDefinitionInfo(parser, "weapon", "Weapon", false, "icon16/wrench.png")
mLogs.setDefinitionInfo(parser, "ip", "IP", false, "icon16/connect.png")
parser = "weapon"

mLogs.setDefinitionParser(parser, function(data, forceOptions)
	if not data.class then
		return {mLogs.getLogTranslation("weapon")}
	end

	local tab = {CLIENT and mLogs.config.colors.weapon, (weapons.GetStored(data.class) and weapons.GetStored(data.class).PrintName or mLogs.getLogTranslation("weapon")), color_white}

	table.Add(tab, addInfoToParser(data.class or ""))

	for _, def in pairs(mLogs.logger.defInfoQ["weapon"] or {}) do
		doDefCheck("weapon", def, data, tab, forceOptions[def])
	end

	return tab
end)

mLogs.setDefinitionInfo(parser, "model", "Model", false, "icon16/brick.png")
parser = "vehicle"

mLogs.setDefinitionParser(parser, function(data, forceOptions)
	if not data.veh then
		return {mLogs.getLogTranslation("vehicle")}
	end

	local tab = {CLIENT and mLogs.config.colors.vehicle, data.name or (list.Get("Vehicles")[data.veh] and list.Get("Vehicles")[data.veh].Name or mLogs.getLogTranslation("vehicle")), color_white}

	table.Add(tab, addInfoToParser(data.class or ""))

	for _, def in pairs(mLogs.logger.defInfoQ["vehicle"] or {}) do
		doDefCheck("vehicle", def, data, tab, forceOptions[def])
	end

	return tab
end)

mLogs.setDefinitionInfo(parser, "model", "Model", true, "icon16/brick.png")
parser = "entity"

mLogs.setDefinitionParser(parser, function(data, forceOptions)
	if not data.class then
		return {mLogs.getLogTranslation("entity")}
	end

	local tab = {CLIENT and mLogs.config.colors.entity, data.name or (data.class == "prop_physics" and mLogs.getLogTranslation("prop") or (list.Get("SpawnableEntities")[data.class] and list.Get("SpawnableEntities")[data.class].PrintName) or mLogs.getLogTranslation("entity")), color_white}

	table.Add(tab, addInfoToParser(data.class or ""))

	for _, def in pairs(mLogs.logger.defInfoQ["entity"] or {}) do
		doDefCheck("entity", def, data, tab, forceOptions[def])
	end

	return tab
end)

mLogs.setDefinitionInfo(parser, "model", "Model", true, "icon16/brick.png")

mLogs.setDefinitionParser("world", function(data)
	return {CLIENT and mLogs.config.colors.entity, mLogs.getLogTranslation("world")}
end)

mLogs.setDefinitionParser("unknown", function()
	return {mLogs.getLogTranslation("unknown_entity")}
end)

function mLogs.logger.getPlayerData(ply)
	local t = "player"
	if (not IsValid(ply) or type(ply) ~= "Player") then return mLogs.getLogTranslation("unknown_player") end

	local tab = {
		type = t,
		name = ply:Nick(),
		sid = ply:SteamID()
	}

	if mLogs.isDefinitionInfoEnabled(t, "steamname") then
		tab.steamname = ply:SteamID64()
	end

	if (mLogs.isDefinitionInfoEnabled(t, "team")) then
		local teamStr = hook.Run("mLogs_getPlayerTeam", ply)

		if (teamStr) then
			tab.team = teamStr
		elseif (gmod.GetGamemode().Folder == "gamemodes/terrortown") then
			if (not mLogs.logger.TTT_ROLES) then
				mLogs.logger.TTT_ROLES = {
					[ROLE_TRAITOR] = "Traitor",
					[ROLE_INNOCENT] = "Innocent",
					[ROLE_DETECTIVE] = "Detective"
				}
			end

			tab.team = mLogs.logger.TTT_ROLES[ply:GetRole()] or team.GetName(ply:Team())
		else
			tab.team = team.GetName(ply:Team())
		end
	end

	if (mLogs.isDefinitionInfoEnabled(t, "hp")) then
		tab.hp = "H:" .. ply:Health()
	end

	if (mLogs.isDefinitionInfoEnabled(t, "armor")) then
		tab.armor = "A:" .. ply:Armor()
	end

	if (mLogs.isDefinitionInfoEnabled(t, "weapon")) then
		tab.weapon = IsValid(ply:GetActiveWeapon()) and ply:GetActiveWeapon():GetClass()
	end

	if (mLogs.isDefinitionInfoEnabled(t, "ip")) then
		local ip = string.Split(ply:IPAddress(), ":")
		tab.ip = ip[1]
	end

	return tab
end

function mLogs.logger.getWeaponData(weapon, override)
	override = override or {}
	if (not IsValid(weapon) and not override.class) then return mLogs.getLogTranslation("weapon") end

	return {
		type = "weapon",
		class = override.class or weapon:GetClass()
	}
end

function mLogs.logger.getEntityData(ent, override)
	if (not IsValid(ent)) then return mLogs.getLogTranslation("entity") end
	override = override or {}

	return {
		type = "entity",
		name = override.name or (ent and ent:GetTable() and (ent:GetTable().PrintName or ent:GetTable().name)),
		class = override.class or ent:GetClass(),
		model = override.model or ent:GetModel()
	}
end

function mLogs.logger.getVehicleData(veh, override)
	if (not (IsValid(veh) and type(veh) == "Vehicle")) then return false end
	override = override or {}

	return {
		type = "vehicle",
		name = override.name,
		class = veh:GetClass(),
		veh = veh.GetVehicleClass and veh:GetVehicleClass()
	}
end

local poseparams = {"aim_yaw", "move_yaw", "aim_pitch"}

local function getPlayerPos(ply)
	local data = {
		pos = ply:GetPos(),
		ang = ply:GetAngles(),
		seq = ply:GetSequence(),
		cyc = ply:GetCycle(),
		mdl = ply:GetModel(),
		nme = ply:Name()
	}

	for _, param in pairs(poseparams) do
		data[param] = ply:GetPoseParameter(param)
	end

	return data
end

function mLogs.logger.getPlayerPosData(tab)
	tab = tab or {}
	local plys = {}

	for _, ply in pairs(tab) do
		if (IsValid(ply) and type(ply) == "Player") then
			table.insert(plys, getPlayerPos(ply))
		end
	end

	if (#plys == 0) then return end

	return {
		type = "position",
		pos = mLogs.compress(plys)
	}
end

function mLogs.logger.getWorld()
	return {
		type = "world"
	}
end

function mLogs.logger.getUnknown()
	return {
		type = "unknown"
	}
end