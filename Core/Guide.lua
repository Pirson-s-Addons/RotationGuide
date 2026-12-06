local ADDON_NAME, ns = ...

-- ==========================================
-- GUIA (logica): por que de cada paso y que poner en las barras
-- ==========================================
-- Solo usa ns.State (Known, NameOf) y ns.L: se prueba en Tests/engine.lua.
-- La ventana esta en UI/Guide.lua.

local Guide = {}
ns.Guide = Guide

-- Raciales: si no son de tu raza no se listan (un talento aun no aprendido si)
local RACIAL = {
    [20572] = true, [20554] = true, [20594] = true, [1259799] = true, [1259823] = true,
    [10797] = true, [9035] = true, [13908] = true, [18137] = true, [2652] = true, [1277324] = true,
}

-- Formas de druida (las unicas reglas con form): cada una tiene su propia barra 1
local FORM_SPELL = { [1] = 768, [5] = 5487, [31] = 24858 }

-- Oso y oso temible comparten barra; nil = vale en cualquier forma
local function FormKey(rule)
    return rule.form == 8 and 5 or rule.form
end

function Guide.FormName(form)
    if form == 0 then return ns.L.GUIDE_NO_FORM end
    return ns.State.NameOf(FORM_SPELL[form] or 0) or ("#" .. form)
end

