--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/cl_core.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:35: in main chunk
]]

LYGLIB = LYGLIB or {}

LYGLIB.Cache = LYGLIB.Cache or {}

EPF4 = EPF4 or {}
EPF4.playernumber = "0"

local updateInterval = 60

function LYGLIB.GetPlayerCount(callback)
    local cache = LYGLIB.Cache["player_count"]

    if cache and cache.time and (os.time() - cache.time) < updateInterval then
        if callback then
            callback(cache.value)
        end

        return cache.value
    end

    EPLIB.Api.Get(
        "https://glist.fr/api/apiLYG.php?id=1",

        function(body)
            local data = util.JSONToTable(body)

            if data and data[1] and data[1].players then
                local players = tostring(data[1].players)

                if players ~= "0" then
                    LYGLIB.Cache["player_count"] = {
                        value = players,
                        time = os.time()
                    }
                end
            end

            local finalValue = LYGLIB.Cache["player_count"]
                and LYGLIB.Cache["player_count"].value
                or "0"

            EPF4.playernumber = finalValue

            if callback then
                callback(finalValue)
            end
        end,

        function(error)
            print("[LYGLIB] Failed to fetch player count: " .. error)

            local finalValue = LYGLIB.Cache["player_count"]
                and LYGLIB.Cache["player_count"].value
                or "0"

            EPF4.playernumber = finalValue

            if callback then
                callback(finalValue)
            end
        end
    )

    return cache and cache.value or "0"
end
