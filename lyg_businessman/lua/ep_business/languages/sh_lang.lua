--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_businessman/lua/ep_business/languages/sh_lang.lua
	trace: addons/lyg_businessman/lua/autorun/ep_businessman_loader.lua:16: in function 'SharedFile'
	addons/lyg_businessman/lua/autorun/ep_businessman_loader.lua:30: in main chunk
]]

-- English
EPLIB.Lang.AddLanguage("en", {
    ["EPbusinessman.debug.no_job"]        = "No job found for Type: %s, ID: %s",
    ["EPbusinessman.debug.no_worker"]     = "No ep_bsm_worker found nearby.",
    ["EPbusinessman.debug.working_on"]    = "Working on %s with skill level: %s",
    ["EPbusinessman.debug.progress"]      = "Progress: %s%%",
    ["EPbusinessman.debug.production"]    = "Production %s/10",
    ["EPbusinessman.debug.new_skill"]     = "New level for %s: %s",
    ["EPbusinessman.debug.money"]         = "Money generated: %s",
    ["EPbusinessman.debug.level_up"]      = "Level up: %s",
    ["EPbusinessman.debug.no_workbenshfind"] = "No workbench nearby!",
    ["EPbusinessman.config.workererror"]  = "Error with the worker!",
    ["EPbusinessman.config.takemoney"]    = "You have just received %s",

    ["EPbusinessman.ui.intelligence"]     = "Intelligence",
    ["EPbusinessman.ui.manufacturing"]    = "Manufacturing",
    ["EPbusinessman.ui.ideological"]      = "Ideological",
    ["EPbusinessman.ui.creativity"]       = "Creativity",
    ["EPbusinessman.ui.legal"]            = "Legal",
    ["EPbusinessman.ui.illegal"]          = "Illegal",
    ["EPbusinessman.ui.progress"]         = "Progress",
    ["EPbusinessman.ui.production"]       = "Production",
    ["EPbusinessman.ui.level"]            = "Level",

    ["EPbusinessman.ent.badbook"]         = "Illegal Book",
    ["EPbusinessman.ent.goodbook"]        = "Legal Book",
    ["EPbusinessman.ent.badbox"]          = "Illegal Box",
    ["EPbusinessman.ent.goodbox"]         = "Legal Box",
})

-- Français
EPLIB.Lang.AddLanguage("fr", {
    ["EPbusinessman.debug.no_job"]        = "Aucun travail trouvé pour Type: %s, ID: %s",
    ["EPbusinessman.debug.no_worker"]     = "Aucun ep_bsm_worker trouvé à proximité.",
    ["EPbusinessman.debug.working_on"]    = "Travail sur %s avec niveau de compétence : %s",
    ["EPbusinessman.debug.progress"]      = "Progression : %s%%",
    ["EPbusinessman.debug.production"]    = "Production %s/10",
    ["EPbusinessman.debug.new_skill"]     = "Nouveau niveau pour %s : %s",
    ["EPbusinessman.debug.money"]         = "Argent généré : %s",
    ["EPbusinessman.debug.level_up"]      = "Niveau augmenté : %s",
    ["EPbusinessman.debug.no_workbenshfind"] = "Aucune table à proximité !",
    ["EPbusinessman.config.workererror"]  = "Erreur avec le worker !",
    ["EPbusinessman.config.takemoney"]    = "Vous venez de recevoir %s",

    ["EPbusinessman.ui.intelligence"]     = "Intelligence",
    ["EPbusinessman.ui.manufacturing"]    = "Fabrication",
    ["EPbusinessman.ui.ideological"]      = "Idéologique",
    ["EPbusinessman.ui.creativity"]       = "Créativité",
    ["EPbusinessman.ui.legal"]            = "Légal",
    ["EPbusinessman.ui.illegal"]          = "Illégal",
    ["EPbusinessman.ui.progress"]         = "Progression",
    ["EPbusinessman.ui.production"]       = "Production",
    ["EPbusinessman.ui.level"]            = "Niveau",

    ["EPbusinessman.ent.badbook"]         = "Livre Ilégal",
    ["EPbusinessman.ent.goodbook"]        = "Livre Légal",
    ["EPbusinessman.ent.badbox"]          = "Boite Ilégal",
    ["EPbusinessman.ent.goodbox"]         = "Boite Légal",
})