-- Una frase por condicion de la regla (campos de Core/Engine.lua)
function Guide.Explain(rule)
    local L, NameOf = ns.L, ns.State.NameOf
    local parts = {}
    local function Add(text, ...) parts[#parts + 1] = string.format(text, ...) end
    if rule.stealth then Add(L.WHY_STEALTH) end
    if rule.ooc then Add(L.WHY_OOC) end
    if rule.notForm then Add(L.WHY_STANCE) end
    if rule.missing then
        Add(rule.on == "player" and L.WHY_BUFF or L.WHY_DEBUFF)
        if type(rule.missing) == "table" and #rule.missing > 1 then Add(L.WHY_ONE_OF) end
    end
    if rule.stacksBelow then Add(L.WHY_STACKS, rule.stacksBelow) end
    if rule.has then
        local proc = NameOf(rule.has) or "?"
        if rule.hasStacks then Add(L.WHY_PROC_STACKS, proc, rule.hasStacks) else Add(L.WHY_PROC, proc) end
    end
    if rule.cp then Add(L.WHY_CP, rule.cp) end
    if rule.aoe then Add(L.WHY_AOE, rule.aoe) end
    if rule.single then Add(L.WHY_SINGLE) end
    if rule.melee == true then Add(L.WHY_MELEE) elseif rule.melee == false then Add(L.WHY_RANGED) end
    if rule.elite then Add(L.WHY_ELITE) end
    if rule.lowMana then Add(L.WHY_LOWMANA) end
    if rule.group == true then Add(L.WHY_GROUP) elseif rule.group == false then Add(L.WHY_SOLO) end
    if rule.noPet then Add(L.WHY_NOPET) end
    if rule.noImbue then Add(L.WHY_IMBUE) end
    if rule.ifUnknown then Add(L.WHY_UNTIL, NameOf(rule.ifUnknown) or "?") end
    return #parts > 0 and table.concat(parts, " ") or L.WHY_ALWAYS
end

-- Como en WhatsTraining, pero con la API en vez de tablas de niveles:
--   "known"            ya lo tienes
--   "learn", nivel     tu nivel ya llega: compralo en tu instructor (verde)
--   "level", nivel     aun no: se aprende a ese nivel (gris)
--   "other"            no lo da el instructor (talento, mision...) (gris)
function Guide.Status(id)
    if ns.State.Known(id) then return "known" end
    local ok, level = pcall(C_Spell.GetSpellLevelLearned, id)
    level = ok and tonumber(ns.Clean(level)) or 0
    if level <= 0 then return "other" end
    return level <= UnitLevel("player") and "learn" or "level", level
end

-- Hechizos de la rotacion y las curas que ya puedes comprar, sin repetir ni raciales
function Guide.Learnable(rules, heals)
    local ids, seen = {}, {}
    for _, list in ipairs({ rules or {}, heals or {} }) do
        for _, rule in ipairs(list) do
            local id = rule.spell
            if not seen[id] and not RACIAL[id] and Guide.Status(id) == "learn" then
                ids[#ids + 1] = id
            end
            seen[id] = true
        end
    end
    return ids
end

-- Pasos a mostrar: { spell, known, text }. La misma regla repetida en varias
-- formas (druida) sale una vez; las raciales de otra raza no salen.
function Guide.Steps(rules)
    local steps, seen = {}, {}
    for _, rule in ipairs(rules or {}) do
        local text = Guide.Explain(rule)
        local known = ns.State.Known(rule.spell)
        local key = rule.spell .. text
        if not seen[key] and (known or not RACIAL[rule.spell]) then
            seen[key] = true
            steps[#steps + 1] = { spell = rule.spell, known = known, text = text }
        end
    end
    return steps
end

-- 1 rotacion, 2 cooldowns, 3 area, 4 preparacion (buffs, mascota), 5 mana, 6 defensivos
local function Kind(rule)
    if rule.elite then return 2 end
    if rule.aoe then return 3 end
    if rule.ooc or (rule.missing and rule.on == "player") then return 4 end
    if rule.lowMana then return 5 end
    return 1
end

local SLOTS = 12

-- Barras sugeridas, solo con hechizos conocidos (rango mas alto):
-- { { form = false | id de forma, bars = { { id, ... }, ... } }, ... }
-- La barra 1 es la rotacion en orden de prioridad; lo demas sigue de 12 en 12.
function Guide.Bars(rules, heals)
    local all = {}
    for _, rule in ipairs(rules or {}) do all[#all + 1] = { rule = rule, kind = Kind(rule) } end
    for _, rule in ipairs(heals or {}) do all[#all + 1] = { rule = rule, kind = 6 } end

    -- Formas por orden de aparicion, primero las de combate (Feral: gato antes que "sin forma")
    local forms, seenForm = {}, {}
    for pass = 1, 2 do
        for _, entry in ipairs(all) do
            local form = FormKey(entry.rule)
            if form and not seenForm[form] and (pass == 2 or not entry.rule.ooc) then
                seenForm[form] = true
                forms[#forms + 1] = form
            end
        end
    end
    if #forms == 0 then forms[1] = false end

    local groups = {}
    for _, form in ipairs(forms) do
        -- Tipo mas bajo por hechizo: Multidisparo de area y tambien de relleno va a la rotacion
        local best, order = {}, {}
        for _, entry in ipairs(all) do
            local rule, key = entry.rule, FormKey(entry.rule)
            -- Mono sobra en la barra en cuanto conoces Halcon
            local replaced = rule.ifUnknown and ns.State.Known(rule.ifUnknown)
            local id = (key == nil or key == form) and not replaced and ns.State.Known(rule.spell)
            if id then
                if not best[id] then order[#order + 1] = id end
                best[id] = math.min(best[id] or 9, entry.kind)
            end
        end
        local list, core = {}, 0
        for kind = 1, 6 do
            for _, id in ipairs(order) do
                if best[id] == kind then list[#list + 1] = id end
            end
            if kind == 1 then core = #list end
        end
        if #list > 0 then
            local bars, first = {}, math.min(core, SLOTS)
            if first == 0 then first = math.min(#list, SLOTS) end
            local bar = {}
            for i, id in ipairs(list) do
                bar[#bar + 1] = id
                if #bar == (#bars == 0 and first or SLOTS) or i == #list then
                    bars[#bars + 1] = bar
                    bar = {}
                end
            end
            groups[#groups + 1] = { form = form, bars = bars }
        end
    end
    return groups
end

-- Resumen de la rama en el idioma del cliente; {id} se cambia por el nombre del hechizo
function Guide.Summary(class, index)
    local texts = ns.GuideText[class] and ns.GuideText[class][index]
    if not texts then return nil end
    local text = texts[ns.L.GUIDE_LANG] or texts.en
    return (text:gsub("{(%d+)}", function(id)
        return "|cff7a1a03" .. (ns.State.NameOf(tonumber(id)) or "?") .. "|r" -- granate: se lee sobre el pergamino
    end))
end

-- Plan de talentos para la ventana de talentos (UI/TalentPlanner.lua): los pasos de la
-- build que aun faltan, en orden. rankOf(spell) = rango que ya tiene (con lo que esta
-- sin aplicar); budget = puntos que puede gastar ya. Cada paso: { spell, n (1 = el
-- siguiente), need (puntos que poner), target (rango al acabar), first (nivel), now }.
-- Si un talento sale en varios pasos, solo el primero que falte.
function Guide.TalentPlan(order, rankOf, budget)
    local plan, rank, seen, spent = {}, {}, {}, 0
    for _, step in ipairs(order) do
        local spell, target = step[2], step[3]
        local first = 10 + spent
        spent = spent + target - (rank[spell] or 0)
        rank[spell] = target
        local need = target - (rankOf(spell) or 0)
        if need > 0 and not seen[spell] then
            seen[spell] = true
            plan[#plan + 1] = { spell = spell, n = #plan + 1, need = need, target = target,
                first = first, now = budget > 0 }
            budget = budget - need
        end
    end
    return plan
end
