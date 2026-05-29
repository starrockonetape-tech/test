--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/pvault/lua/perfectvault/config/sh_language.lua
	trace: addons/pvault/lua/autorun/pvault_init.lua:48: in main chunk
]]

perfectVault.Translation.Vault = {}
perfectVault.Translation.Vault.Title = "Coffre"
-- Bag count
perfectVault.Translation.Vault.Bags = "Sacs d'argents"
-- Locked
perfectVault.Translation.Vault.Locked = "Verouillé"
perfectVault.Translation.Vault.LockedYes = "Oui"
perfectVault.Translation.Vault.LockedNo = "Non"
-- Government
perfectVault.Translation.Vault.Government = "Gendarmes"
perfectVault.Translation.Vault.GovernmentEnough = "Assez"
perfectVault.Translation.Vault.GovernmentNotEnough = "Pas assez"
-- Alarm
perfectVault.Translation.Vault.Alarm = "Alarme"
perfectVault.Translation.Vault.AlarmOn = "Activée"
perfectVault.Translation.Vault.AlarmOff = "Desactivée"
-- Cooldown
perfectVault.Translation.Vault.CooldownEnds = "Le coffre aura terminé de se remplir dans %s secondes"
perfectVault.Translation.Vault.VaultCloseTimer = "Le coffre se ferme dans %s secondes"
perfectVault.Translation.Vault.NoPlayers = "Pas assez de joueurs"
perfectVault.Translation.Vault.VaultAlarmActive = "L'alarme est active"
-- Derma
perfectVault.Translation.Vault.DermaUnlock = "Déverrouiller"
perfectVault.Translation.Vault.DermaClose = "Annuler"

-- Banker NPC Stuff
perfectVault.Translation.NPC = {}
--Overhead text
perfectVault.Translation.NPC.Overhead = "Blanchisseur"
--Derma
perfectVault.Translation.NPC.InfoHeader = "Je blanchis votre argent contre une petite part"
perfectVault.Translation.NPC.InfoHeader2 = "Si vous essayez de m'arnaquer, vous le regretterez."
perfectVault.Translation.NPC.CurrentlyHolding = "Argent total"
perfectVault.Translation.NPC.BankerCut = "Sa part"
perfectVault.Translation.NPC.YourCut = "Votre part"
perfectVault.Translation.NPC.MakeOffer = "Faire une offre"
perfectVault.Translation.NPC.Cancel = "Annuler"
perfectVault.Translation.NPC.CutTooSmall = "Si vous voulez faire des affaires avec moi, je vais avoir besoin d'une plus grande part..."
perfectVault.Translation.NPC.FairOffer = "Cette offre me semble juste. Marché conclu !"
perfectVault.Translation.NPC.BusinessDone = "Voici votre part, %s, blanchi !"

-- Hud related stuff
perfectVault.Translation.HUD = {}
perfectVault.Translation.HUD.Holding = "%s/%s sacs"
perfectVault.Translation.HUD.Throw = "%s pour lancer"

-- Mask stuff
perfectVault.Translation.Mask = {}
perfectVault.Translation.Mask.Overhead = "Wearable Mask"
perfectVault.Translation.Mask.HoldingUnequipped = "Mask unequipped"
perfectVault.Translation.Mask.HoldingEquipped = "Mask equipped"
perfectVault.Translation.Mask.Equip = "Press %s to equip"
perfectVault.Translation.Mask.Unequip = "Press %s to unequip"
perfectVault.Translation.Mask.Drop = "Press %s to drop"
perfectVault.Translation.Mask.MaskName = "Masked person"

