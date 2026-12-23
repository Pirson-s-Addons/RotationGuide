local ADDON_NAME, ns = ...
local L = ns.L

-- ==========================================
-- ARRANQUE, EVENTOS Y COMANDOS
-- ==========================================

local DEFAULTS = {
    enabled = true,
    glow = true,
    icon = true,
    locked = false,
    forceSingle = false,
    keybind = true,
    keybindSize = 14,
    keybindPos = "BOTTOMRIGHT",
    iconSize = 48,
    healAt = 40,
    interrupt = true,
    animate = true,
    spellbookTab = true,
    macros = true,
    point = { "CENTER", "CENTER", 0, -180 },
}
ns.DEFAULTS = DEFAULTS

local INTERVAL = 0.1
local Clean = ns.Clean
local rules, heals, kicks

local function Print(text)
    print("|cffd597ffRotation Guide|r: " .. text)
end

-- Puntos en una rama sumando el rango de cada talento: GetTalentInfo devuelve
-- el rango en 5ª posicion en todos los clientes clasicos, mientras que la
-- posicion de los puntos en GetTalentTabInfo / GetSpecializationInfo cambia
-- segun la version (y alguna los da como texto o no los da): eso hacia que
-- Sombras se detectara como Disciplina.
-- WoW Forever: los talentos son un arbol C_Traits y cada rama es un grupo del
-- arbol con sus puntos gastados (lo mismo que pinta la ventana de talentos).
-- Ramas del arbol en orden ({ groupID, displayName, icon... }) y su configID; nil si
-- el cliente no tiene C_Traits. La guia saca de aqui el icono de cada rama.
local function TraitGroups()
    if not (C_Traits and C_Traits.GetGroupDisplayInfoByTreeID and C_SpecializationInfo
        and C_SpecializationInfo.GetCombatConfigIDForSpecGroup) then return nil end
    local ok, groups, configID = pcall(function()
        local configID = C_SpecializationInfo.GetCombatConfigIDForSpecGroup(
            C_SpecializationInfo.GetActiveSpecGroup())
        local config = configID and C_Traits.GetConfigInfo(configID)
        local treeID = config and config.treeIDs and config.treeIDs[1]
        if not treeID then return nil end
        local groups = C_Traits.GetGroupDisplayInfoByTreeID(treeID)
        table.sort(groups, function(a, b) return a.orderIndex < b.orderIndex end)
        return groups, configID
    end)
    if ok and groups then return groups, configID end
end
ns.TraitGroups = TraitGroups

-- Devuelve los puntos de la rama o nil si el cliente no lo soporta.
local function TraitPoints(tab)
    local groups, configID = TraitGroups()
    if not groups then return nil end
    local ok, points = pcall(function()
        local group = groups[tab]
        if not group then return nil end
        local info = C_Traits.GetGroupCurrencyInfo(configID, { group.groupID })[1]
        local currency = info and info.currencyInfos and info.currencyInfos[1]
        return currency and tonumber(Clean(currency.spent)) or 0
    end)
    return ok and points or nil
end

local function TabPoints(tab)
    local traits = TraitPoints(tab)
    if traits then return traits end
    local total = 0
    local okCount, count = pcall(GetNumTalents, tab)
    count = okCount and tonumber(Clean(count)) or 0
    for index = 1, count do
        local ok, _, _, _, _, rank = pcall(GetTalentInfo, tab, index)
        total = total + (ok and tonumber(Clean(rank)) or 0)
    end
    if total > 0 then return total end
    -- Plan B: la API de especializaciones (puntos en 7ª posicion)
    local ok, _, _, _, _, _, _, points = pcall(C_SpecializationInfo.GetSpecializationInfo, tab)
    return ok and tonumber(Clean(points)) or 0
end
ns.TabPoints = TabPoints

-- Build elegida en la ventana de talentos (UI/TalentPlanner.lua): su rama, por grupo
-- de talentos (principal / secundario). nil = sin elegir, 0 = no marcar talentos.
local function ActiveGroup()
    local ok, group = pcall(function() return C_SpecializationInfo.GetActiveSpecGroup() end)
    return ok and tonumber(Clean(group)) or 1
end

local function Plans()
    if not ns.char then return {} end
    -- Antes de 1.09 sin publicar era un numero: se descarta
    if type(ns.char.talentPlan) ~= "table" then ns.char.talentPlan = {} end
    return ns.char.talentPlan
end

function ns.GetPlan() return Plans()[ActiveGroup()] end
function ns.SetPlan(spec) Plans()[ActiveGroup()] = spec end

-- La rama de la build elegida (las hibridas, como Shockprot con mas puntos en Sagrado,
-- se juegan con la rama de la build); si no, la de mas puntos; sin puntos, la primera
local function DetectSpec()
    local plan = ns.GetPlan()
    if plan and ns.Rotations[ns.class] and ns.Rotations[ns.class][plan] then return plan end
    local best, bestPoints = 1, 0
    for index = 1, 3 do
        local points = TabPoints(index)
        if points > bestPoints then
            best, bestPoints = index, points
        end
    end
    return best
end

