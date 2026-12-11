local ADDON_NAME, ns = ...
local L = ns.L
local W = ns.Widgets

-- ==========================================
-- GUIA (paginas del libro de hechizos): su pestana, /rg guide o Opciones > General
-- ==========================================
-- Para quien empieza: como se juega la rama, que poner en las barras, por
-- que va cada paso y que talentos coger. Todo sale de los datos (Core/Guide.lua).
-- UI/SpellBookTab.lua pone las paginas sobre el libro. Copia la forma de las de
-- WhatsTraining (Forever/Widgets.lua y Views.lua): cabecera del libro, secciones
-- en bandas de color, filas con icono enmarcado y una columna a la derecha, y
-- una ayuda al pie. Libro pequeno: todo en una pagina. Grande: la rotacion y
-- los talentos pasan a la pagina derecha.

local Guide = ns.Guide
local ROW = 28          -- alto de banda, como ROW_HEIGHT de WhatsTraining
local ICON = 24         -- icono de las filas
local SLOT = 32         -- icono de las barras y del instructor
local RIGHT_COLUMN = 100
local SPEC_ICON = 28     -- pestanas de rama bajo la cabecera
local SPEC_TAB = 38
local SPEC_TOP = -66
local SCROLL_TOP = -68
local shown = 1         -- rama que se esta viendo

local Pickup = C_Spell and C_Spell.PickupSpell or PickupSpell
local BAND_TEXTURE = "Interface\\AchievementFrame\\UI-Achievement-Parchment-Horizontal-Desaturated"
local BORDER_TEXTURE = "Interface\\Buttons\\UI-Quickslot2"

-- Colores sobre pergamino (Forever/Theme.lua de WhatsTraining), oscurecidos donde
-- el gris de WhatsTraining no se leia bien: todo pasa de 4.5:1 sobre el pergamino
local INK = {
    strong = { 0.08, 0.04, 0.02 },
    body = { 0.19, 0.12, 0.06 },
    dim = { 0.30, 0.23, 0.16 },     -- ayudas, explicaciones y lo que aun no tienes
    available = { 0.08, 0.32, 0.03 },
    info = { 0.06, 0.18, 0.44 },
    late = { 0.45, 0.09, 0.04 },
}
local SEPARATOR = { 0.30, 0.19, 0.08, 0.25 }
local HIGHLIGHT = { 1, 0.85, 0.50, 0.15 }
-- Bandas de las secciones: color de la banda y del texto (sectionColors de WhatsTraining)
local BAND = {
    how = { 0.20, 0.17, 0.12, 0.85, 0.80, 0.65 },
    trainer = { 0.12, 0.24, 0.08, 0.65, 1, 0.40 },
    bars = { 0.08, 0.18, 0.29, 0.55, 0.84, 1 },
    steps = { 0.32, 0.15, 0.03, 1, 0.82, 0.30 },
    heals = { 0.30, 0.07, 0.04, 1, 0.55, 0.45 },
    talents = { 0.20, 0.17, 0.12, 0.85, 0.80, 0.65 },
}

local pages = {} -- [1] izquierda (o la unica), [2] derecha
local p          -- la pagina que se esta pintando

-- ------------------------------------------
-- Paginas
-- ------------------------------------------
local function Label(parent, font, color)
    local text = parent:CreateFontString(nil, "OVERLAY", font)
    text:SetJustifyH("LEFT")
    text:SetTextColor(unpack(color or INK.body))
    return text
end

-- Icono de cada rama: el del arbol de talentos (el circulo de la ventana de talentos);
-- en clientes sin C_Traits, el de la pestana de talentos
local function SpecIcon(index)
    local groups = ns.TraitGroups and ns.TraitGroups()
    local icon = groups and groups[index] and ns.Clean(groups[index].icon)
    if not icon and GetTalentTabInfo then
        local ok, _, texture = pcall(GetTalentTabInfo, index)
        icon = ok and ns.Clean(texture)
    end
    return icon or 134400 -- interrogacion
end

local function ShowSpec(index)
    shown = index
    for _, page in ipairs(pages) do page.scroll:SetVerticalScroll(0) end
    Guide.Refresh()
end

