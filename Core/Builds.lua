local ADDON_NAME, ns = ...
local L = ns.L

-- ==========================================
-- BUILDS DE TALENTOS PROPIAS (las del jugador e importadas)
-- ==========================================
-- Se guardan en la cuenta (RotationGuideAccountDB.builds[clase]) y salen bajo "Propias" en el
-- desplegable de la ventana de talentos y en la guia, despues de las de Data/Talents.lua.
-- Mismo formato que esas: order = { { rama, id del hechizo, rango al acabar }, ... }.
--
-- Entran pegando un enlace del calculador de Wowhead Forever (el formato del que salen las 90
-- builds: _project/talents/gen_talents.py, aqui pasado a Lua) o el codigo de otro jugador.
-- Se comparten por el chat como texto:
--   [RotationGuide: <nombre> - <autor>] RG:<clase>:<rama>:<enlace de Wowhead sin el dominio>
-- Con el addon, un filtro del chat lo cambia por un enlace (solo en tu pantalla: el servidor no
-- deja enviar enlaces de addon) que al pulsarlo la importa. Sin el addon se ve el texto.

local Builds = {}
ns.Builds = Builds

Builds.MAX_NAME = 40
local PREFIX = "vgakgd"         -- igual en todas las URL del calculador de Wowhead Forever
local MIN = "abcdefghjkmnpqrstvwzxyilou468-~!"   -- ORDER_HASH_POSITIONS de Wowhead: 1 punto
local MAX = "ABCDEFGHJKMNPQRSTVWZXYILOU579_^."   -- todos los puntos que le quedan
local MAX_POINTS = 51
local WOWHEAD = "https://www.wowhead.com/forever/talent-calc/"
local LINK = "addon:" .. ADDON_NAME .. ":build:"

-- ------------------------------------------
-- Guardadas: las de la cuenta, por clase
-- ------------------------------------------
local function Store(class)
    local account = RotationGuideAccountDB
    if not account then return {} end
    account.builds = account.builds or {}
    account.builds[class] = account.builds[class] or {}
    return account.builds[class]
end