--Chat messages
perfectVault.Translation.Chat = {}
perfectVault.Translation.Chat.Locked = "Le coffre-fort est verrouillé. Vous devez d'abord trouver un moyen de le déverrouiller !"
perfectVault.Translation.Chat.NotEnoughCops = "Il n'y a pas assez de gendarmes pour braquer !"
perfectVault.Translation.Chat.WrongJob = "Vous ne pouvez pas braquer dans ce métier."
perfectVault.Translation.Chat.TooFarAway = "Vous êtes trop loin du coffre."
perfectVault.Translation.Chat.CarryingMax = "Vous ne pouvez plus porter de sacs."
perfectVault.Translation.Chat.PotentialExploiting = "Waouh, bien tenté !"
perfectVault.Translation.Chat.NPCOfficer = "Un problème ?"
perfectVault.Translation.Chat.NPCCiv = "Dégage avant que je te bute !"
perfectVault.Translation.Chat.NPCNoMoney = "Apporte-moi de l'argent sale ou fous le camp d'ici !"
perfectVault.Translation.Chat.NoGovernment = "Il n'y a pas assez de gendarmes pour braquer !"
perfectVault.Translation.Chat.NoBags = "Il n'y a plus de sacs..."
perfectVault.Translation.Chat.NotifyGoverment = "Un braquage est en cours !"
perfectVault.Translation.Chat.AlarmTriggered = "Quelqu'un a déclenché l'alarme du coffre"
perfectVault.Translation.Chat.UndercutNegative = "T'essayes de m'arnaquer ? On va voir ce que les gendarmes pensent de ça !"
perfectVault.Translation.Chat.RobbingTheBankReason = "Tentative de vente..."
perfectVault.Translation.Chat.AlreadyHasAMask = "Tu portes déjà un masque !"
perfectVault.Translation.Chat.PickedUpMask = "Tu as pris un masque"



perfectVault.Translation.ToolGun = {}
perfectVault.Translation.ToolGun.NoEntity = "Please configure an entity with Right Click first"
perfectVault.Translation.ToolGun.DeletePermissions = "FPP BLOCKS YOUR PVAULT TOOLGUN PERMISSIONS"
perfectVault.Translation.ToolGun.FPPCheck = "Check you can toolgun this entity with FPP!"

perfectVault.Translation.Config = {}
perfectVault.Translation.Config.EntitySetup = "Entity Setup"
perfectVault.Translation.Config.EntitySetupDesc = "Here you can configure the entity you're about to place"
perfectVault.Translation.Config.EntitySpawn = "Entity to Setup"
perfectVault.Translation.Config.EntitySpawnDesc = "This is the entity you want to setup"
perfectVault.Translation.Config.ApplyChanges = "Apply Changes"

perfectVault.Translation.Config.Requires = " (Requires %s)"

perfectVault.Translation.Config.EntityClassNames = {}
perfectVault.Translation.Config.EntityClassNames["pvault_door"] = "Big Vault Door"
perfectVault.Translation.Config.EntityClassNames["pvault_floordoor"] = "Floor Vault"
perfectVault.Translation.Config.EntityClassNames["pvault_standalone_small"] = "Small Standalone Vault"
perfectVault.Translation.Config.EntityClassNames["pvault_standalone_large"] = "Large Standalone Vault"
perfectVault.Translation.Config.EntityClassNames["pvault_standalone_tall"] = "Tall Standalone Vault"
perfectVault.Translation.Config.EntityClassNames["pvault_wall_small"] = "Small Wall Vault"
perfectVault.Translation.Config.EntityClassNames["pvault_wall_large"] = "Large Wall Vault"
perfectVault.Translation.Config.EntityClassNames["pvault_wall_tall"] = "Tall Wall Vault"
perfectVault.Translation.Config.EntityClassNames["pvault_stack_gold"] = "Gold Bar"
perfectVault.Translation.Config.EntityClassNames["pvault_stack_money"] = "Money Stack"
perfectVault.Translation.Config.EntityClassNames["pvault_npc"] = perfectVault.Translation.NPC.Overhead


