-- Comprobaciones del motor y de los datos, fuera del juego (Lua 5.1).
-- Se lanza desde Tests/run.py, que antes compila todos los .lua.

local ns = {}
local function load(path) assert(loadfile(path))("RotationGuide", ns) end

load("Core/Engine.lua")
load("Core/Custom.lua")
for _, class in ipairs({ "Warrior", "Rogue", "Hunter", "Mage", "Warlock", "Priest", "Paladin", "Shaman", "Druid" }) do
    load("Data/" .. class .. ".lua")
end

local fails = 0
local function check(ok, text)
    if not ok then fails = fails + 1; print("FALLO: " .. text) end
end

-- 1) Datos: 9 clases x 3 ramas, reglas con spell numerico y campos conocidos
local FIELDS = { spell = 1, aura = 1, on = 1, dur = 1, max = 1, missing = 1, has = 1, hasStacks = 1, stacksBelow = 1,
    cp = 1, aoe = 1, single = 1, melee = 1, form = 1, notForm = 1, stealth = 1, lowMana = 1, ifUnknown = 1,
    ooc = 1, elite = 1, noPet = 1, group = 1, noImbue = 1 }
local function CheckRule(rule, where)
    check(type(rule.spell) == "number", where .. ": spell no numerico")
    check(rule.on == nil or rule.on == "player" or rule.on == "target", where .. ": on invalido")
    for key in pairs(rule) do check(FIELDS[key], where .. ": campo desconocido " .. key) end
    -- En combate la API de auras se oculta: sin dur, una condicion de aura
    -- solo funciona fuera de combate (reglas ooc)
    if (rule.missing or rule.stacksBelow) and not rule.ooc then
        check(rule.dur, where .. ": missing/stacksBelow sin dur")
    end
end
local specs = 0
for class, list in pairs(ns.Rotations) do
    for index = 1, 3 do
        local spec = list[index]
        check(spec and spec.name and #spec.rules > 0, class .. " rama " .. index .. " sin reglas")
        specs = specs + 1
        for n, rule in ipairs(spec and spec.rules or {}) do
            CheckRule(rule, class .. "/" .. spec.name .. " regla " .. n)
        end
        check(spec.solo == nil or list[spec.solo], class .. "/" .. spec.name .. ": solo apunta a una rama inexistente")
    end
    check(type(ns.Heals[class]) == "table", class .. " sin lista de curas")
    for n, rule in ipairs(ns.Heals[class] or {}) do
        CheckRule(rule, class .. "/curas regla " .. n)
        check(not rule.ooc, class .. "/curas regla " .. n .. ": una cura no es ooc")
    end
end
check(specs == 27, "se esperaban 27 ramas, hay " .. specs)

-- 2) Motor con un estado falso
local function State(over)
    local S = {
        known = { [1] = 1, [2] = 2, [3] = 3 }, ready = { [1] = true, [2] = true, [3] = true },
        auras = {}, stacks = {}, form = 0, targets = 1, melee = true, cp = 0,
        combat = true, enemy = true, elite = false, pet = true, group = false, imbued = false,
    }
    for k, v in pairs(over or {}) do S[k] = v end
    S.Known = function(id) return S.known[id] end
    S.Ready = function(id) return S.ready[id] end
    S.AuraActive = function(id) return S.auras[id] == true end
    S.Stacks = function(id) return S.stacks[id] or 0 end
    S.Form = function() return S.form end
    S.Stealthed = function() return false end
    S.Targets = function() return S.targets end
    S.InMelee = function() return S.melee end
    S.ComboPoints = function() return S.cp end
    S.LowMana = function() return false end
    S.InCombat = function() return S.combat end
    S.HasEnemy = function() return S.enemy end
    S.Elite = function() return S.elite end
    S.HasPet = function() return S.pet end
    S.InGroup = function() return S.group end
    S.WeaponImbued = function() return S.imbued end
    S.TotemSlot = function(id) return S.totems and S.totems[id] end
    S.TotemFor = function(slot, id) if not S.placed[slot] then return S.bar[slot] or id end end
    return S
