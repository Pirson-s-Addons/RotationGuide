local ADDON_NAME, ns = ...
local L = ns.L
local W = ns.Widgets

-- ==========================================
-- GUIA (ventana): /rg guide o el boton de Opciones > General
-- ==========================================
-- Para quien empieza: como se juega la rama, que poner en las barras, por
-- que va cada paso y que talentos coger. Todo sale de los datos (Core/Guide.lua).

local Guide = ns.Guide
local WIDTH = 476      -- ancho del contenido
local ICON = 30
local shown = 1        -- rama que se esta viendo

local Pickup = C_Spell and C_Spell.PickupSpell or PickupSpell

local frame = CreateFrame("Frame", "RotationGuideGuide", UIParent, "BackdropTemplate")
frame:SetSize(WIDTH + 44, 620)
frame:SetPoint("CENTER")
frame:SetFrameStrata("DIALOG")
frame:SetMovable(true)
frame:EnableMouse(true)
frame:RegisterForDrag("LeftButton")
frame:SetScript("OnDragStart", frame.StartMoving)
frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
frame:Hide()
W.Backdrop(frame, 0.95)
table.insert(UISpecialFrames, "RotationGuideGuide") -- Esc la cierra

local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
close:SetPoint("TOPRIGHT", -2, -2)

local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", 16, -14)
title:SetText("|cffd597ffRotation Guide|r  ·  " .. L.GUIDE_TITLE)

local tabs = {}
for index = 1, 3 do
    local tab = W.Button(frame, "", 150)
    tab:SetPoint("TOPLEFT", 16 + (index - 1) * 154, -40)
    tab:SetScript("OnClick", function()
        shown = index
        Guide.Refresh()
    end)
    tabs[index] = tab
end

local scroll = CreateFrame("ScrollFrame", "RotationGuideGuideScroll", frame, "UIPanelScrollFrameTemplate")
scroll:SetPoint("TOPLEFT", 16, -72)
scroll:SetPoint("BOTTOMRIGHT", -30, 12)
local child = CreateFrame("Frame", nil, scroll)
child:SetSize(WIDTH, 1)
scroll:SetScrollChild(child)

-- ------------------------------------------
-- Piezas reutilizables: cada Refresh vuelve a colocarlas de arriba abajo
-- ------------------------------------------
local pools = {}
local y = 0

local function Take(kind, make)
    local pool = pools[kind] or { used = 0 }
    pools[kind] = pool
    pool.used = pool.used + 1
    local item = pool[pool.used] or make()
    pool[pool.used] = item
    item:ClearAllPoints()
    item:Show()
    return item
end

local function NewText()
    local text = child:CreateFontString(nil, "OVERLAY")
    text:SetJustifyH("LEFT")
    return text
end

-- Texto en (x, top); devuelve su alto
local function Put(text, font, x, top, width, r, g, b)
    local label = Take("text", NewText)
    label:SetFontObject(font)
    label:SetTextColor(r, g, b)
    label:SetWidth(width)
    label:SetPoint("TOPLEFT", x, top)
    label:SetText(text)
    return label:GetStringHeight()
end

local function Heading(text)
    y = y - 8
    y = y - Put(text, "GameFontNormal", 0, y, WIDTH, 1, 0.82, 0) - 6
end

local function Paragraph(text, r, g, b)
    y = y - Put(text, "GameFontHighlightSmall", 0, y, WIDTH, r or 1, g or 1, b or 1) - 6
end

local function Click(self)
    if self.drag then Pickup(self.spellID) end
end

local function Icon(x, top, id, known, hint)
    local button = Take("icon", function()
        local new = CreateFrame("Button", nil, child)
        new:SetSize(ICON, ICON)
        new.icon = W.SpellIcon(new, ICON)
        new.icon:SetAllPoints()
        new.slot = new:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmallGray")
        new.slot:SetPoint("TOPLEFT", 2, -2)
        new:RegisterForDrag("LeftButton")
        new:SetScript("OnDragStart", Click)
        new:SetScript("OnClick", Click)
        new:SetScript("OnEnter", W.SpellTooltip)
        new:SetScript("OnLeave", GameTooltip_Hide)
        return new
    end)
    button:SetPoint("TOPLEFT", x, top)
    button.spellID, button.hint, button.drag = id, hint, known and hint == L.GUIDE_DRAG
    button.icon:SetTexture(C_Spell.GetSpellTexture(id))
    button.icon:SetDesaturated(not known)
    button.slot:SetText("")
    return button
end

