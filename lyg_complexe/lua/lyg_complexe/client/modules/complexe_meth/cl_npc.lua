--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_meth/cl_npc.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:66: in main chunk
]]

LYGComplexe = LYGComplexe or {}
LYGComplexe.Config.Meth = LYGComplexe.Config.Meth or {}
LYGComplexe.Config.Meth.Npc = LYGComplexe.Config.Meth.Npc or {}

LYGComplexe.Config.Meth.Npc[1] = {
    NPCModel = "models/kleiner.mdl",
    NPCPos = Vector(-999.029663, 7225.635254, 4990.989746),
    NPCAngles = Angle(0, -100.361923, 0.000000),
    NPCSpawnSequence = "deathpose_right",
    NPCWalkSequence = "lineidle02",
    AnimationDelayMin = 2,
    AnimationDelayMax = 5
}

LYGComplexe.Config.Meth.Npc[2] = {
    NPCModel = "models/barney.mdl",
    NPCPos = Vector(-894.233459, 7527.105469, 4990.989746),
    NPCAngles = Angle(0, -3.899590, 0.000000),
    NPCSpawnSequence = "deathpose_right",
    NPCWalkSequence = "lineidle02",
    AnimationDelayMin = 3,
    AnimationDelayMax = 6
}

local spawnedNPCs = {}

local function SpawnClientside(config)
    if IsValid(config.test) then
        config.test:Remove()
    end

    config.test = ClientsideModel(config.NPCModel)
    if not IsValid(config.test) then return end

    config.test:SetPos(config.NPCPos)
    config.test:SetAngles(config.NPCAngles)
    config.test:Spawn()
    config.test:ResetSequence(config.test:LookupSequence(config.NPCSpawnSequence))
    config.test:SetPlaybackRate(1)
    config.test:ResetSequenceInfo()

    table.insert(spawnedNPCs, config.test)

    local function PlayAnimations()
        if not IsValid(config.test) then return end

        config.test:SetSequence(config.test:LookupSequence(config.NPCWalkSequence))
        config.test:SetPlaybackRate(1)

        timer.Simple(math.Rand(config.AnimationDelayMin, config.AnimationDelayMax), function()
            if IsValid(config.test) then
                config.test:SetSequence(config.test:LookupSequence(config.NPCSpawnSequence))
                config.test:SetPlaybackRate(1)

                timer.Simple(math.Rand(config.AnimationDelayMin, config.AnimationDelayMax), PlayAnimations)
            end
        end)
    end

    timer.Simple(1, PlayAnimations)
end

local function ClearAllNPCs()
    for _, npc in ipairs(spawnedNPCs) do
        if IsValid(npc) then
            npc:Remove()
        end
    end
    table.Empty(spawnedNPCs)
end

concommand.Add("lyg_complexe_spawnnpc", function()
    for _, config in ipairs(LYGComplexe.Config.Meth.Npc) do
        SpawnClientside(config)
    end
end)

concommand.Add("lyg_complexe_clearnpcs", function()
    ClearAllNPCs()
end)