end
local Next = ns.Engine.Next
local rules = { { spell = 1, missing = true, dur = 10 }, { spell = 2, cp = 3 }, { spell = 3 } }

check(Next(rules, State()) == 1, "sin aura debe recomendar la regla 1")
check(Next(rules, State({ auras = { [1] = true } })) == 3, "con aura y 0 combo salta a la 3")
check(Next(rules, State({ auras = { [1] = true }, cp = 3 })) == 2, "con 3 combo toca la 2")
check(Next(rules, State({ ready = { [3] = true } })) == 3, "lo que no esta listo se salta")
check(Next(rules, State({ known = {} })) == nil, "sin hechizos conocidos no hay recomendacion")
check(Next({ { spell = 1, melee = false }, { spell = 2 } }, State({ melee = nil })) == 2, "distancia desconocida no cumple melee=false")
check(Next({ { spell = 1, aoe = 2 }, { spell = 2, single = true } }, State({ targets = 3 })) == 1, "aoe con 3 enemigos")
check(Next({ { spell = 1, missing = { 7, 8 } }, { spell = 2 } }, State({ auras = { [8] = true } })) == 2, "missing de lista")
check(Next({ { spell = 1, ifUnknown = 2 }, { spell = 3 } }, State()) == 3, "ifUnknown con el hechizo conocido")
check(Next({ { spell = 1, has = 9, hasStacks = 3 }, { spell = 2 } }, State({ auras = { [9] = true }, stacks = { [9] = 2 } })) == 2, "hasStacks sin llegar")
check(Next({ { spell = 1, has = 9, hasStacks = 3 }, { spell = 2 } }, State({ auras = { [9] = true }, stacks = { [9] = 3 } })) == 1, "hasStacks lleno")
check(Next({ { spell = 1, stacksBelow = 5, dur = 1 }, { spell = 2 } }, State({ stacks = { [1] = 5 } })) == 2, "stacksBelow lleno")

-- Totems (1 y 2 son del elemento 1): cualquiera puesto vale; se pide el de la barra del jugador
local totem = { { spell = 1, missing = true, dur = 10 }, { spell = 3 } }
check(Next(totem, State({ totems = { [1] = 1 }, placed = {}, bar = {} })) == 1, "totem: elemento libre")
check(Next(totem, State({ totems = { [1] = 1 }, placed = {}, bar = { 2 } })) == 2, "totem: el de la barra del jugador")
check(Next(totem, State({ totems = { [1] = 1 }, placed = { true }, bar = {} })) == 3, "totem: otro del mismo elemento no frena")
check(Next({ { spell = 1 }, { spell = 3 } }, State({ totems = { [1] = 1 }, placed = { true }, bar = {} })) == 1,
    "totem sin missing (Marea de mana): se pide aunque haya otro")

-- Situaciones
local prep = { { spell = 1, ooc = true, missing = true }, { spell = 2, noPet = true, ooc = true }, { spell = 3 } }
check(Next(prep, State({ combat = false, enemy = false })) == 1, "fuera de combate y sin objetivo: buff")
check(Next(prep, State({ combat = false, enemy = false, auras = { [1] = true }, pet = false })) == 2, "sin mascota: invocarla")
check(Next(prep, State({ combat = false, enemy = false, auras = { [1] = true } })) == nil, "sin objetivo no hay rotacion")
check(Next(prep, State()) == 3, "en combate se ignoran las reglas ooc")
check(Next({ { spell = 1, elite = true }, { spell = 2 } }, State()) == 2, "cooldown guardado contra no elite")
check(Next({ { spell = 1, elite = true }, { spell = 2 } }, State({ elite = true })) == 1, "cooldown contra elite")
check(Next({ { spell = 1, group = true }, { spell = 2 } }, State()) == 2, "regla de grupo en solitario")
check(Next({ { spell = 1, noImbue = true, ooc = true } }, State({ combat = false, imbued = true })) == nil, "arma ya encantada")
check(Next({ { spell = 1 } }, State({ enemy = false }), true) == 1, "ungated: la cura no necesita enemigo")

