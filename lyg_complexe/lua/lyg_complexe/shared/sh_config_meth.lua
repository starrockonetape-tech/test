--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/shared/sh_config_meth.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:16: in function 'SharedFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:38: in main chunk
]]

LYGComplexe.Config = LYGComplexe.Config or {}
LYGComplexe.Config.Meth = LYGComplexe.Config.Meth or {}

LYGComplexe.Config.Meth.StartQuestPrice = 15000

LYGComplexe.Config.Meth.missions = {
    -- Mission de vente de la meth première
    ["sell"] = {
        [1] = {
            reward = 30000,
            time = 600, -- sec
            pos = {
                [1] = {
                    pos = Vector(-2638.319092, 4931.782715, 600.031250),
                    radius = 100
                },
                [2] = {
                    pos = Vector(11145.175781, -11107.118164, 320.031250),
                    radius = 100
                },
                [3] = {
                    pos = Vector(7322.302734, 8169.564941, 1536.894653),
                    radius = 100
                },
                [4] = {
                    pos = Vector(6584.642090, -1666.017212, 1536.031250),
                    radius = 100
                }

            }
        }
    },
    -- Mission d'achat de la matière première
    ["buy"] = {
        [1] = {
            reward = 20,
            time = 600, -- sec
            pos = {
                [1] = {
                    pos = Vector(-10104.676758, -7059.093262, 8.031250),
                    radius = 100
                },
                [2] = {
                    pos = Vector(-6127.959961, -11392.877930, 36.338020),
                    radius = 100
                },
                [3] = {
                    pos = Vector(-296.407837, 874.557983, 536.031250),
                    radius = 100
                },
                [4] = {
                    pos = Vector(9931.828125, 4541.718262, 1536.031250),
                    radius = 100
                },
            }
        }
    }
}


concommand.Add("lyg_dump_meth_missions", function(ply)
    if IsValid(ply) and not ply:IsAdmin() then return end

    PrintTable(LYGComplexe.Config.Meth.missions)
end)

concommand.Add("lyg_copy_pos", function(ply)
    if not IsValid(ply) then return end
    if not ply:IsAdmin() then return end

    local pos = ply:GetPos()
    local vecStr = string.format("Vector(%.6f, %.6f, %.6f)", pos.x, pos.y, pos.z)

    if CLIENT then
        SetClipboardText(vecStr)
        chat.AddText(Color(0,255,0), "[LYG] Position copiée dans le presse-papier: ", vecStr)
    else
        ply:ChatPrint("[LYG] Position: " .. vecStr)
    end
end)