-- El perfil propio en uso para esa rama (nil = la recomendada o perfil vacio)
local function CustomProfile(index)
    local custom = ns.char.custom[index]
    local profile = custom and custom.active and custom.profiles[custom.active]
    return profile and #profile.rules > 0 and profile or nil
end

-- Los datos traen el nombre de cada rama en ingles: se cambia por el del juego, en su
-- idioma (el de la ventana de talentos; en clientes sin C_Traits, GetTalentTabInfo)
local function LocalizeSpecNames(specs)
    local groups = TraitGroups()
    for index, spec in ipairs(specs or {}) do
        local name = groups and groups[index] and Clean(groups[index].displayName)
        if not name and GetTalentTabInfo then
            local ok, tabName = pcall(GetTalentTabInfo, index)
            name = ok and Clean(tabName)
        end
        if type(name) == "string" and name ~= "" then spec.name = name end
    end
end

-- Una rama de tanque en solitario usa la de dano que indique (spec.solo)
local function LoadRotation()
    local specs = ns.Rotations[ns.class]
    LocalizeSpecNames(specs)
    ns.spec = DetectSpec()
    local spec = specs and specs[ns.spec]
    ns.specName = spec and spec.name
    local profile = CustomProfile(ns.spec)
    rules = profile and profile.rules
    if profile then
        ns.specName = (ns.specName or "?") .. " (" .. format(L.PROFILE_IN_USE, profile.name) .. ")"
    else
        if spec and spec.solo and not IsInGroup() then
            spec = specs[spec.solo]
            ns.specName = ns.specName .. " -> " .. spec.name .. " (solo)"
        end
        rules = spec and spec.rules
    end
    heals = ns.Heals[ns.class] or {}
    kicks = ns.Interrupts[ns.class] or {}
    ns.State.CacheSpellbook()
    ns.State.SetTracking(ns.Engine.TrackIndex(ns.Engine.Join(rules or {}, heals)))
    ns.Display.Refresh()
    ns.Guide.Refresh() -- talentos o hechizos nuevos con la guia abierta
end
ns.LoadRotation = LoadRotation

-- ------------------------------------------
-- Ajustes: todo en RotationGuideAccountDB (de la cuenta), un bloque por personaje
-- ------------------------------------------
--   chars["Nombre - Reino"] = { class, level, accountWide, custom, <ajustes> }
--   shared = <ajustes> que usan los personajes con accountWide
-- Los perfiles del editor (custom) son de la clase: siempre del personaje.
local function Copy(value)
    return type(value) == "table" and { unpack(value) } or value
end

local function FillDefaults(db)
    for key, value in pairs(DEFAULTS) do
        if db[key] == nil then db[key] = Copy(value) end
    end
end

-- Cambia ns.db a los ajustes de la cuenta o a los del personaje. La primera vez
-- que se activa, los de la cuenta empiezan siendo una copia de los de este personaje.
function ns.SetAccountWide(on)
    local account, char = RotationGuideAccountDB, ns.char
    char.accountWide = on or nil
    if on and not account.shared then
        account.shared = {}
        for key in pairs(DEFAULTS) do account.shared[key] = Copy(char[key]) end
    end
    ns.db = on and account.shared or char
    FillDefaults(ns.db)
end

local function LoadSettings()
    RotationGuideAccountDB = RotationGuideAccountDB or {}
    local account = RotationGuideAccountDB
    account.chars = account.chars or {}
    local key = UnitName("player") .. " - " .. GetRealmName()
    -- Hasta 1.08 se guardaba por personaje (RotationGuideDB): pasa a la cuenta
    if not account.chars[key] and type(RotationGuideDB) == "table" then
        account.chars[key] = RotationGuideDB
    end
    RotationGuideDB = nil
    local char = account.chars[key] or {}
    account.chars[key] = char
    FillDefaults(char)
    -- Version 2: la tecla sale activada por defecto (ajustes viejos la tenian apagada)
    if (char.schema or 0) < 2 then
        char.keybind = true
        char.schema = 2
    end
    char.custom = char.custom or {}
    ns.class = select(2, UnitClass("player"))
    char.class, char.level = ns.class, UnitLevel("player")
    ns.char = char
    ns.SetAccountWide(char.accountWide)
end