-- Русский
EPLIB.Lang.AddLanguage("ru", {
    ["EPbusinessman.debug.no_job"]        = "Работа не найдена для Тип: %s, ID: %s",
    ["EPbusinessman.debug.no_worker"]     = "Поблизости не найден ep_bsm_worker.",
    ["EPbusinessman.debug.working_on"]    = "Работа над %s с уровнем навыка: %s",
    ["EPbusinessman.debug.progress"]      = "Прогресс: %s%%",
    ["EPbusinessman.debug.production"]    = "Производство %s/10",
    ["EPbusinessman.debug.new_skill"]     = "Новый уровень для %s: %s",
    ["EPbusinessman.debug.money"]         = "Сгенерировано денег: %s",
    ["EPbusinessman.debug.level_up"]      = "Повышение уровня: %s",
    ["EPbusinessman.debug.no_workbenshfind"] = "Поблизости нет верстака!",
    ["EPbusinessman.config.workererror"]  = "Ошибка с работником!",
    ["EPbusinessman.config.takemoney"]    = "Вы только что получили %s",

    ["EPbusinessman.ui.intelligence"]     = "Интеллект",
    ["EPbusinessman.ui.manufacturing"]    = "Производство",
    ["EPbusinessman.ui.ideological"]      = "Идеологический",
    ["EPbusinessman.ui.creativity"]       = "Креативность",
    ["EPbusinessman.ui.legal"]            = "Легальный",
    ["EPbusinessman.ui.illegal"]          = "Нелегальный",
    ["EPbusinessman.ui.progress"]         = "Прогресс",
    ["EPbusinessman.ui.production"]       = "Производство",
    ["EPbusinessman.ui.level"]            = "Уровень",

    ["EPbusinessman.ent.badbook"]         = "Нелегальная книга",
    ["EPbusinessman.ent.goodbook"]        = "Законная книга",
    ["EPbusinessman.ent.badbox"]          = "Нелегальная коробка",
    ["EPbusinessman.ent.goodbox"]         = "Законная коробка",
})

-- Español
EPLIB.Lang.AddLanguage("es", {
    ["EPbusinessman.debug.no_job"]        = "No se encontró trabajo para Tipo: %s, ID: %s",
    ["EPbusinessman.debug.no_worker"]     = "No se encontró un ep_bsm_worker cerca.",
    ["EPbusinessman.debug.working_on"]    = "Trabajando en %s con nivel de habilidad: %s",
    ["EPbusinessman.debug.progress"]      = "Progreso: %s%%",
    ["EPbusinessman.debug.production"]    = "Producción %s/10",
    ["EPbusinessman.debug.new_skill"]     = "Nuevo nivel para %s: %s",
    ["EPbusinessman.debug.money"]         = "Dinero generado: %s",
    ["EPbusinessman.debug.level_up"]      = "Nivel aumentado: %s",
    ["EPbusinessman.debug.no_workbenshfind"] = "¡Ninguna mesa de trabajo cercana!",
    ["EPbusinessman.config.workererror"]  = "¡Error con el trabajador!",
    ["EPbusinessman.config.takemoney"]    = "Acabas de recibir %s",

    ["EPbusinessman.ui.intelligence"]     = "Inteligencia",
    ["EPbusinessman.ui.manufacturing"]    = "Manufactura",
    ["EPbusinessman.ui.ideological"]      = "Ideológico",
    ["EPbusinessman.ui.creativity"]       = "Creatividad",
    ["EPbusinessman.ui.legal"]            = "Legal",
    ["EPbusinessman.ui.illegal"]          = "Ilegal",
    ["EPbusinessman.ui.progress"]         = "Progreso",
    ["EPbusinessman.ui.production"]       = "Producción",
    ["EPbusinessman.ui.level"]            = "Nivel",

    ["EPbusinessman.ent.badbook"]         = "Libro Ilegal",
    ["EPbusinessman.ent.goodbook"]        = "Libro Legal",
    ["EPbusinessman.ent.badbox"]          = "Caja Ilegal",
    ["EPbusinessman.ent.goodbox"]         = "Caja Legal",
})