-- Fila: numero, icono, nombre y debajo la explicacion
local function Row(number, id, known, detail, hint)
    local top = y
    if number then Put(number, "GameFontNormalSmall", 0, top - 8, 20, 0.6, 0.6, 0.6) end
    Icon(22, top, id, known, hint)
    local shade = known and 1 or 0.5
    local height = Put(ns.State.NameOf(id) or ("#" .. id), "GameFontHighlight", 22 + ICON + 8, top, WIDTH - 60, shade, shade, shade)
    height = height + 2 + Put(detail, "GameFontHighlightSmall", 22 + ICON + 8, top - height - 2, WIDTH - 60, 0.75, 0.75, 0.75)
    y = top - math.max(ICON, height) - 8
end

-- Rango que tienes ya en el arbol de la rama (se busca el talento por nombre)
-- shortcut: usa GetTalentInfo, pero WoW Forever lleva los talentos en C_Traits (ver TraitPoints
-- en Core/Init.lua); pasarlo a C_Traits cuando lleguen las builds y probarlo en el juego
local function TalentRank(tab, spell)
    local name = ns.State.NameOf(spell)
    local ok, count = pcall(GetNumTalents, tab)
    for index = 1, ok and tonumber(ns.Clean(count)) or 0 do
        local okInfo, talent, _, _, _, rank = pcall(GetTalentInfo, tab, index)
        if okInfo and ns.Clean(talent) == name then return tonumber(ns.Clean(rank)) or 0 end
    end
    return 0
end

-- ------------------------------------------
-- Secciones
-- ------------------------------------------
local function Bars(spec)
    Heading(L.GUIDE_BARS)
    Paragraph(L.GUIDE_BARS_HELP, 0.75, 0.75, 0.75)
    local groups = Guide.Bars(spec.rules, ns.Heals[ns.class])
    if #groups == 0 then Paragraph(L.GUIDE_NO_SPELLS, 0.75, 0.75, 0.75) end
    for _, group in ipairs(groups) do
        if group.form then Paragraph(Guide.FormName(group.form), 0.6, 1, 0.6) end
        for n, bar in ipairs(group.bars) do
            Paragraph(n == 1 and L.GUIDE_BAR1 or string.format(L.GUIDE_BARN, n), 0.6, 0.8, 1)
            for slot, id in ipairs(bar) do
                Icon((slot - 1) * (ICON + 4), y, id, true, L.GUIDE_DRAG).slot:SetText(slot)
            end
            y = y - ICON - 8
        end
    end
end

local function Steps(title, rules, help)
    Heading(title)
    if help then Paragraph(help, 0.75, 0.75, 0.75) end
    for n, step in ipairs(Guide.Steps(rules)) do
        Row(n, step.spell, step.known, step.text, step.known and L.GUIDE_DRAG or L.UNKNOWN)
    end
end

local function Talents()
    Heading(L.GUIDE_TALENTS)
    local build = ns.Talents[ns.class] and ns.Talents[ns.class][shown]
    if not build then
        Paragraph(L.GUIDE_TALENTS_SOON, 0.75, 0.75, 0.75)
        return
    end
    Paragraph(string.format(L.GUIDE_TALENTS_HELP, ns.TabPoints(shown)), 0.75, 0.75, 0.75)
    for n, talent in ipairs(build) do
        local rank = TalentRank(shown, talent.spell)
        local done = rank >= talent.points
        local color = done and "|cff66ff66" or "|cffffd100"
        Row(n, talent.spell, rank > 0, color .. string.format(L.GUIDE_TALENT_RANK, rank, talent.points) .. "|r")
    end
end

function Guide.Refresh()
    if not frame:IsShown() then return end
    for _, pool in pairs(pools) do
        for i = 1, #pool do pool[i]:Hide() end
        pool.used = 0
    end
    y = 0
    local specs = ns.Rotations[ns.class] or {}
    for index, tab in ipairs(tabs) do
        local name = specs[index] and specs[index].name or "?"
        -- La rama de tus talentos sale en verde, como en el editor
        tab:SetText(index == ns.spec and ("|cff66ff66" .. name .. "|r") or name)
        if index == shown then tab:LockHighlight() else tab:UnlockHighlight() end
    end
    local spec = specs[shown]
    if not spec then
        Paragraph(L.NO_ROTATION)
    else
        Heading(L.GUIDE_HOW)
        local summary = Guide.Summary(ns.class, shown)
        if summary then Paragraph(summary) end
        if spec.solo then Paragraph(string.format(L.GUIDE_SOLO, specs[spec.solo].name), 0.6, 0.8, 1) end
        Bars(spec)
        Steps(L.GUIDE_STEPS, spec.rules, L.GUIDE_STEPS_HELP)
        Steps(L.GUIDE_HEALS, ns.Heals[ns.class])
        Talents()
    end
    child:SetHeight(-y + 8)
end

frame:SetScript("OnShow", function()
    shown = ns.spec or 1
    scroll:SetVerticalScroll(0)
    Guide.Refresh()
end)

function Guide.Open()
    if ns.db then frame:SetShown(not frame:IsShown()) end
end