-- TrackIndex: una entrada por regla con dur, aura por defecto el propio spell
local index = ns.Engine.TrackIndex({ { spell = 9, dur = 5 }, { spell = 9, aura = 4, dur = 3, max = 5, on = "player" }, { spell = 6 } })
check(#index[9] == 2 and index[9][1].aura == 9 and index[9][2].max == 5 and index[6] == nil, "TrackIndex")
check(#ns.Engine.TrackIndex({ { spell = 9, dur = 5, max = 5 }, { spell = 9, dur = 5, max = 5 } })[9] == 1, "TrackIndex: aura repetida una sola vez")

-- Rotaciones del jugador: exportar e importar ida y vuelta, y textos malos
local Custom = ns.Custom
local function Same(a, b)
    if type(a) ~= "table" or type(b) ~= "table" then return a == b end
    for k, v in pairs(a) do if not Same(v, b[k]) then return false end end
    for k in pairs(b) do if a[k] == nil then return false end end
    return true
end
for class, list in pairs(ns.Rotations) do
    for index, spec in ipairs(list) do
        local text = Custom.Encode(class, index, "Perfil de " .. spec.name, spec.rules)
        local c, i, rules, name = Custom.Decode(text)
        check(c == class and i == index and Same(rules, spec.rules) and name == "Perfil de " .. spec.name,
            "Custom: ida y vuelta " .. class .. " " .. index)
    end
end
local _, _, spaced, spacedName = Custom.Decode(" RG1:PRIEST:3: Juan  el\nbueno :589, dur=18 ,missing=y;\n 8092 ")
check(spaced and spaced[1].dur == 18 and spaced[2].spell == 8092 and spacedName == "Juan el bueno", "Custom: espacios y nombre")
check(Custom.Encode("PRIEST", 3, "a|cff:b;c", {}) == "RG1:PRIEST:3:acffbc:", "Custom: nombre sin separadores")
local _, _, parsed = Custom.Decode("RG1:WARLOCK:1::980,missing=980/603,melee=n,on=player")
check(parsed and parsed[1].missing[2] == 603 and parsed[1].melee == false and parsed[1].on == "player", "Custom: lista, false y texto")
for _, bad in ipairs({ "", "hola", "RG1:PRIEST:4:589", "RG1:PRIEST:3:", "RG1:PRIEST:3:abc",
    "RG1:PRIEST:3:589,foo=1", "RG1:PRIEST:3:589,dur=-1", "RG1:PRIEST:3:589,on=focus",
    "RG1:PRIEST:3:589,elite=1", "RG1:PRIEST:3:589,dur=inf", "RG1:PRIEST:3:" .. string.rep("1;", 81) }) do
    check(Custom.Decode((bad:gsub("^(RG1:%u+:%d:)", "%1x:"))) == nil, "Custom: deberia rechazar '" .. bad:sub(1, 30) .. "'")
end
check(Custom.Decode("RG1:PRIEST:3:" .. string.rep("n", 65) .. ":589") == nil, "Custom: nombre demasiado largo")
local copy = Custom.CopyRules({ { spell = 1, missing = { 2 } } })
check(copy[1].missing[1] == 2, "Custom: copia")

-- API publica: copias, no los datos internos
ns.State = { NameOf = function(id) return "spell" .. id end }
load("Core/API.lua")
local api = RotationGuideAPI
check(api.version == 1 and #api.GetClasses() == 9, "API: version y 9 clases")
local ret = api.GetRotation("PALADIN", 3)
check(ret and ret[1].spellID and ret[1].name == "spell" .. ret[1].spellID, "API: paso con id y nombre")
ret[1].conditions.dur = 999
if type(ret[1].conditions.missing) == "table" then ret[1].conditions.missing[1] = 0 end
local again = api.GetRotation("PALADIN", 3)
check(again[1].conditions.dur ~= 999 and again[1].conditions.missing[1] ~= 0, "API: devuelve copias")
check(api.GetSpecs("WARRIOR")[3].solo == 1 and api.GetRotation("NOPE", 1) == nil, "API: specs y clase inexistente")
check(#api.GetHeals("PRIEST") == 4, "API: curas")

-- Guia: textos, explicaciones y barras
load("Locales/enUS.lua")
load("Data/Guide.lua")
load("Data/Talents.lua")
load("Core/Guide.lua")
local Guide, L = ns.Guide, ns.L
for class, list in pairs(ns.Rotations) do
    -- Cada {id} del resumen tiene que salir en las reglas de su clase (pilla erratas)
    local ids = {}
    local function Collect(rule)
        for _, value in pairs(rule) do
            if type(value) == "number" then ids[value] = true end
            if type(value) == "table" then for _, id in ipairs(value) do ids[id] = true end end
        end
    end
    for _, spec in ipairs(list) do for _, rule in ipairs(spec.rules) do Collect(rule) end end
    for _, rule in ipairs(ns.Heals[class]) do Collect(rule) end
    for index = 1, 3 do
        local text = ns.GuideText[class] and ns.GuideText[class][index]
        check(text and text.en and text.es, class .. " rama " .. index .. ": falta el resumen en/es")
        for _, lang in ipairs({ "en", "es" }) do
            for id in ((text or {})[lang] or ""):gmatch("{(%d+)}") do
                check(ids[tonumber(id)], class .. " rama " .. index .. " " .. lang .. ": {" .. id .. "} no esta en sus reglas")
            end
        end
    end
end
for class, specs in pairs(ns.Talents) do
    for index, builds in pairs(specs) do
        check(ns.Rotations[class] and ns.Rotations[class][index], "Talents: " .. class .. " " .. index .. " no existe")
        for b, build in ipairs(builds) do
            local where = "Talents: " .. class .. " " .. index .. " build " .. b
            check(L["BUILD_" .. tostring(build.name)], where .. ": falta L.BUILD_" .. tostring(build.name))
            -- un punto por nivel del 10 al 60: como mucho 51, y cada rango sube
            local spent, taken = 0, {}
            for n, step in ipairs(build.order) do
                local tree, spell, rank = step[1], step[2], step[3]
                check(tree >= 1 and tree <= 3 and type(spell) == "number" and rank > (taken[spell] or 0),
                    where .. " entrada " .. n)
                spent = spent + rank - (taken[spell] or 0)
                taken[spell] = rank
            end
            check(spent >= 1 and spent <= 51, where .. ": " .. spent .. " puntos")
        end
    end
end

-- Plan de talentos: lo hecho no sale, un talento repetido solo una vez, y "ya" hasta gastar los puntos
local plan = Guide.TalentPlan({ { 1, 10, 3 }, { 1, 20, 2 }, { 1, 10, 5 }, { 2, 30, 1 } },
    function(spell) return ({ [10] = 3, [20] = 1 })[spell] end, 2)
check(#plan == 3 and plan[1].spell == 20 and plan[1].need == 1 and plan[1].first == 13 and plan[1].now
    and plan[2].spell == 10 and plan[2].need == 2 and plan[2].target == 5 and plan[2].first == 15 and plan[2].now
    and plan[3].spell == 30 and plan[3].n == 3 and plan[3].first == 17 and not plan[3].now,
    "Guide: plan de talentos")

ns.State.Known = function(id) return id < 100 and id or nil end
check(Guide.Summary("WARRIOR", 1):find("spell2457", 1, true), "Guide: el resumen cambia {id} por el nombre")
check(Guide.Explain({ spell = 1 }) == L.WHY_ALWAYS, "Guide: sin condiciones")
local why = Guide.Explain({ spell = 1, cp = 5, elite = true, has = 7, hasStacks = 3 })
check(why:find(string.format(L.WHY_CP, 5), 1, true) and why:find(L.WHY_ELITE, 1, true)
    and why:find(string.format(L.WHY_PROC_STACKS, "spell7", 3), 1, true), "Guide: explicacion con varias condiciones")

local steps = Guide.Steps({ { spell = 20572, elite = true }, { spell = 1 }, { spell = 1 }, { spell = 1, aoe = 2 }, { spell = 500 } })
check(#steps == 3 and steps[1].spell == 1 and steps[3].spell == 500 and not steps[3].known,
    "Guide: pasos sin repetir, racial ajena fuera, no aprendido dentro")

local groups = Guide.Bars({ { spell = 1, aoe = 2 }, { spell = 2 }, { spell = 1 }, { spell = 3, elite = true },
    { spell = 4, ooc = true }, { spell = 500 } }, { { spell = 5 } })
local bars = groups[1] and groups[1].bars
check(#groups == 1 and groups[1].form == false and #bars == 2, "Guide: un grupo sin formas, dos barras")
check(bars[1][1] == 1 and bars[1][2] == 2 and #bars[1] == 2, "Guide: barra 1 = rotacion (area que tambien es relleno)")
check(bars[2][1] == 3 and bars[2][2] == 4 and bars[2][3] == 5 and #bars[2] == 3, "Guide: barra 2 = cooldowns, buffs, defensivos; lo desconocido fuera")
check(#Guide.Bars({ { spell = 1, ifUnknown = 2 }, { spell = 2 } })[1].bars[1] == 1, "Guide: lo sustituido no va a la barra")
local many = {}
for id = 1, 14 do many[id] = { spell = id } end
local long = Guide.Bars(many)[1].bars
check(#long == 2 and #long[1] == 12 and #long[2] == 2, "Guide: barras de 12")
local druid = Guide.Bars({ { spell = 1, form = 0, ooc = true }, { spell = 2, form = 1 }, { spell = 3, form = 8 }, { spell = 4, form = 5 } },
    { { spell = 5 } })
check(#druid == 3 and druid[1].form == 1 and druid[2].form == 5 and druid[3].form == 0, "Guide: grupos por forma, combate primero")
check(#druid[2].bars[1] == 2 and druid[2].bars[2][1] == 5 and druid[3].bars[1][2] == 5, "Guide: oso y oso temible juntos; sin forma en todas")

-- Estado por nivel (como WhatsTraining): conocido, comprable, a nivel N, talento
ns.Clean = ns.Clean or function(v) return v end
C_Spell = C_Spell or {}
C_Spell.GetSpellLevelLearned = function(id) return ({ [200] = 10, [300] = 20, [20572] = 1 })[id] or 0 end
UnitLevel = function() return 10 end
check(Guide.Status(1) == "known", "Status: conocido")
local status, level = Guide.Status(200)
check(status == "learn" and level == 10, "Status: tu nivel llega, verde")
status, level = Guide.Status(300)
check(status == "level" and level == 20, "Status: nivel 20, gris")
check(Guide.Status(400) == "other", "Status: sin nivel (talento), gris")
local learn = Guide.Learnable({ { spell = 200 }, { spell = 300 }, { spell = 20572 }, { spell = 1 } }, { { spell = 200 } })
check(#learn == 1 and learn[1] == 200, "Learnable: solo lo comprable, sin repetir ni raciales")

print(fails == 0 and ("ENGINE OK (" .. specs .. " ramas)") or (fails .. " fallos"))
os.exit(fails == 0 and 0 or 1)