perfectVault.Translation.Config.RegisteredConfigs = {}
perfectVault.Translation.Config.RegisteredConfigs["general"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].title = "General"
perfectVault.Translation.Config.RegisteredConfigs["general"].desc = "General entity config"
perfectVault.Translation.Config.RegisteredConfigs["general"].options = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["bagCount"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["bagCount"].title = "Bag Count"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["bagCount"].desc = "Max amount of money bags"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["bagStart"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["bagStart"].title = "Bag Start"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["bagStart"].desc = "Starting bag count"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["newBagTimer"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["newBagTimer"].title = "Bag Timer"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["newBagTimer"].desc = "How long till a new bag is added (seconds)"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["minBags"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["minBags"].title = "Minimum Bags"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["minBags"].desc = "Minimum amount of bags needed to crack the vault"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["openTime"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["openTime"].title = "Open Time"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["openTime"].desc = "How long the vault is open once cracked (seconds)"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["cooldown"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["cooldown"].title = "Cooldown"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["cooldown"].desc = "Cooldown after cracking the vault (seconds)"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["plyNeeded"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["plyNeeded"].title = "Players Needed"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["plyNeeded"].desc = "Amount of players needed to crack the vault (%)"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["neededCops"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["neededCops"].title = "Needed Government"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["neededCops"].desc = "Amount of government needed to crack the vault (%)"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["lockpick"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["lockpick"].title = "Lockpick"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["lockpick"].desc = "Use DarkRP lockpicks over UI (Not suggested)"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["value"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["value"].title = "Value"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["value"].desc = "The amount of money given when picked up"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["respawn"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["respawn"].title = "Respawn"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["respawn"].desc = "How long before it respawns (seconds)"

perfectVault.Translation.Config.RegisteredConfigs["general"].options["model"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["model"].title = "Model"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["model"].desc = "The model of the NPC"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["negotiate"] = {}
perfectVault.Translation.Config.RegisteredConfigs["general"].options["negotiate"].title = "Negotiate"
perfectVault.Translation.Config.RegisteredConfigs["general"].options["negotiate"].desc = "Should the NPC negotiate a cut?"

perfectVault.Translation.Config.RegisteredConfigs["alarm"] = {}
perfectVault.Translation.Config.RegisteredConfigs["alarm"].title = "Alarm"
perfectVault.Translation.Config.RegisteredConfigs["alarm"].desc = "General alarm config"
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options = {}
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["failTrigger"] = {}
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["failTrigger"].title = "Fail Trigger"
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["failTrigger"].desc = "Trigger alarm on crack fail"
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["lasts"] = {}
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["lasts"].title = "Alarm timer"
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["lasts"].desc = "How long the alarm lasts (seconds)"
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["alert"] = {}
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["alert"].title = "Alert Government"
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["alert"].desc = "Broadcast to government on alarm trigger"
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["triggerOnCrack"] = {}
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["triggerOnCrack"].title = "Trigger on Crack"
perfectVault.Translation.Config.RegisteredConfigs["alarm"].options["triggerOnCrack"].desc = "Trigger the alarm on vault cracking"

perfectVault.Translation.Config.RegisteredConfigs["bag"] = {}
perfectVault.Translation.Config.RegisteredConfigs["bag"].title = "Bag"
perfectVault.Translation.Config.RegisteredConfigs["bag"].desc = "General bag config"
perfectVault.Translation.Config.RegisteredConfigs["bag"].options = {}
perfectVault.Translation.Config.RegisteredConfigs["bag"].options["minOutput"] = {}
perfectVault.Translation.Config.RegisteredConfigs["bag"].options["minOutput"].title = "Minimum Output"
perfectVault.Translation.Config.RegisteredConfigs["bag"].options["minOutput"].desc = "The minimum output of the bag"
perfectVault.Translation.Config.RegisteredConfigs["bag"].options["maxOutput"] = {}
perfectVault.Translation.Config.RegisteredConfigs["bag"].options["maxOutput"].title = "Maximum Output"
perfectVault.Translation.Config.RegisteredConfigs["bag"].options["maxOutput"].desc = "The maximum output of the bag"

perfectVault.Translation.Config.RegisteredConfigs["other"] = {}
perfectVault.Translation.Config.RegisteredConfigs["other"].title = "Other"
perfectVault.Translation.Config.RegisteredConfigs["other"].desc = "Other entity related config"
perfectVault.Translation.Config.RegisteredConfigs["other"].options = {}
perfectVault.Translation.Config.RegisteredConfigs["other"].options["failCooldown"] = {}
perfectVault.Translation.Config.RegisteredConfigs["other"].options["failCooldown"].title = "Fail Cooldown"
perfectVault.Translation.Config.RegisteredConfigs["other"].options["failCooldown"].desc = "Cooldown for vault crack failure"
perfectVault.Translation.Config.RegisteredConfigs["other"].options["wanted"] = {}
perfectVault.Translation.Config.RegisteredConfigs["other"].options["wanted"].title = "Wanted"
perfectVault.Translation.Config.RegisteredConfigs["other"].options["wanted"].desc = "Trigger wanted on robbery"
perfectVault.Translation.Config.RegisteredConfigs["other"].options["wantedReason"] = {}
perfectVault.Translation.Config.RegisteredConfigs["other"].options["wantedReason"].title = "Wanted Reason"
perfectVault.Translation.Config.RegisteredConfigs["other"].options["wantedReason"].desc = "Reason for being wanted on failure"
perfectVault.Translation.Config.RegisteredConfigs["other"].options["smartWant"] = {}
perfectVault.Translation.Config.RegisteredConfigs["other"].options["smartWant"].title = "Smart Want"
perfectVault.Translation.Config.RegisteredConfigs["other"].options["smartWant"].desc = "Use the smart want system"



perfectVault.Translation.Config.RegisteredConfigs["cut"] = {}
perfectVault.Translation.Config.RegisteredConfigs["cut"].title = "Cut"
perfectVault.Translation.Config.RegisteredConfigs["cut"].desc = "The bankers cut config"
perfectVault.Translation.Config.RegisteredConfigs["cut"].options = {}
perfectVault.Translation.Config.RegisteredConfigs["cut"].options["minCut"] = {}
perfectVault.Translation.Config.RegisteredConfigs["cut"].options["minCut"].title = "Minimum Cut"
perfectVault.Translation.Config.RegisteredConfigs["cut"].options["minCut"].desc = "The minimum % cut he takes"
perfectVault.Translation.Config.RegisteredConfigs["cut"].options["maxCut"] = {}
perfectVault.Translation.Config.RegisteredConfigs["cut"].options["maxCut"].title = "Maximum Cut"
perfectVault.Translation.Config.RegisteredConfigs["cut"].options["maxCut"].desc = "The maximum % cut he takes"



perfectVault.Translation.Config.RegisteredConfigs["snitch"] = {}
perfectVault.Translation.Config.RegisteredConfigs["snitch"].title = "Snitch"
perfectVault.Translation.Config.RegisteredConfigs["snitch"].desc = "The banker snitch config"
perfectVault.Translation.Config.RegisteredConfigs["snitch"].options = {}
perfectVault.Translation.Config.RegisteredConfigs["snitch"].options["snitch"] = {}
perfectVault.Translation.Config.RegisteredConfigs["snitch"].options["snitch"].title = "Snitch"
perfectVault.Translation.Config.RegisteredConfigs["snitch"].options["snitch"].desc = "If the banker is given a bad deal, should he snitch?"
perfectVault.Translation.Config.RegisteredConfigs["snitch"].options["minChance"] = {}
perfectVault.Translation.Config.RegisteredConfigs["snitch"].options["minChance"].title = "Minimum Chance"
perfectVault.Translation.Config.RegisteredConfigs["snitch"].options["minChance"].desc = "The minimum % chance he will snitch"
perfectVault.Translation.Config.RegisteredConfigs["snitch"].options["maxChance"] = {}
perfectVault.Translation.Config.RegisteredConfigs["snitch"].options["maxChance"].title = "Maximum Chance"
perfectVault.Translation.Config.RegisteredConfigs["snitch"].options["maxChance"].desc = "The maximum % chance he will snitch"