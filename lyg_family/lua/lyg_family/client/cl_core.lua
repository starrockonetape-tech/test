--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_family/lua/lyg_family/client/cl_core.lua
	trace: addons/lyg_family/lua/autorun/loader_lyg_family.lua:9: in function 'ClientFile'
	addons/lyg_family/lua/autorun/loader_lyg_family.lua:34: in main chunk
]]

function LYGFM.getFamilyId(ply)
    if not IsValid(ply) then return nil end
    local familyId = ply:GetEPLibNWVar("LYG:Family", nil)
    return familyId
end

LYGFM.FamilyLevels = LYGFM.FamilyLevels or {}

net.Receive("LYGFM:SyncLevel", function()
    local fid = net.ReadString()
    local lvl = net.ReadUInt(4)
    LYGFM.FamilyLevels[fid] = lvl
end)

function LYGFM.GetCachedLevel(familyId)
    return LYGFM.FamilyLevels[familyId] or 1
end


LYGFM._families_cache = LYGFM._families_cache or {
    data = nil,
    expires = 0,
    fetching = false,
    queue = {}
}
local FAMILY_CACHE_TTL = 60

function LYGFM.fetchFamilies(callback, skipCache)
    local now = os.time()
    local cache = LYGFM._families_cache

    if not skipCache and cache.data and now < cache.expires then
        if callback then callback(cache.data, nil) end
        return
    end

    if cache.fetching then
        if callback then table.insert(cache.queue, callback) end
        return
    end

    cache.fetching = true
    if callback then table.insert(cache.queue, callback) end

    http.Fetch("https://liveyourgame.link/api/familles/data.php",
        function(body, len, headers, code)
            local ok, tbl = pcall(util.JSONToTable, body)
            if not ok or not tbl then
                local err = "invalid json"
                for _, cb in ipairs(cache.queue) do
                    if cb then cb(nil, err) end
                end
                cache.queue = {}
                cache.fetching = false
                return
            end

            cache.data = tbl
            cache.expires = os.time() + FAMILY_CACHE_TTL
            cache.fetching = false

            for _, cb in ipairs(cache.queue) do
                if cb then cb(tbl, nil) end
            end
            cache.queue = {}
        end,
        function(err)
            for _, cb in ipairs(cache.queue) do
                if cb then cb(nil, err) end
            end
            cache.queue = {}
            cache.fetching = false
        end
    )
end

function LYGFM.getFamilyDataById(id, callback, skipCache)

    LYGFM.fetchFamilies(function(data, err)
        if not data then
            if callback then callback(nil, err or "failed to fetch families") end
            return
        end

        local families = data.families or data
        
        for i, fam in ipairs(families) do
            if tostring(fam.id) == tostring(id) then
                if callback then callback(fam, nil) end
                return
            end
        end

        if callback then callback(nil, "family not found") end
    end, skipCache)
end

function LYGFM.getAllLogsByFamilyId(familyId, callback)
    if not familyId then
        if callback then callback(nil, "no family id") end
        return
    end

    http.Fetch("https://liveyourgame.link/api/familles/logs.php?id=" .. tostring(familyId),
        function(body, len, headers, code)
            local ok, tbl = pcall(util.JSONToTable, body)
            if not ok or not tbl or not tbl.logs then
                if callback then callback(nil, "invalid json or no logs") end
                return
            end
            if callback then callback(tbl.logs, nil) end
        end,
        function(err)
            if callback then callback(nil, err or "http error") end
        end
    )
end

function LYGFM.ShowNotification(title, message, color)
    local notification = vgui.Create("DPanel")
    notification:SetSize(ss(300), ss(80))
    notification:SetPos(ScrW() - ss(320), ss(50))
    notification.Paint = function(s, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, Color(36, 36, 40, 240))
        draw.RoundedBox(ss(8), 0, 0, ss(4), h, color)
    end

    local titleLabel = vgui.Create("DLabel", notification)
    titleLabel:SetPos(ss(15), ss(10))
    titleLabel:SetSize(ss(270), ss(20))
    titleLabel:SetText(title)
    titleLabel:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    titleLabel:SetTextColor(Color(240, 240, 240))

    local messageLabel = vgui.Create("DLabel", notification)
    messageLabel:SetPos(ss(15), ss(35))
    messageLabel:SetSize(ss(270), ss(35))
    messageLabel:SetText(message)
    messageLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
    messageLabel:SetTextColor(Color(180, 180, 180))
    messageLabel:SetWrap(true)

    notification:SetAlpha(0)
    notification:AlphaTo(255, 0.3)

    timer.Simple(4, function()
        if IsValid(notification) then
            notification:AlphaTo(0, 0.3, 0, function()
                notification:Remove()
            end)
        end
    end)
end