-- Pestanas de rama bajo la cabecera: icono, nombre y puntos; la que se ve, en
-- su banda dorada; la de tus talentos lleva "Tu rama" en verde
local function SpecTab(parent, index)
    local tab = CreateFrame("Button", nil, parent)
    tab.index = index
    tab.band = tab:CreateTexture(nil, "BACKGROUND")
    tab.band:SetAllPoints()
    tab.band:SetTexture(BAND_TEXTURE)
    tab.band:SetGradient("VERTICAL", CreateColor(BAND.steps[1], BAND.steps[2], BAND.steps[3], 0.9),
        CreateColor(BAND.steps[1], BAND.steps[2], BAND.steps[3], 0.55))
    tab.icon = W.SpellIcon(tab, SPEC_ICON)
    tab.icon:SetPoint("LEFT", 6, 0)
    tab.border = tab:CreateTexture(nil, "OVERLAY")
    tab.border:SetTexture(BORDER_TEXTURE)
    tab.border:SetPoint("CENTER", tab.icon)
    tab.border:SetSize(SPEC_ICON * 5 / 3, SPEC_ICON * 5 / 3)
    tab.name = Label(tab, "SystemFont_Med3")
    tab.name:SetPoint("TOPLEFT", tab.icon, "TOPRIGHT", 6, -1)
    tab.name:SetPoint("RIGHT", -4, 0)
    tab.name:SetWordWrap(false)
    tab.info = Label(tab, "SystemFont_Small")
    tab.info:SetPoint("BOTTOMLEFT", tab.icon, "BOTTOMRIGHT", 6, 1)
    tab.info:SetPoint("RIGHT", -4, 0)
    tab.info:SetWordWrap(false)
    local highlight = tab:CreateTexture(nil, "HIGHLIGHT")
    highlight:SetAllPoints()
    highlight:SetColorTexture(unpack(HIGHLIGHT))
    tab:SetScript("OnClick", function(self) ShowSpec(self.index) end)
    tab:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:SetText(self.name:GetText() or "", 1, 1, 1)
        GameTooltip:AddLine(L.GUIDE_SPEC_TIP, 1, 0.82, 0, true)
        GameTooltip:Show()
    end)
    tab:SetScript("OnLeave", GameTooltip_Hide)
    return tab
end