-- Türkçe
EPLIB.Lang.AddLanguage("tr", {
    ["EPbusinessman.debug.no_job"]        = "Tür: %s, ID: %s için iş bulunamadı",
    ["EPbusinessman.debug.no_worker"]     = "Yakınlarda ep_bsm_worker bulunamadı.",
    ["EPbusinessman.debug.working_on"]    = "%s üzerinde beceri seviyesi %s ile çalışılıyor",
    ["EPbusinessman.debug.progress"]      = "İlerleme: %s%%",
    ["EPbusinessman.debug.production"]    = "Üretim %s/10",
    ["EPbusinessman.debug.new_skill"]     = "%s için yeni seviye: %s",
    ["EPbusinessman.debug.money"]         = "Üretilen para: %s",
    ["EPbusinessman.debug.level_up"]      = "Seviye atlandı: %s",
    ["EPbusinessman.debug.no_workbenshfind"] = "Yakınlarda çalışma tezgahı yok!",
    ["EPbusinessman.config.workererror"]  = "Çalışanla ilgili hata!",
    ["EPbusinessman.config.takemoney"]    = "Az önce %s aldınız",

    ["EPbusinessman.ui.intelligence"]     = "Zeka",
    ["EPbusinessman.ui.manufacturing"]    = "Üretim",
    ["EPbusinessman.ui.ideological"]      = "İdeolojik",
    ["EPbusinessman.ui.creativity"]       = "Yaratıcılık",
    ["EPbusinessman.ui.legal"]            = "Yasal",
    ["EPbusinessman.ui.illegal"]          = "Yasa dışı",
    ["EPbusinessman.ui.progress"]         = "İlerleme",
    ["EPbusinessman.ui.production"]       = "Üretim",
    ["EPbusinessman.ui.level"]            = "Seviye",

    ["EPbusinessman.ent.badbook"]         = "Yasa Dışı Kitap",
    ["EPbusinessman.ent.goodbook"]        = "Yasal Kitap",
    ["EPbusinessman.ent.badbox"]          = "Yasa Dışı Kutu",
    ["EPbusinessman.ent.goodbox"]         = "Yasal Kutu",
})

-- Deutsch
EPLIB.Lang.AddLanguage("de", {
    ["EPbusinessman.debug.no_job"]        = "Kein Job gefunden für Typ: %s, ID: %s",
    ["EPbusinessman.debug.no_worker"]     = "Kein ep_bsm_worker in der Nähe gefunden.",
    ["EPbusinessman.debug.working_on"]    = "Arbeitet an %s mit Fähigkeitslevel: %s",
    ["EPbusinessman.debug.progress"]      = "Fortschritt: %s%%",
    ["EPbusinessman.debug.production"]    = "Produktion %s/10",
    ["EPbusinessman.debug.new_skill"]     = "Neues Level für %s: %s",
    ["EPbusinessman.debug.money"]         = "Geld generiert: %s",
    ["EPbusinessman.debug.level_up"]      = "Level erhöht: %s",
    ["EPbusinessman.debug.no_workbenshfind"] = "Keine Werkbank in der Nähe!",
    ["EPbusinessman.config.workererror"]  = "Fehler mit dem Arbeiter!",
    ["EPbusinessman.config.takemoney"]    = "Sie haben gerade %s erhalten",

    ["EPbusinessman.ui.intelligence"]     = "Intelligenz",
    ["EPbusinessman.ui.manufacturing"]    = "Herstellung",
    ["EPbusinessman.ui.ideological"]      = "Ideologisch",
    ["EPbusinessman.ui.creativity"]       = "Kreativität",
    ["EPbusinessman.ui.legal"]            = "Legal",
    ["EPbusinessman.ui.illegal"]          = "Illegal",
    ["EPbusinessman.ui.progress"]         = "Fortschritt",
    ["EPbusinessman.ui.production"]       = "Produktion",
    ["EPbusinessman.ui.level"]            = "Level",

    ["EPbusinessman.ent.badbook"]         = "Illegales Buch",
    ["EPbusinessman.ent.goodbook"]        = "Legales Buch",
    ["EPbusinessman.ent.badbox"]          = "Illegale Kiste",
    ["EPbusinessman.ent.goodbox"]         = "Legale Kiste",
})
