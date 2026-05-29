--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_afk/lua/autorun/sh_afk_config.lua
	trace: [C]
]]

LYGAFK = LYGAFK or {}
LYGAFK.Config = {}

LYGAFK.Config.RewardInterval = 1800 -- 30 minutes

LYGAFK.Config.Rewards = {
    {
        name = "Box AFK",
        amount = "1x",
        chance = 65,
        execute = function(ply)
            if SERVER then
                LYGShop.giveBox(ply, "box_afk", 1)
                DarkRP.notify(ply, 0, 5, "Vous avez reçu une Box AFK de l'AFK farm!")
            end
        end
    },
    {
        name = "50000€",
        amount = "x1",
        chance = 5,
        execute = function(ply)
            if SERVER then
                ply:addMoney(50000)
                DarkRP.notify(ply, 0, 5, "Vous avez reçu 50000€ de l'AFK farm!")
            end
        end
    },
    {
        name = "Box Magic",
        amount = "x1",
        chance = 30,
        execute = function(ply)
            if SERVER then
                LYGShop.giveBox(ply, "box_magic", 1)
                DarkRP.notify(ply, 0, 5, "Vous avez reçu une Box Magic de l'AFK farm!")
            end
        end
    },
    {
        name = "1000000€",
        amount = "x1",
        chance = 0.1,
        execute = function(ply)
            if SERVER then
                ply:addMoney(1000000)
                DarkRP.notify(ply, 0, 5, "Vous avez reçu 1000000€ de l'AFK farm!")
            end
        end
    }
}

function LYGAFK.Config.GetRandomReward()
    local totalChance = 0
    for _, reward in ipairs(LYGAFK.Config.Rewards) do
        totalChance = totalChance + reward.chance
    end
    
    local rand = math.random() * totalChance
    local current = 0
    
    for _, reward in ipairs(LYGAFK.Config.Rewards) do
        current = current + reward.chance
        if rand <= current then
            return reward
        end
    end
    
    return LYGAFK.Config.Rewards[1]
end

function LYGAFK.Config.GiveReward(ply, rewardData)
    if not IsValid(ply) then return end
    
    if rewardData.execute then
        rewardData.execute(ply)
    end
    
    return rewardData
end
