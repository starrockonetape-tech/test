--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/permissions/sh_permissions.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:12: in main chunk
]]

mLogs.permissions = mLogs.permissions or {}

mLogs.permissions.targets = mLogs.permissions.targets or {
	groups = {},
	steamids = {},
	teams = {}
}

mLogs.permissions.conversions = mLogs.permissions.conversions or {}

mLogs.permissions.defaultPermissions = {
	["__menu"] = true,
	["p_player_ip"] = true
}

function mLogs.permissions.addTarget(key, format)
	mLogs.permissions.targets[key] = {
		key = key,
		format = format,
		children = {}
	}
end

mLogs.permissions.addTarget("groups", "Group: %s")
mLogs.permissions.addTarget("steamids", "SteamID: %s")
mLogs.permissions.addTarget("teams", "Team: %s")

function mLogs.permissions.addGroup(group, perm)
	mLogs.permissions.targets.groups.children[group] = mLogs.permissions.targets.groups.children[group] or {
		name = group,
		tag = group,
		perm = perm,
		disallowed = mLogs.permissions.defaultPermissions
	}
end

function mLogs.permissions.addTeam(name, _team)
	_team = tostring(_team)

	mLogs.permissions.targets.teams.children[_team] = mLogs.permissions.targets.teams.children[_team] or {
		name = name,
		tag = _team,
		perm = true,
		disallowed = mLogs.permissions.defaultPermissions
	}
end

function mLogs.permissions.addSteamID(steamid)
	mLogs.permissions.targets.steamids.children[steamid] = mLogs.permissions.targets.steamids.children[steamid] or {
		name = steamid,
		tag = steamid,
		disallowed = mLogs.permissions.defaultPermissions
	}
end

function mLogs.permissions.generateConversions()
	if (#mLogs.permissions.conversions > 1) then return end
	mLogs.permissions.conversions["__menu"] = "** mLogs Access **"

	for category, data in pairs((CLIENT and mLogs.categories or mLogs.getCategories()) or {}) do
		if (category == "logs") then continue end

		for _, hookData in pairs(data.hooks) do
			mLogs.permissions.conversions[category .. "_" .. hookData.tag] = data.name .. ": " .. hookData.name
		end
	end

	for _type, data in pairs(mLogs.logger.defInfo) do
		for key, formatData in pairs(data) do
			mLogs.permissions.conversions["p_" .. _type .. "_" .. key] = "Format: " .. mLogs.upper(_type) .. " " .. (formatData.name or "")
		end
	end
end

timer.Simple(0.1, function()
	for group, _ in pairs(CAMI.GetUsergroups()) do
		mLogs.permissions.addGroup(group, true)
	end

	for idx, teamData in pairs(team.GetAllTeams()) do
		mLogs.permissions.addTeam(teamData.Name or "", idx)
	end
end)

function mLogs.permissions.isRoot(ply)
	return mLogs.config.root[ply:SteamID()]
end

function mLogs.permissions.isPermDisabled(ply, perm)
	local group, sid, _team = ply:GetUserGroup(), ply:SteamID(), tostring(ply:Team())
	if (not (group and sid and _team)) then return true end
	local d = {}

	if (mLogs.permissions.targets["steamids"].children[sid]) then
		d[1] = tobool(mLogs.permissions.targets["steamids"].children[sid].disallowed["__menu"]) or tobool(mLogs.permissions.targets["steamids"].children[sid].disallowed[perm])
	end

	if (mLogs.permissions.targets["teams"].children[_team]) then
		d[2] = tobool(mLogs.permissions.targets["teams"].children[_team].disallowed["__menu"]) or tobool(mLogs.permissions.targets["teams"].children[_team].disallowed[perm])
	end

	if (mLogs.permissions.targets["groups"].children[group]) then
		d[3] = tobool(mLogs.permissions.targets["groups"].children[group].disallowed["__menu"]) or tobool(mLogs.permissions.targets["groups"].children[group].disallowed[perm])
	end

	if ((d[3] ~= nil and d[3] == false)) then
		return false
	elseif ((d[2] ~= nil and d[2] == false)) then
		return false
	elseif ((d[1] ~= nil and d[1] == false)) then
		return false
	else
		return true
	end
end

function mLogs.permissions.canViewMenu(ply)
	return mLogs.permissions.isRoot(ply) or not mLogs.permissions.isPermDisabled(ply, "__menu")
end

hook.Add("mLogs_canOpenMenu", "mLogs_viewCheck", function(ply)
	if (not mLogs.permissions.canViewMenu(ply)) then return false end
end)

function mLogs.permissions.canViewCategoryTag(ply, c_tag, h_tag)
	return mLogs.permissions.isRoot(ply) or not mLogs.permissions.isPermDisabled(ply, c_tag .. "_" .. h_tag)
end

function mLogs.permissions.canViewInfoTag(ply, _type, key)
	return mLogs.permissions.isRoot(ply) or not mLogs.permissions.isPermDisabled(ply, "p_" .. _type .. "_" .. key)
end