local elapsed = 0
local ticker = CreateFrame("Frame")
ticker:SetScript("OnUpdate", function(_, delta)
    elapsed = elapsed + delta
    if elapsed < INTERVAL then return end
    elapsed = 0
    local spellID, healID, kickID
    if rules and ns.db.enabled then
        spellID = ns.Engine.Next(rules, ns.State)
        healID = ns.db.healAt > 0 and ns.Engine.Next(heals, ns.State, true) or nil
        kickID = ns.db.interrupt and ns.Engine.Next(kicks, ns.State) or nil
    end
    ns.nextSpell, ns.nextHeal = spellID, healID
    ns.Display.Show(spellID)
    ns.Display.ShowHeal(healID)
    ns.Display.ShowInterrupt(kickID)
end)

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("SPELLS_CHANGED")
events:RegisterEvent("CHARACTER_POINTS_CHANGED")
events:RegisterEvent("PLAYER_TALENT_UPDATE")
events:RegisterEvent("TRAIT_CONFIG_UPDATED")
events:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED") -- principal / secundario: cada uno con su build
events:RegisterEvent("ACTIONBAR_SLOT_CHANGED")
events:RegisterEvent("UPDATE_BINDINGS")
pcall(events.RegisterEvent, events, "INPUT_DEVICE_INTERFACE_TRANSITION") -- interfaz de mando o de teclado: otras barras
events:RegisterEvent("UPDATE_MACROS")
pcall(events.RegisterEvent, events, "UPDATE_MULTI_CAST_ACTIONBAR") -- barra de totems del chaman
events:RegisterEvent("UPDATE_SHAPESHIFT_FORMS")
events:RegisterEvent("PLAYER_TARGET_CHANGED")
events:RegisterEvent("PLAYER_REGEN_ENABLED")
events:RegisterEvent("PLAYER_DEAD")
events:RegisterEvent("GROUP_ROSTER_UPDATE")
events:RegisterEvent("PLAYER_LEVEL_UP")
events:RegisterUnitEvent("UNIT_SPELLCAST_SUCCEEDED", "player")

events:SetScript("OnEvent", function(_, event, arg1, _, arg3)
    if event == "ADDON_LOADED" then
        if arg1 ~= ADDON_NAME then return end
        LoadSettings()
    elseif event == "PLAYER_LEVEL_UP" then
        if ns.char then ns.char.level = arg1 end
        -- Hechizos que ya se pueden aprender; en este evento UnitLevel aun da el nivel viejo
        C_Timer.After(1, ns.Guide.Refresh)
    elseif event == "PLAYER_LOGIN" or event == "SPELLS_CHANGED"
        or event == "CHARACTER_POINTS_CHANGED" or event == "PLAYER_TALENT_UPDATE"
        or event == "TRAIT_CONFIG_UPDATED" or event == "ACTIVE_TALENT_GROUP_CHANGED"
        or event == "GROUP_ROSTER_UPDATE" then
        if ns.db then LoadRotation() end
    elseif event == "ACTIONBAR_SLOT_CHANGED" or event == "UPDATE_MACROS" or event == "UPDATE_MULTI_CAST_ACTIONBAR"
        or event == "UPDATE_SHAPESHIFT_FORMS" or event == "UPDATE_BINDINGS" then
        ns.Display.Refresh()
    elseif event == "INPUT_DEVICE_INTERFACE_TRANSITION" then
        C_Timer.After(1, ns.Display.Refresh) -- las barras se montan despues del evento
    elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
        ns.State.OnCast(arg3)
    elseif event == "PLAYER_TARGET_CHANGED" then
        ns.State.OnTargetChanged()
    elseif event == "PLAYER_REGEN_ENABLED" then
        ns.State.ForgetTargets()
    elseif event == "PLAYER_DEAD" then
        ns.State.ForgetAll()
    end
end)

-- ------------------------------------------
-- /rg
-- ------------------------------------------
local function Toggle(key, onText, offText)
    ns.db[key] = not ns.db[key]
    Print(ns.db[key] and onText or offText)
end

SLASH_ROTATIONGUIDE1 = "/rg"
SLASH_ROTATIONGUIDE2 = "/rotationguide"
SlashCmdList.ROTATIONGUIDE = function(message)
    local command, value = strlower(strtrim(message or "")):match("^(%S*)%s*(.-)$")
    if command == "" or command == "config" then
        ns.OpenOptions()
    elseif command == "toggle" then
        Toggle("enabled", L.ON, L.OFF)
    elseif command == "single" then
        Toggle("forceSingle", L.SINGLE_ON, L.SINGLE_OFF)
    elseif command == "icon" then
        Toggle("icon", L.ICON_ON, L.ICON_OFF)
    elseif command == "interrupt" or command == "kick" then
        Toggle("interrupt", L.INTERRUPT_ON, L.INTERRUPT_OFF)
    elseif command == "glow" then
        Toggle("glow", L.GLOW_ON, L.GLOW_OFF)
        ns.Display.Refresh()
    elseif command == "lock" then
        Toggle("locked", L.LOCKED, L.UNLOCKED)
        ns.Display.PlaceIcon()
    elseif command == "reset" then
        ns.db.point = { unpack(DEFAULTS.point) }
        ns.Display.PlaceIcon()
        Print(L.RESET)
    elseif command == "heal" then
        local percent = tonumber(value)
        if percent and percent >= 0 and percent <= 100 then
            ns.db.healAt = math.floor(percent)
        end
        Print(ns.db.healAt > 0 and format(L.HEAL_AT, ns.db.healAt) or L.HEAL_OFF)
    elseif command == "editor" then
        ns.Editor.Open()
    elseif command == "guide" or command == "guia" then
        ns.Guide.Open()
    elseif command == "status" then
        local points = ns.TabPoints(1) .. "/" .. ns.TabPoints(2) .. "/" .. ns.TabPoints(3)
        Print(format(L.STATUS, ns.class or "?", ns.specName or L.NO_ROTATION, points, ns.State.Targets()))
    else
        Print(L.HELP)
    end
end
