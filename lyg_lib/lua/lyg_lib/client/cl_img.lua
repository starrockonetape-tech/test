--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/cl_img.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:34: in main chunk
]]

local LYGMaterials = {}
LYGMaterials.Cache = {}
LYGMaterials.Loading = {}
LYGMaterials.NextTry = {}
LYGMaterials.API = "https://static.lyg.fr/materials/upload/api.php"
LYGMaterials.AddonName = "lyg_upload"
LYGMaterials.Path = "eplib/addons/" .. LYGMaterials.AddonName .. "/"

if not file.Exists(LYGMaterials.Path, "DATA") then
    file.CreateDir(LYGMaterials.Path)
end

local function DownloadMaterial(name, url)
    LYGMaterials.Loading[name] = true
    print("[LYGMaterials] Download → " .. name .. " | " .. url)

    http.Fetch(url,
        function(body, size, headers, code)
            if code ~= 200 or not body or #body < 1 then
                print("[LYGMaterials] Error download: " .. name)
                LYGMaterials.Loading[name] = nil
                LYGMaterials.NextTry[name] = CurTime() + 15
                return
            end

            local path = LYGMaterials.Path .. name .. ".png"
            file.Write(path, body)

            local mat = Material("data/" .. path, "smooth mips")
            LYGMaterials.Cache[name] = mat
            LYGMaterials.Loading[name] = nil
            LYGMaterials.NextTry[name] = nil

            print("[LYGMaterials] Done: " .. name)
        end,
        function(err)
            print("[LYGMaterials] HTTP Error: " .. name .. " (" .. tostring(err) .. ")")
            LYGMaterials.Loading[name] = nil
            LYGMaterials.NextTry[name] = CurTime() + 15
        end
    )
end

local function LoadMaterialLocal(name)
    print("[LYGMaterials] Load local => " .. name)
    local path = LYGMaterials.Path .. name .. ".png"
    if file.Exists(path, "DATA") then
        return Material("data/" .. path, "smooth mips")
    end
    return nil
end

function LYGLIB.GetMaterial(name)
    if LYGMaterials.Cache[name] then
        return LYGMaterials.Cache[name]
    end

    if LYGMaterials.Loading[name] then
        return nil
    end

    local mat = LoadMaterialLocal(name)
    if mat then
        LYGMaterials.Cache[name] = mat
        return mat
    end

    if LYGMaterials.NextTry[name] and CurTime() < LYGMaterials.NextTry[name] then
        return nil
    end

    LYGMaterials.Loading[name] = true
    print("[LYGMaterials] Fetch API => " .. name)

    http.Fetch(LYGMaterials.API,
        function(body)
            local json = util.JSONToTable(body)
            if not json or not json.success then
                print("[LYGMaterials] API invalid: " .. name)
                LYGMaterials.Loading[name] = nil
                LYGMaterials.NextTry[name] = CurTime() + 15
                return
            end

            for _, img in ipairs(json.data or {}) do
                if img.name == name then
                    DownloadMaterial(name, img.path)
                    return
                end
            end

            print("[LYGMaterials] Not found in API: " .. name)
            LYGMaterials.Loading[name] = nil
            LYGMaterials.NextTry[name] = CurTime() + 15
        end,
        function(err)
            print("[LYGMaterials] API Error: " .. name .. " (" .. tostring(err) .. ")")
            LYGMaterials.Loading[name] = nil
            LYGMaterials.NextTry[name] = CurTime() + 15
        end
    )

    return nil
end

function LYGLIB.DrawMaterial(name, x, y, w, h)
    local mat = LYGLIB.GetMaterial(name)
    if mat then
        surface.SetMaterial(mat)
        surface.DrawTexturedRect(x, y, w, h)
        return
    end

    local t = (CurTime() * 240) % 360 
    local cx, cy = x + w * 0.5, y + h * 0.5
    local rOuter  = math.min(w, h) * 0.36
    local rInner  = math.min(w, h) * 0.26
    draw.RoundedBox(4, cx - rOuter - 3, cy - rOuter - 3, (rOuter + 3) * 2, (rOuter + 3) * 2, Color(58, 58, 58, 75))
    surface.SetDrawColor(EPLIB.Colors.Get("orange"))
    draw.NoTexture() 
    surface.DrawArc(cx, cy, rInner, rOuter, t, t + 90, 6)
end

do
    local cos, sin, rad, min = math.cos, math.sin, math.rad, math.min

    function surface.DrawArc(cx, cy, innerRadius, outerRadius, startAngle, endAngle, step)
        step = step or 4
        if outerRadius <= innerRadius then return end
        local a = startAngle
        while a < endAngle do
            local na = min(a + step, endAngle)

            local ar  = rad(a)
            local nar = rad(na)

            local cos1, sin1 = cos(ar),  sin(ar)
            local cos2, sin2 = cos(nar), sin(nar)

            local x1, y1 = cx + cos1 * innerRadius, cy + sin1 * innerRadius
            local x2, y2 = cx + cos2 * innerRadius, cy + sin2 * innerRadius
            local x3, y3 = cx + cos2 * outerRadius, cy + sin2 * outerRadius
            local x4, y4 = cx + cos1 * outerRadius, cy + sin1 * outerRadius

            surface.DrawPoly({
                { x = x1, y = y1 },
                { x = x4, y = y4 },
                { x = x3, y = y3 },
                { x = x2, y = y2 },
            })


            a = na
        end
    end
end
