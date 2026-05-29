--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/core/sh_core.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:9: in main chunk
]]

function mLogs.compress(tab)
	return util.Base64Encode(util.Compress(util.TableToJSON(tab)))
end

local b = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'

local function dec(data)
	data = string.gsub(data, '[^' .. b .. '=]', '')

	return (data:gsub('.', function(x)
		if (x == '=') then return '' end
		local r, f = '', (b:find(x) - 1)

		for i = 6, 1, -1 do
			r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and '1' or '0')
		end

		return r
	end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(x)
		if (#x ~= 8) then return '' end
		local c = 0

		for i = 1, 8 do
			c = c + (x:sub(i, i) == '1' and 2 ^ (8 - i) or 0)
		end

		return string.char(c)
	end))
end

function mLogs.decompress(str)
	return util.JSONToTable(util.Decompress(dec(str)))
end

function mLogs.upper(str)
	return (string.gsub(str, "^%l", string.upper))
end