-- Las propias de una rama, en el orden en que se guardaron
function Builds.Own(class, spec)
    local list = {}
    for _, build in ipairs(Store(class)) do
        if build.spec == spec then list[#list + 1] = build end
    end
    return list
end

-- Nombre sin lo que romperia el texto del chat o el enlace
local function CleanName(name)
    name = strtrim and strtrim(name or "") or (name or "")
    name = name:gsub("[|%[%]\n]", ""):sub(1, Builds.MAX_NAME)
    return name
end

-- Guarda (o sustituye la de mismo nombre en esa rama) y la devuelve
function Builds.Save(class, spec, name, author, order)
    name = CleanName(name)
    if name == "" then name = L.BUILD_DEFAULT_NAME end
    local store = Store(class)
    local build = { own = true, name = name, spec = spec, author = author, order = order }
    for i, old in ipairs(store) do
        if old.spec == spec and old.name == name then
            store[i] = build
            return build
        end
    end
    store[#store + 1] = build
    return build
end

function Builds.Delete(class, build)
    local store = Store(class)
    for i = #store, 1, -1 do
        if store[i] == build then table.remove(store, i) end
    end
end

-- ------------------------------------------
-- Elegida en cada rama: numero = de Data/Talents.lua, texto = el nombre de una propia
-- ------------------------------------------
function Builds.Label(build)
    return build.own and build.name or L["BUILD_" .. build.name]
end

-- Las de la rama: primero las del addon y despues las propias
function Builds.List(spec)
    local list = {}
    local official = ns.Talents[ns.class] and ns.Talents[ns.class][spec]
    for _, build in ipairs(official or {}) do list[#list + 1] = build end
    for _, build in ipairs(Builds.Own(ns.class, spec)) do list[#list + 1] = build end
    return list
end

function Builds.Selected(spec)
    local list = Builds.List(spec)
    local key = ns.char and ns.char.talentBuild and ns.char.talentBuild[spec]
    if type(key) == "string" then
        for _, build in ipairs(list) do
            if build.own and build.name == key then return build end
        end
    end
    local official = ns.Talents[ns.class] and ns.Talents[ns.class][spec]
    return official and official[type(key) == "number" and official[key] and key or 1] or list[1]
end

function Builds.IsSelected(spec, build)
    return Builds.Selected(spec) == build
end

-- Solo la recuerda: quien la elige decide si ademas cambia la rama (ns.TalentPlanner.Choose)
function Builds.Remember(spec, build)
    if not ns.char then return end
    ns.char.talentBuild = ns.char.talentBuild or {}
    if build.own then
        ns.char.talentBuild[spec] = build.name
    else
        local official = ns.Talents[ns.class][spec]
        for i, b in ipairs(official) do
            if b == build then ns.char.talentBuild[spec] = i end
        end
    end
end

-- ------------------------------------------
-- Enlaces de Wowhead: puntos por rama ("0532-05-") y, tras "/", el orden
-- ------------------------------------------
local function Points(class, text)
    local trees = ns.TalentTrees[class]
    local points, tree = {}, 0
    for part in (text .. "-"):gmatch("([^%-]*)%-") do
        tree = tree + 1
        if tree > 3 then return nil end
        points[tree] = {}
        for i = 1, #part do
            local talent = trees[tree][i]
            local n = tonumber(part:sub(i, i))
            if not (talent and n and n <= talent[2]) then return nil end
            points[tree][i] = n
        end
    end
    for t = 1, 3 do
        points[t] = points[t] or {}
        for i = 1, #trees[t] do points[t][i] = points[t][i] or 0 end
    end
    return points
end

-- readOrderHash de Wowhead: un digito (0-2) elige rama; minuscula = 1 punto, mayuscula = el resto
local function ReadOrder(hash, points)
    local order, tree, planned = {}, nil, {}
    for ch in hash:gmatch(".") do
        local digit = tonumber(ch)
        if digit and digit < 3 then
            tree = digit + 1
        else
            local index = MIN:find(ch, 1, true)
            local count = 1
            if not index then
                index = MAX:find(ch, 1, true)
                if not (index and tree) then return nil end
                count = points[tree][index] - (planned[tree .. ":" .. index] or 0)
            end
            if not tree or count < 1 then return nil end
            local key = tree .. ":" .. index
            planned[key] = (planned[key] or 0) + count
            for _ = 1, count do order[#order + 1] = { tree, index } end
        end
    end
    return order
end

-- Sin orden en el enlace: la rama con mas puntos primero, en el orden del calculador (fila a fila)
local function InventOrder(points)
    local trees = { 1, 2, 3 }
    local function Sum(t) local n = 0 for _, p in ipairs(points[t]) do n = n + p end return n end
    table.sort(trees, function(a, b) return Sum(a) > Sum(b) or (Sum(a) == Sum(b) and a < b) end)
    local order = {}
    for _, t in ipairs(trees) do
        for i, n in ipairs(points[t]) do
            for _ = 1, n do order[#order + 1] = { t, i } end
        end
    end
    return order
end

-- Un punto por entrada -> { rama, hechizo, rango al acabar }, juntando los seguidos
local function Runs(class, order)
    local trees, runs, rank = ns.TalentTrees[class], {}, {}
    for _, point in ipairs(order) do
        local t, i = point[1], point[2]
        local key = t .. ":" .. i
        rank[key] = (rank[key] or 0) + 1
        local last = runs[#runs]
        local spell = trees[t][i][1]
        if last and last[1] == t and last[2] == spell then
            last[3] = rank[key]
        else
            runs[#runs + 1] = { t, spell, rank[key] }
        end
    end
    return runs
end

-- Cuerpo del enlace ("vgakgd..._t0/...") -> order, o nil si no es valido
function Builds.FromWowhead(class, body)
    if not (ns.TalentTrees[class] and body) then return nil end
    -- Tras "_t" puede venir mas ("_t5_l58": nivel...), que no cuenta; el orden va tras "/"
    local pointsText, hash = body:match("^" .. PREFIX .. "([%d%-]*)_t[^/]*/?(%S*)$")
    if not pointsText then
        pointsText = body:match("^" .. PREFIX .. "([%d%-]*)$")
        hash = ""
    end
    local points = pointsText and Points(class, pointsText)
    if not points then return nil end
    local order = hash ~= "" and ReadOrder(hash, points) or InventOrder(points)
    if not order or #order == 0 or #order > MAX_POINTS then return nil end
    -- El orden tiene que gastar justo los puntos del enlace
    local got = {}
    for _, point in ipairs(order) do
        local key = point[1] .. ":" .. point[2]
        got[key] = (got[key] or 0) + 1
    end
    for t = 1, 3 do
        for i, n in ipairs(points[t]) do
            if (got[t .. ":" .. i] or 0) ~= n then return nil end
        end
    end
    return Runs(class, order)
end

-- order -> cuerpo del enlace, con el orden (el que lee el calculador)
function Builds.ToWowhead(class, order)
    local trees = ns.TalentTrees[class]
    local index = {}
    for t, tree in ipairs(trees) do
        for i, talent in ipairs(tree) do index[talent[1]] = { t, i } end
    end
    local points = { {}, {}, {} }
    local hash, tree, rank = {}, nil, {}
    for _, step in ipairs(order) do
        local where = index[step[2]]
        if where then
            local t, i = where[1], where[2]
            points[t][i] = step[3]
        end
    end
    for _, step in ipairs(order) do
        local where = index[step[2]]
        if where then
            local t, i = where[1], where[2]
            local key = t .. ":" .. i
            local count = step[3] - (rank[key] or 0)
            rank[key] = step[3]
            if count > 0 then
                if tree ~= t then
                    hash[#hash + 1] = tostring(t - 1)
                    tree = t
                end
                if count > 1 and step[3] == points[t][i] then
                    hash[#hash + 1] = MAX:sub(i, i)
                else
                    hash[#hash + 1] = MIN:sub(i, i):rep(count)
                end
            end
        end
    end
    local parts = {}
    for t = 1, 3 do
        local digits = {}
        for i = 1, #trees[t] do digits[i] = tostring(points[t][i] or 0) end
        parts[t] = table.concat(digits):gsub("0+$", "")
    end
    local text = table.concat(parts, "-"):gsub("%-+$", "")
    return PREFIX .. text .. "_t0/" .. table.concat(hash)
end

function Builds.WowheadURL(class, order)
    return WOWHEAD .. class:lower() .. "/" .. Builds.ToWowhead(class, order)
end

-- ------------------------------------------
-- Compartir: texto del chat, codigo y lo que se pega para importar
-- ------------------------------------------
function Builds.Code(class, spec, order)
    return "RG:" .. class:lower() .. ":" .. spec .. ":" .. Builds.ToWowhead(class, order)
end

-- Cabe en un mensaje (255): si no, se acorta el nombre
function Builds.ShareText(class, build)
    local code = Builds.Code(class, build.spec, build.order)
    local author = build.author or (UnitName and UnitName("player")) or "?"
    local name = build.name
    local function Text() return "[RotationGuide: " .. name .. " - " .. author .. "] " .. code end
    while #Text() > 255 and #name > 1 do name = name:sub(1, -2) end
    return Text()
end

-- Lo pegado o pulsado: el mensaje del chat, el codigo RG o un enlace de Wowhead.
-- Devuelve { class, spec, name, author, order } (spec o name pueden faltar) o nil.
function Builds.Parse(text)
    if type(text) ~= "string" then return nil end
    local name, author = text:match("%[RotationGuide: (.+) %- ([^%]]+)%]")
    local class, spec, body = text:match("RG:(%a+):(%d):(%S+)")
    if not class then
        class, body = text:match("talent%-calc/(%a+)/(%S+)")
    end
    if not class then return nil end
    class = class:upper()
    local order = Builds.FromWowhead(class, body)
    if not order then return nil end
    spec = tonumber(spec)
    return { class = class, spec = spec and spec >= 1 and spec <= 3 and spec or nil,
             name = name, author = author, order = order }
end

-- Rama con mas puntos (para un enlace de Wowhead sin rama)
function Builds.MainTree(order)
    local sums = { 0, 0, 0 }
    local last = {}
    for _, step in ipairs(order) do
        local key = step[1] .. ":" .. step[2]
        sums[step[1]] = sums[step[1]] + step[3] - (last[key] or 0)
        last[key] = step[3]
    end
    local best = 1
    for t = 2, 3 do if sums[t] > sums[best] then best = t end end
    return best
end

-- ------------------------------------------
-- Chat: el texto compartido se ve como enlace; al pulsarlo se importa
-- ------------------------------------------
local function Print(text)
    print("|cffd597ffRotation Guide|r: " .. text)
end

-- Guarda lo leido y lo dice en el chat (spec: la de lo leido o, si no trae, fallback)
function Builds.Import(info, fallbackSpec, name)
    local spec = info.spec or fallbackSpec or Builds.MainTree(info.order)
    local build = Builds.Save(info.class, spec, name or info.name, info.author, info.order)
    local specs = ns.Rotations[info.class]
    local specName = specs and specs[spec] and specs[spec].name or tostring(spec)
    local className = LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[info.class] or info.class
    Print(format(L.BUILD_IMPORTED, build.name, className, specName))
    if ns.TalentPlanner then ns.TalentPlanner.Refresh() end
    if ns.Guide and ns.Guide.Refresh then ns.Guide.Refresh() end
    return build
end

-- Texto compartido -> enlace local. Campos: clase, rama, cuerpo, autor y nombre (al final: puede
-- llevar ":"). El cuerpo y el autor no llevan ":".
local SHARED = "%[RotationGuide: (.+) %- ([^%]]+)%] RG:(%a+):(%d):(%S+)"

function Builds.LinkShared(message)
    return (message:gsub(SHARED, function(name, author, class, spec, body)
        return "|cffd597ff|H" .. LINK .. class .. ":" .. spec .. ":" .. body .. ":" .. author .. ":" .. name
            .. "|h[" .. format(L.BUILD_LINK, name, author) .. "]|h|r"
    end))
end

local function ChatFilter(_, _, message, ...)
    if (issecretvalue and issecretvalue(message)) or type(message) ~= "string"
        or not message:find("[RotationGuide: ", 1, true) then
        return false
    end
    return false, Builds.LinkShared(message), ...
end

function Builds.OnLink(link)
    if type(link) ~= "string" or link:sub(1, #LINK) ~= LINK then return false end
    local class, spec, body, author, name = link:sub(#LINK + 1):match("^(%a+):(%d):([^:]+):([^:]*):(.*)$")
    local info = class and Builds.Parse("[RotationGuide: " .. name .. " - " .. author .. "] RG:"
        .. class .. ":" .. spec .. ":" .. body)
    if info then Builds.Import(info) else Print(L.BUILD_BAD) end
    return true
end

local addFilter = (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter) or ChatFrame_AddMessageEventFilter
if addFilter then
    for _, event in ipairs({ "CHAT_MSG_SAY", "CHAT_MSG_YELL", "CHAT_MSG_PARTY", "CHAT_MSG_PARTY_LEADER",
        "CHAT_MSG_RAID", "CHAT_MSG_RAID_LEADER", "CHAT_MSG_RAID_WARNING", "CHAT_MSG_INSTANCE_CHAT",
        "CHAT_MSG_INSTANCE_CHAT_LEADER", "CHAT_MSG_GUILD", "CHAT_MSG_OFFICER", "CHAT_MSG_WHISPER",
        "CHAT_MSG_WHISPER_INFORM", "CHAT_MSG_BN_WHISPER", "CHAT_MSG_BN_WHISPER_INFORM",
        "CHAT_MSG_CHANNEL", "CHAT_MSG_COMMUNITIES_CHANNEL" }) do
        addFilter(event, ChatFilter)
    end
end
if EventRegistry then
    EventRegistry:RegisterCallback("SetItemRef", function(_, link) Builds.OnLink(link) end, Builds)
end
