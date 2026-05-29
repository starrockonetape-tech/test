--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_organ/lua/autorun/organ_config.lua
	trace: [C]
]]

Organ = Organ or {} -- Ignorer
Organ.MinPrice = 2500 -- Prix minimal de l'organe
Organ.MaxPrice = 25000 -- Prix maximal de l'organe
Organ.MakeWanted = false -- Si le vendeur d'organe est recherché par la police
--[[-------------------------------------------------------------------------
Scalpel
---------------------------------------------------------------------------]]
Organ.Scapel = Organ.Scapel or {} -- Ignorer
Organ.Scapel.Duration = 20 -- Temps pour charcuter
Organ.Scapel.Distance = 100 -- Distance minimale pour charcuter 
Organ.Scapel.Hold = false -- Si il faut rester appuyer pour charcuter
--[[-------------------------------------------------------------------------
Vendeur
---------------------------------------------------------------------------]]
Organ.BuyerModel = "models/gman_high.mdl" -- Model de l'acheteur
Organ.Sentences = Organ.Sentences or {} -- Ignorer
Organ.Sounds = Organ.Sounds or {} -- Ignorer

-- Phrases pour transaction effetuée
Organ.Sentences.Yes = {"Merci", "Bon travail", "Mon boucher est arrivé !", "Tu sais jouer avec les couteaux"}

-- Phrases pour transaction echouées
Organ.Sentences.No = {"Va jouer ailleur", "Pas le temps pour tes bétises", "Casse toi Idiot !", "Ta gueule !"}

-- Sons pour transaction effetuée
Organ.Sounds.Yes = {"vo/npc/male01/fantastic01.wav", "vo/npc/male01/fantastic02.wav", "vo/npc/male01/gotone01.wav", "vo/npc/male01/gotone01.wav", "vo/npc/male01/finally.wav", "vo/npc/male01/oneforme.wav"}

-- Sons pour transaction echouées
Organ.Sounds.No = {"vo/npc/male01/busy02.wav", "vo/npc/male01/hi01.wav", "vo/npc/male01/hi02.wav", "vo/npc/male01/answer17.wav"}