-- Coloca y pinta las pestanas a lo ancho de la pagina
local function UpdateSpecTabs(page, specs)
    page.tabs = page.tabs or {}
    local width = (page.frame:GetWidth() - 28) / math.max(1, #specs)
    for index, spec in ipairs(specs) do
        local tab = page.tabs[index] or SpecTab(page.frame, index)
        page.tabs[index] = tab
        tab:SetSize(width - 4, SPEC_TAB)
        tab:SetPoint("TOPLEFT", page.frame, "TOPLEFT", 8 + (index - 1) * width, SPEC_TOP)
        tab.icon:SetTexture(SpecIcon(index))
        tab.name:SetText(spec.name)
        local selected = index == shown
        tab.band:SetShown(selected)
        tab.icon:SetDesaturated(not selected)
        tab.icon:SetAlpha(selected and 1 or 0.75)
        tab.name:SetTextColor(unpack(selected and { 1, 0.82, 0.30 } or INK.strong))
        tab.name:SetShadowColor(0, 0, 0, selected and 1 or 0)
        local points = string.format(L.GUIDE_SPEC_POINTS, ns.TabPoints and ns.TabPoints(index) or 0)
        if index == ns.spec then
            tab.info:SetText(points .. " · " .. L.GUIDE_SPEC_YOURS)
            tab.info:SetTextColor(unpack(selected and { 0.55, 1, 0.40 } or INK.available))
        else
            tab.info:SetText(points)
            tab.info:SetTextColor(unpack(selected and { 0.85, 0.80, 0.65 } or INK.dim))
        end
        tab:Show()
    end
    for index = #specs + 1, #page.tabs do page.tabs[index]:Hide() end
end

-- Builds de talentos de la rama que se ve (las del addon y las propias); la elegida, por personaje.
-- La misma eleccion que el desplegable de la ventana de talentos: rama de la rotacion y marcas.
local function BuildMenu(_, root)
    ns.BuildMenu(root, shown, function(build) return ns.Builds.Selected(shown) == build end,
        function(build) ns.TalentPlanner.Choose(shown, build) end)
end

-- Texto con flecha que abre un menu: la rama (junto a la cabecera) y la build de talentos
local function Dropdown(parent, menu, tip)
    local button = CreateFrame("Button", nil, parent)
    button:SetHeight(20)
    button.arrow = button:CreateTexture(nil, "ARTWORK")
    button.arrow:SetAtlas("common-dropdown-a-button", false)
    button.arrow:SetSize(16, 16)
    button.arrow:SetPoint("RIGHT")
    button.text = Label(button, "SystemFont_Med3")
    button.text:SetPoint("RIGHT", button.arrow, "LEFT", -2, 0)
    local highlight = button:CreateTexture(nil, "HIGHLIGHT")
    highlight:SetAllPoints()
    highlight:SetColorTexture(HIGHLIGHT[1], HIGHLIGHT[2], HIGHLIGHT[3], 0.25)
    button:SetScript("OnClick", function(self)
        if MenuUtil then MenuUtil.CreateContextMenu(self, menu) end
    end)
    button:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(tip, 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    button:SetScript("OnLeave", GameTooltip_Hide)
    return button
end

-- "Paso a paso" de la ventana de talentos (ns.char.talentStep), tambien aqui: con la
-- interfaz de mando del juego, lo que el addon pone en esa ventana no se puede pulsar
local function StepToggle(parent)
    local check = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    check:SetSize(24, 24)
    check.label = Label(check, "SystemFont_Med1")
    check.label:SetPoint("LEFT", check, "RIGHT", 0, 1)
    check.label:SetText(L.TALENT_STEP)
    check:SetHitRectInsets(0, -(check.label:GetStringWidth() + 4), 0, 0)
    check:SetScript("OnClick", function(self)
        if ns.char then ns.char.talentStep = self:GetChecked() or nil end
        ns.TalentPlanner.Refresh()
    end)
    check:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L.TALENT_STEP_TIP, 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    check:SetScript("OnLeave", GameTooltip_Hide)
    return check
end

local function SetDropdownText(button, text)
    button.text:SetText(text)
    button:SetWidth(button.text:GetStringWidth() + 20)
end

local function NewPage(frame, headerX, top)
    local page = { frame = frame, pools = {}, y = 0 }
    local header = CreateFrame("Frame", nil, frame, "SpellBookHeaderTemplate")
    header:ClearAllPoints()
    header:SetPoint("TOPLEFT", frame, "TOPLEFT", headerX, -5)
    page.header = header

    page.footer = Label(frame, "GameFontNormal")
    page.footer:SetPoint("LEFT", frame, "BOTTOMLEFT", 8, 31)
    page.footer:SetText(L.GUIDE_FOOTER)

    local scroll = CreateFrame("ScrollFrame", nil, frame, "ScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 0, top)
    scroll:SetPoint("BOTTOMRIGHT", -20, 46)
    page.child = CreateFrame("Frame", nil, scroll)
    page.child:SetSize(1, 1)
    scroll:SetScrollChild(page.child)
    page.build = Dropdown(page.child, BuildMenu, L.GUIDE_BUILD_TIP)
    page.step = StepToggle(page.child)
    page.scroll = scroll
    frame.scrollFrame = scroll -- la rueda sobre el resto del libro mueve esta (UI/SpellBookTab.lua)
    frame:SetScript("OnSizeChanged", function() Guide.Refresh() end)
    return page
end

-- Monta las paginas (las pone UI/SpellBookTab.lua al crear el libro)
function Guide.Build(left, right)
    -- La izquierda deja sitio bajo la cabecera para las pestanas de rama
    pages[1] = NewPage(left, 20, SPEC_TOP - SPEC_TAB - 6)
    pages[2] = NewPage(right, 11, SCROLL_TOP)
    pages[2].footer:Hide() -- la ayuda, una vez
    -- Engranaje junto al titulo: abre las opciones (peticion de Discord)
    local gear = CreateFrame("Button", nil, left)
    gear:SetSize(20, 20)
    gear:SetPoint("RIGHT", pages[1].header.Text, "LEFT", -2, 0)
    gear:SetNormalTexture("Interface\\Buttons\\UI-OptionsButton")
    gear:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
    gear:SetScript("OnClick", function() ns.OpenOptions() end)
    gear:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L.OPTIONS_TITLE, 1, 1, 1)
        GameTooltip:Show()
    end)
    gear:SetScript("OnLeave", GameTooltip_Hide)
    left:SetScript("OnShow", function()
        shown = ns.spec or 1
        for _, page in ipairs(pages) do page.scroll:SetVerticalScroll(0) end
        Guide.Refresh()
    end)
    right:SetScript("OnShow", function() Guide.Refresh() end)
    right:SetScript("OnHide", function() Guide.Refresh() end)
end

-- ------------------------------------------
-- Piezas reutilizables: cada Refresh vuelve a colocarlas de arriba abajo
-- ------------------------------------------
local function Take(kind, make)
    local pool = p.pools[kind] or { used = 0 }
    p.pools[kind] = pool
    pool.used = pool.used + 1
    local item = pool[pool.used] or make()
    pool[pool.used] = item
    item:ClearAllPoints()
    item:Show()
    return item
end

-- Texto en (x, top) de la pagina; devuelve su alto
local function Put(text, font, x, top, width, color)
    local label = Take("text", function() return Label(p.child, font) end)
    label:SetFontObject(font)
    label:SetTextColor(unpack(color))
    label:SetWidth(width)
    label:SetPoint("TOPLEFT", x, top)
    label:SetText(text)
    return label:GetStringHeight()
end

local function Paragraph(text, color)
    p.y = p.y - Put(text, "SystemFont_Med1", 8, p.y - 2, p.width - 16, color or INK.body) - 8
end

-- Banda de seccion, como las categorias de WhatsTraining
local function Heading(text, color)
    if p.y < 0 then p.y = p.y - 8 end
    local band = Take("band", function()
        local frame = CreateFrame("Frame", nil, p.child)
        frame:SetHeight(ROW)
        frame.band = frame:CreateTexture(nil, "BACKGROUND")
        frame.band:SetAllPoints()
        frame.band:SetTexture(BAND_TEXTURE)
        frame.text = Label(frame, "SystemFont_Med3")
        frame.text:SetPoint("LEFT", 8, 0)
        frame.text:SetPoint("RIGHT", -8, 0)
        frame.text:SetWordWrap(false)
        frame.text:SetShadowColor(0, 0, 0, 1)
        frame.text:SetShadowOffset(1, -1)
        return frame
    end)
    band:SetPoint("TOPLEFT", 0, p.y)
    band:SetPoint("RIGHT", p.child, "RIGHT")
    -- Mas opaca que la de WhatsTraining por la derecha: el texto claro se lee hasta el final
    band.band:SetGradient("HORIZONTAL", CreateColor(color[1], color[2], color[3], 0.9),
        CreateColor(color[1], color[2], color[3], 0.35))
    band.text:SetTextColor(color[4], color[5], color[6])
    band.text:SetText(text)
    p.y = p.y - ROW - 4
end

-- Con mando no: el hechizo se quedaria pegado al cursor sin raton para soltarlo
local function Click(self)
    if self.drag and not (ns.GamepadActive and ns.GamepadActive()) then Pickup(self.spellID) end
end

-- Boton con el icono del hechizo y el marco de las barras de accion
local function SpellButton(parent, size)
    local button = CreateFrame("Button", nil, parent)
    button.icon = W.SpellIcon(button, size)
    button.border = button:CreateTexture(nil, "OVERLAY")
    button.border:SetTexture(BORDER_TEXTURE)
    button.border:SetPoint("CENTER", button.icon, "CENTER")
    button.border:SetSize(size * 5 / 3, size * 5 / 3)
    button:RegisterForDrag("LeftButton")
    button:SetScript("OnDragStart", Click)
    button:SetScript("OnClick", Click)
    button:SetScript("OnEnter", W.SpellTooltip)
    button:SetScript("OnLeave", GameTooltip_Hide)
    return button
end

-- Color del nombre por estado (Guide.Status); lo que no esta aqui, gris
local SHADE = { known = INK.strong, learn = INK.available }

local function SetSpell(button, id, status, hint)
    button.spellID, button.hint, button.drag = id, hint, status == "known" and hint == L.GUIDE_DRAG
    button.icon:SetTexture(C_Spell.GetSpellTexture(id))
    button.icon:SetDesaturated(not SHADE[status])
end

-- Fila de icono suelto (barras e instructor)
local function Slot(x, top, id, status, hint)
    local button = Take("slot", function()
        local new = SpellButton(p.child, SLOT)
        new:SetSize(SLOT, SLOT)
        new.icon:SetPoint("CENTER")
        new.number = new:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
        new.number:SetPoint("BOTTOMRIGHT", -1, 2)
        return new
    end)
    button:SetPoint("TOPLEFT", x, top)
    SetSpell(button, id, status, hint)
    button.number:SetText("")
    return button
end

-- Fila como las de WhatsTraining: icono, nombre, columna a la derecha y la
-- explicacion debajo del nombre
local function Row(number, id, status, detail, column, columnColor, hint)
    local row = Take("row", function()
        local new = SpellButton(p.child, ICON)
        new.icon:SetPoint("TOPLEFT", 8, -2)
        new.name = Label(new, "SystemFont_Med3")
        new.name:SetPoint("TOPLEFT", 38, -5)
        new.name:SetWordWrap(false)
        new.column = Label(new, "SystemFont_Med3")
        new.column:SetPoint("TOPRIGHT", -8, -5)
        new.column:SetWidth(RIGHT_COLUMN)
        new.column:SetJustifyH("RIGHT")
        new.column:SetWordWrap(false)
        -- Orden de prioridad en la esquina del icono, como en las barras
        new.number = new:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
        new.number:SetPoint("BOTTOMRIGHT", new.icon, "BOTTOMRIGHT", 2, -1)
        new.detail = Label(new, "SystemFont_Med1", INK.dim)
        new.detail:SetPoint("TOPLEFT", new.name, "BOTTOMLEFT", 0, -3)
        -- Raya de dos pixeles que se difumina, la de WhatsTraining
        new.separator = CreateFrame("Frame", nil, new)
        new.separator:SetPoint("BOTTOMLEFT", 38, 0)
        new.separator:SetPoint("BOTTOMRIGHT", -8, 0)
        new.separator:SetHeight(2)
        local clear = CreateColor(SEPARATOR[1], SEPARATOR[2], SEPARATOR[3], 0)
        local ink = CreateColor(unpack(SEPARATOR))
        for i = 1, 2 do
            local half = new.separator:CreateTexture(nil, "BACKGROUND")
            half:SetPoint("BOTTOMLEFT", 0, i - 1)
            half:SetPoint("BOTTOMRIGHT", 0, i - 1)
            half:SetHeight(1)
            half:SetColorTexture(1, 1, 1, 1)
            half:SetGradient("VERTICAL", i == 1 and clear or ink, i == 1 and ink or clear)
        end
        local highlight = new:CreateTexture(nil, "HIGHLIGHT")
        highlight:SetAllPoints()
        highlight:SetColorTexture(unpack(HIGHLIGHT))
        return new
    end)
    row:SetPoint("TOPLEFT", 0, p.y)
    row:SetPoint("RIGHT", p.child, "RIGHT")
    SetSpell(row, id, status, hint)
    row.number:SetText(number or "")
    row.name:SetWidth(p.width - 46 - (column and RIGHT_COLUMN or 0))
    row.name:SetText(ns.State.NameOf(id) or ("#" .. id))
    row.name:SetTextColor(unpack(SHADE[status] or INK.dim))
    row.column:SetText(column or "")
    row.column:SetTextColor(unpack(columnColor or INK.body))
    row.detail:SetWidth(p.width - 46)
    row.detail:SetText(detail or "")
    local height = math.max(ROW, 5 + row.name:GetStringHeight() + 3 + row.detail:GetStringHeight() + 6)
    row:SetHeight(height)
    p.y = p.y - height
end

-- Rango aprendido de cada talento, por id de hechizo y por nombre. WoW Forever lleva
-- los talentos en un arbol C_Traits (como TraitPoints en Core/Init.lua); los clientes
-- clasicos, en GetTalentInfo.
local function TalentRanks()
    local ranks = {}
    local function Add(spell, name, rank)
        rank = tonumber(ns.Clean(rank)) or 0
        if spell then ranks[spell] = rank end
        name = ns.Clean(name)
        if name then ranks[name] = rank end
    end
    pcall(function()
        local configID = C_SpecializationInfo.GetCombatConfigIDForSpecGroup(C_SpecializationInfo.GetActiveSpecGroup())
        local config = C_Traits.GetConfigInfo(configID)
        for _, nodeID in ipairs(C_Traits.GetTreeNodes(config.treeIDs[1])) do
            local node = C_Traits.GetNodeInfo(configID, nodeID)
            local entryID = node.activeEntry and node.activeEntry.entryID or node.entryIDs[1]
            local entry = entryID and C_Traits.GetEntryInfo(configID, entryID)
            local definition = entry and entry.definitionID and C_Traits.GetDefinitionInfo(entry.definitionID)
            if definition and definition.spellID then
                Add(definition.spellID, ns.State.NameOf(definition.spellID), node.currentRank)
            end
        end
    end)
    if next(ranks) then return ranks end
    for tab = 1, 3 do
        local ok, count = pcall(GetNumTalents, tab)
        for index = 1, ok and tonumber(ns.Clean(count)) or 0 do
            local okInfo, name, _, _, _, rank = pcall(GetTalentInfo, tab, index)
            if okInfo then Add(nil, name, rank) end
        end
    end
    return ranks
end

-- ------------------------------------------
-- Secciones
-- ------------------------------------------
local function Icons(ids, status, hint)
    local step = SLOT + 8
    local perRow = math.max(1, math.floor((p.width - 8) / step))
    for i, id in ipairs(ids) do
        local column, line = (i - 1) % perRow, math.floor((i - 1) / perRow)
        Slot(8 + column * step, p.y - 4 - line * step, id, status, hint)
    end
    p.y = p.y - math.ceil(#ids / perRow) * step - 6
end

local function Bars(spec)
    Heading(L.GUIDE_BARS, BAND.bars)
    Paragraph(L.GUIDE_BARS_HELP, INK.dim)
    local groups = Guide.Bars(spec.rules, ns.Heals[ns.class])
    if #groups == 0 then Paragraph(L.GUIDE_NO_SPELLS, INK.dim) end
    for _, group in ipairs(groups) do
        if group.form then Paragraph(Guide.FormName(group.form), INK.available) end
        for n, bar in ipairs(group.bars) do
            Paragraph(n == 1 and L.GUIDE_BAR1 or string.format(L.GUIDE_BARN, n), INK.info)
            local first = p.pools.slot and p.pools.slot.used or 0
            Icons(bar, "known", L.GUIDE_DRAG)
            for slot = 1, #bar do p.pools.slot[first + slot].number:SetText(slot) end
        end
    end
end

-- Columna derecha y ayuda del raton segun se pueda aprender o no (como el nivel de WhatsTraining)
local function LearnColumn(spell)
    local status, level = Guide.Status(spell)
    if status == "known" then return status, nil, nil, L.GUIDE_DRAG end
    if status == "learn" then return status, L.GUIDE_AVAILABLE, INK.available, L.GUIDE_LEARN_NOW_TIP end
    if level then return status, string.format(L.GUIDE_LEVEL, level), INK.late, string.format(L.GUIDE_LEARN_AT, level) end
    return status, L.GUIDE_TALENT_QUEST, INK.dim, L.GUIDE_LEARN_OTHER
end

local function Steps(title, color, rules, help)
    Heading(title, color)
    if help then Paragraph(help, INK.dim) end
    for n, step in ipairs(Guide.Steps(rules)) do
        local status, column, columnColor, hint = LearnColumn(step.spell)
        Row(n, step.spell, status, step.text, column, columnColor, hint)
    end
end

-- Lo que ya puedes comprar en tu instructor, en una fila de iconos
local function Trainer(spec)
    local ids = Guide.Learnable(spec.rules, ns.Heals[ns.class])
    if #ids == 0 then return end
    Heading(L.GUIDE_TRAINER, BAND.trainer)
    Paragraph(L.GUIDE_TRAINER_HELP, INK.dim)
    Icons(ids, "learn", L.GUIDE_LEARN_NOW_TIP)
end

-- Un punto por nivel desde el 10, en el orden de la build elegida (Data/Talents.lua)
local function Talents(specs)
    Heading(L.GUIDE_TALENTS, BAND.talents)
    local build = ns.Builds.Selected(shown)
    if not build then
        Paragraph(L.GUIDE_TALENTS_SOON, INK.dim)
        return
    end
    SetDropdownText(p.build, ns.Builds.Label(build))
    p.build:SetPoint("TOPLEFT", 8, p.y - 2)
    p.build:Show()
    p.step:SetPoint("LEFT", p.build, "RIGHT", 16, 0)
    p.step:SetChecked(ns.char and ns.char.talentStep or false)
    p.step:Show()
    p.y = p.y - 26
    Paragraph(L.GUIDE_TALENTS_HELP, INK.dim)
    local ranks, level, spent, taken = TalentRanks(), UnitLevel("player"), 0, {}
    for n, step in ipairs(build.order) do
        local tree, spell, target = step[1], step[2], step[3]
        local first = 10 + spent
        spent = spent + target - (taken[spell] or 0)
        taken[spell] = target
        local last = 9 + spent
        local rank = math.min(ranks[spell] or ranks[ns.State.NameOf(spell) or ""] or 0, target)
        local when = first == last and string.format(L.GUIDE_LEVEL, first) or string.format(L.GUIDE_LEVELS, first, last)
        if tree ~= shown and specs[tree] then when = when .. " · " .. specs[tree].name end
        local status, color, hint
        if rank >= target then
            status, color = "known", INK.body
        elseif level >= first then
            status, color, hint = "learn", INK.available, L.GUIDE_TALENT_NOW_TIP
        else
            status, color, hint = "other", INK.late, string.format(L.GUIDE_LEARN_AT, first)
        end
        Row(n, spell, status, when, string.format(L.GUIDE_TALENT_RANK, rank, target), color, hint)
    end
end

-- Empieza a pintar en una pagina: vacia sus piezas y pone el titulo
local function Begin(page, title)
    p = page
    p.width = math.max(200, math.floor(page.scroll:GetWidth()))
    p.child:SetWidth(p.width)
    for _, pool in pairs(p.pools) do
        for i = 1, #pool do pool[i]:Hide() end
        pool.used = 0
    end
    p.y = 0
    page.build:Hide()
    page.build:ClearAllPoints()
    page.step:Hide()
    page.step:ClearAllPoints()
    page.footer:SetWidth(page.frame:GetWidth() - 28)
    local header = page.header
    header:SetWidth(math.max(1, page.frame:GetWidth() - 16))
    header.Text:SetText(title)
    header.Backplate:SetWidth(math.min(header:GetWidth() + 85, math.max(416, header.Text:GetStringWidth() * 2.5)))
end

local function Finish()
    p.child:SetHeight(-p.y + 8)
end

function Guide.Refresh()
    local left, right = pages[1], pages[2]
    if not (left and left.frame:IsVisible()) then return end
    local specs = ns.Rotations[ns.class] or {}
    local spec = specs[shown]
    local two = right.frame:IsShown()

    local name = spec and spec.name or "?"
    UpdateSpecTabs(left, specs)

    Begin(left, "Rotation Guide")
    if not spec then
        Paragraph(L.NO_ROTATION)
        Finish()
        return
    end
    Heading(L.GUIDE_HOW, BAND.how)
    local summary = Guide.Summary(ns.class, shown)
    if summary then Paragraph(summary) end
    if spec.solo then Paragraph(string.format(L.GUIDE_SOLO, specs[spec.solo].name), INK.info) end
    Trainer(spec)
    Bars(spec)
    -- Libro grande: la rotacion, en la pagina derecha; los talentos rellenan la izquierda
    if two then
        Talents(specs)
        Finish()
        Begin(right, name)
    end
    Steps(L.GUIDE_STEPS, BAND.steps, spec.rules, L.GUIDE_STEPS_HELP)
    Steps(L.GUIDE_HEALS, BAND.heals, ns.Heals[ns.class])
    if not two then Talents(specs) end
    Finish()
end

-- /rg guide y Opciones: abre el libro en la pagina de la guia (o la cierra)
function Guide.Open()
    if ns.db and ns.SpellBookGuide then ns.SpellBookGuide() end
end
