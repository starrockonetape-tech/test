--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_printer/lua/ep_printer/shared/sh_config.lua
	trace: addons/lyg_printer/lua/autorun/ep_printer_loader.lua:16: in function 'SharedFile'
	addons/lyg_printer/lua/autorun/ep_printer_loader.lua:29: in main chunk
]]

EPPrinter = EPPrinter or {}
EPPrinter.TransactionLogs = EPPrinter.TransactionLogs or {}
EPPrinter.Config = EPPrinter.Config or {}
EPPrinter.Config.boost = 1.15

EPPrinter.Config.printer = {
    ["Bronze"] = {
        color = Color(209, 149, 58),
        reloadPrice = 390,
        moneyPerMin = 1200,
        price = 10000,
        userGroup = {"user", "superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant", "VIPPlatinium", "VIPPremium", "VIP+", "VIP"}

    },
    ["Argent"] = {
        color = Color(163, 163, 163),
        reloadPrice = 540,
        moneyPerMin = 1680,
        price = 15000,
        userGroup = {"user", "superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant", "VIPPlatinium", "VIPPremium", "VIP+", "VIP"}
    },
    ["Or"] = {
        color = Color(224, 218, 35),
        reloadPrice = 950,
        moneyPerMin = 2400,
        price = 20000,
        userGroup = {"user", "superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant", "VIPPlatinium", "VIPPremium", "VIP+", "VIP"}
    },
    ["Platine"] = {
        color = Color(95, 102, 102),
        reloadPrice = 1040,
        moneyPerMin = 3000,
        price = 35000,
        userGroup = {"user", "superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant", "VIPPlatinium", "VIPPremium", "VIP+", "VIP"}
    },
    ["Diamant VIP"] = {
        color = Color(21, 184, 184),
        reloadPrice = 1700,
        moneyPerMin = 4800,
        price = 45000,
        userGroup = {"superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant", "VIPPlatinium", "VIPPremium", "VIP+", "VIP"}
    },
    ["Titane VIP"] = {
        color = Color(217, 217, 217),
        reloadPrice = 2100,
        moneyPerMin = 6000,
        price = 55000,
        userGroup = {"superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant", "VIPPlatinium", "VIPPremium", "VIP+"}
    },
    ["Amethyste VIP"] = {
        color = Color(235, 0, 169),
        reloadPrice = 3200,
        moneyPerMin = 7800,
        price = 70000,
        userGroup = {"superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant", "VIPPlatinium", "VIPPremium"}
    },
    ["Emeraude VIP"] = {
        color = Color(18, 171, 61),
        reloadPrice = 5500,
        moneyPerMin = 9600,
        price = 100000,
        userGroup = {"superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant", "VIPPlatinium"}
    },
    ["Saphyr VIP"] = {
        color = Color(63, 255, 255),
        reloadPrice = 6400,
        moneyPerMin = 10000,
        price = 150000,
        userGroup = {"superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant"}
    },
    ["Supreme"] = {
        color = Color(255, 0, 0),
        reloadPrice = 5000,
        moneyPerMin = 17000,
        price = 1000000,
        userGroup = {"user", "superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant", "VIPPlatinium", "VIPPremium", "VIP+", "VIP"}

    },
    ["Famille LYG"] = {
        color = Color(255, 155, 0),
        reloadPrice = 5000,
        moneyPerMin = 10200,
        price = 200000,
        userGroup = {"user", "superadmin", "users", "chef serveur", "adming", "admin", "moderateur", "moderateur test", "helpeur", "helpeur test", "VIPDiamant", "VIPPlatinium", "VIPPremium", "VIP+", "VIP"},
        customCheck = function(ply)
            local job = ply:Team()
            if not LYGInfra.families.list[job] or not LYGInfra.families.list[job].members[ply:SteamID64()] then
                return false
            end
            return true
        end
    }
}

EPPrinter.Config.pos = {25.4, 36.6, 47.8, 58.5}



hook.Add("loadCustomDarkRPItems", "EPPrinter:AddEPPrinters", function()
    for printerType, config in pairs(EPPrinter.Config.printer) do
        DarkRP.createEntity(printerType .. " Printer", {
            ent = "ep_printer",
            model = "models/jimmytxi/lpdrp/printers/printer.mdl",
            price = config.price,
            max = 1,
            cmd = "epprinter_" .. printerType:gsub("%s+", ""):lower() .. "printer",
            category = "Other",
            customCheck = function(ply)
                if config.userGroup then
                    if not table.HasValue(config.userGroup, ply:GetUserGroup()) then
                        return false, "Vous n'avez pas accès à cette imprimante."
                    end
                end


                EPPrinter.PlayerPrinters = EPPrinter.PlayerPrinters or {}
                local playerPrinters = EPPrinter.PlayerPrinters[ply] or {}

                local totalPrinters = #playerPrinters
                local typePrinters = 0

                for _, printer in ipairs(playerPrinters) do
                    if printer.type == printerType then
                        typePrinters = typePrinters + 1
                    end
                end

                if totalPrinters >= 4 then
                    return false, "Vous avez atteint la limite de 4 imprimantes."
                end

                if typePrinters >= 1 then
                    return false, "Vous avez déjà une imprimante de ce type."
                end
                
                if config.customCheck then
                    return config.customCheck(ply)
                end

                return true
            end,
            CustomCheckFailMsg = "Vous n'avez pas accès à cette imprimante."
        })
    end

    DarkRP.createEntity("Printer Rack", {
        ent = "ep_printer_rack",
        model = "models/jimmytxi/lpdrp/printers/printer_rack.mdl",
        price = 5000,
        max = 1,
        cmd = "epprinter_printer_rack",
        category = "Other"
    })
end)

hook.Add("playerBoughtCustomEntity", "EPPrinter:OnPlayerBoughtPrinter", function(ply, entTable, ent, price)
    if entTable.ent == "ep_printer" then
        local printerType = string.match(entTable.name, "^(.-)%sPrinter$")
        if printerType then
            EPPrinter.CreatePrinter(ply, printerType)
            ent:Remove()
        end
    end

    if entTable.ent == "ep_printer_rack" then
        ent:CPPISetOwner(ply)
    end
end)


