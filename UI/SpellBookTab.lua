local ADDON_NAME, ns = ...
local L = ns.L

-- ==========================================
-- LA GUIA DENTRO DEL LIBRO DE HECHIZOS (como WhatsTraining)
-- ==========================================
-- Una pestana con el logo en la fila de pestanas del libro, detras de la ultima
-- (las del juego y las de otros addons, como la "?" de WhatsTraining). Si no
-- cabe antes del buscador, se estrecha el buscador; si ni asi, cuelga del borde
-- de abajo de la fila, invertida.
-- Al pulsarla, el libro tapa sus paginas con el mismo pergamino y muestra la
-- guia (UI/Guide.lua): con el libro grande, en las dos paginas. Encima de la
-- pestana del juego que estaba elegida se pinta otra sin brillo: pulsarla (o
-- cualquier otra) vuelve al libro.
-- Con mando: en el libro, la guia se recorre con UI/GamepadNav.lua (B vuelve al libro). Con
-- la interfaz de mando del juego el libro lo lleva su navegacion, que no deja meter la
-- nuestra: la pestana no sale (como WhatsTraining) y /rg guide abre las mismas paginas en
-- una ventana propia.

local LOGO = "Interface\\AddOns\\RotationGuide\\img\\logo_rg"
local SKIN = {
    tab = "spellbook-Tab-Frame-C60",
    tabActive = "spellbook-Tab-Frame-Glow-C60",
    tabGlow = "spellbook-Tab-Frame-glow-gradient-C60",
    pageLeft = "spellbook-Page-Left-C60",
    pageRight = "spellbook-Page-Right-C60",
}
local BACKING = { 0.10, 0.07, 0.035 }
local HEADER_HEIGHT = 60         -- la barra de pestanas y el buscador
local HANGING_RISE = 4
local GAP, TAB_WIDTH = 8, 44
local MIN_SEARCH = 120           -- mas estrecho no: entonces la pestana cuelga bajo la fila
local PAGE_LEFT, PAGE_RIGHT, PAGE_TOP, PAGE_BOTTOM = 65, 45, -90, 15

local book, root, launcher, returnTab, attic, page, right, window
local covers = {}
local active, shownTab, pending, queued

-- ------------------------------------------
-- Piezas
-- ------------------------------------------
local function MakeTab(parent, texture)
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(TAB_WIDTH, 32)
    button.icon = button:CreateTexture(nil, "ARTWORK")
    button.icon:SetSize(34, 33)
    button.icon:SetPoint("BOTTOM", -1, 0)
    button.icon:SetTexture(texture)
    local function Art(atlas, y)
        local art = button:CreateTexture(nil, "ARTWORK", nil, 1)
        art:SetAtlas(atlas, true)
        art:SetPoint("BOTTOM", 0, y)
        return art
    end
    button.normal = Art(SKIN.tab, 1)
    button.active = Art(SKIN.tabActive, 1)
    button.glow = Art(SKIN.tabGlow, 0)
    return button
end

local function SelectTab(button, selected)
    button.normal:SetShown(not selected)
    button.active:SetShown(selected)
    button.glow:SetShown(selected)
end

-- Colgada bajo la fila: mas pequena y del reves (copiado de WhatsTraining)
local function InvertTab(button, inverted)
    if button.inverted == inverted then return end
    button.inverted = inverted
    local scale = inverted and 0.8 or 1
    local edge = inverted and "TOP" or "BOTTOM"
    button:SetSize(TAB_WIDTH * scale, 32 * scale)
    button.icon:SetSize(34 * scale, 33 * scale)
    button.icon:ClearAllPoints()
    button.icon:SetPoint(edge, -scale, 0)
    for _, art in ipairs({ { button.normal, SKIN.tab, 1 }, { button.active, SKIN.tabActive, 1 },
        { button.glow, SKIN.tabGlow, 0 } }) do
        local texture, atlas, offset = unpack(art)
        texture:SetAtlas(atlas, true, nil, true)
        local width, height = texture:GetSize()
        texture:SetSize(width * scale, height * scale)
        if inverted then AnchorUtil.SetMirroredTexCoordAlongVerticalAxis(texture, texture:GetTexCoord()) end
        texture:ClearAllPoints()
        texture:SetPoint(edge, 0, (inverted and -offset or offset) * scale)
    end
end

-- La rueda sobre el pergamino mueve la pagina que hay debajo del raton
local function Wheel(_, delta)
    local x = GetCursorPosition() / root:GetEffectiveScale()
    local target = right:IsShown() and x > root:GetCenter() and right or page
    local scroll = target.scrollFrame
    local handler = scroll and scroll:GetScript("OnMouseWheel")
    if handler then handler(scroll, delta) end
end

-- Ancho de cada pagina: el de la rejilla de hechizos del libro, como WhatsTraining
local function PageWidth(minimized)
    local paged = book.PagedSpellsFrame
    local view = paged and paged.ViewFrames and paged.ViewFrames[1]
    local width = view and view:GetWidth() or 0
    if width > 0 then return width + 16 end
    return book:GetWidth() / (minimized and 1 or 2) - PAGE_LEFT - PAGE_RIGHT
end

-- Rectangulo que tapa lo de debajo (y se come el raton) con el pergamino del libro
local function Cover()
    local frame = CreateFrame("Frame", nil, root)
    frame:SetFrameLevel(root:GetFrameLevel())
    frame:SetClipsChildren(true)
    frame:EnableMouse(true)
    frame:EnableMouseWheel(true)
    frame:SetScript("OnMouseWheel", Wheel)
    local backing = frame:CreateTexture(nil, "BACKGROUND")
    backing:SetAllPoints()
    backing:SetColorTexture(BACKING[1], BACKING[2], BACKING[3], 1)
    local art = CreateFrame("Frame", nil, frame)
    art:SetAllPoints(frame)
    art:SetClipsChildren(true)
    art:SetFrameLevel(frame:GetFrameLevel() + 1)
    local function Page(atlas, from, to)
        local texture = art:CreateTexture(nil, "BACKGROUND")
        texture:SetAtlas(atlas)
        texture:SetPoint("TOPLEFT", root, from)
        texture:SetPoint("BOTTOMRIGHT", root, to)
        return texture
    end
    frame.whole = Page(SKIN.pageRight, "TOPLEFT", "BOTTOMRIGHT")
    frame.left = Page(SKIN.pageLeft, "TOPLEFT", "BOTTOM")
    frame.right = Page(SKIN.pageRight, "TOP", "BOTTOMRIGHT")
    covers[#covers + 1] = frame
    return frame
end

-- ------------------------------------------
-- Donde va la pestana
-- ------------------------------------------
-- El ultimo boton (de otro addon) a la altura `rowY` a la derecha de las
-- pestanas del juego y antes de `limit`
local function LastAt(tabs, rowY, limit)
    local last, right = nil, tabs:GetRight()
    for _, parent in ipairs({ PlayerSpellsFrame, book }) do
        for _, child in ipairs({ parent:GetChildren() }) do
            local _, y = child:GetCenter()
            local left, childRight = child:GetLeft(), child:GetRight()
            if child ~= launcher and child ~= root and child:IsShown() and y and left and childRight
                and math.abs(y - rowY) < 12 and left >= right - 1 and childRight <= limit
                and child:GetWidth() < 100 then
                last, right = child, childRight
            end
        end
    end
    return last, right
end

-- Devuelve el borde derecho de lo que queda en la fila (para tapar desde ahi el buscador)
local function PlaceLauncher(tabs)
    local search = book.SearchBox
    local limit = search and search:GetLeft()
    local _, rowY = tabs:GetCenter()
    if not (limit and rowY) then return end
    launcher:ClearAllPoints()
    local last, right = LastAt(tabs, rowY, limit)
    -- Libro pequeno: el juego estira el buscador hasta las pestanas (solo al cambiar
    -- de tamano). Se estrecha lo justo para que la pestana quepa en la fila.
    local needed = right + GAP + TAB_WIDTH + GAP
    local searchWidth = search:GetRight() and search:GetRight() - needed
    if needed > limit and searchWidth and searchWidth >= MIN_SEARCH then
        search:SetWidth(searchWidth)
        limit = needed
    end
    if needed <= limit then
        InvertTab(launcher, false)
        launcher:SetPoint("LEFT", last or tabs, "RIGHT", GAP, 0)
        return launcher
    end
    -- Sin sitio: colgada bajo la fila, detras de las que ya cuelguen
    InvertTab(launcher, true)
    local hanging = LastAt(tabs, tabs:GetBottom() + HANGING_RISE - 13, math.huge)
    if hanging then
        launcher:SetPoint("TOPLEFT", hanging, "TOPRIGHT", GAP, 0)
    else
        launcher:SetPoint("TOPLEFT", tabs, "BOTTOMRIGHT", GAP, HANGING_RISE)
    end
    return last or tabs
end

-- ------------------------------------------
-- Estado: abierta o cerrada, y repintado
-- ------------------------------------------
local Activate, WatchWhatsTraining

local function GamepadUI()
    return InputUtil and InputUtil.IsGamepadUIEnabled and InputUtil.IsGamepadUIEnabled() or false
end

local function Sync()
    if not book then return end
    WatchWhatsTraining()
    local tabs = book.CategoryTabSystem
    local preview = book.SearchPreviewContainer
    local gamepad = GamepadUI()
    if gamepad or tabs.selectedTabID ~= shownTab or book.SearchBox:HasFocus() or (preview and preview:IsShown()) then
        active = false
    end
    if gamepad or not book:IsVisible() or not (ns.db and ns.db.spellbookTab) then
        root:Hide()
        launcher:Hide()
        return
    end

    -- Bajo el borde del marco, como las pestanas del juego y las de WhatsTraining
    local border = PlayerSpellsFrame.NineSlice
    local level = border and math.max(1, border:GetFrameLevel() - 10) or PlayerSpellsFrame:GetFrameLevel()
    local scale = book:GetEffectiveScale() / PlayerSpellsFrame:GetEffectiveScale()
    for _, frame in ipairs({ root, launcher }) do
        frame:SetScale(scale)
        frame:SetFrameStrata(PlayerSpellsFrame:GetFrameStrata())
        frame:SetFrameLevel(level)
    end
    launcher:SetFrameLevel(level + 5)
    returnTab:SetFrameLevel(level + 5)
    page:SetFrameLevel(level + 2)
    right:SetFrameLevel(level + 2)

    local rowEnd = PlaceLauncher(tabs)
    SelectTab(launcher, active)
    launcher:Show()
    if not active then return root:Hide() end

    -- Tapa el buscador y el desplegable (a la derecha de la fila) y las paginas
    attic:ClearAllPoints()
    attic:SetPoint("TOP", root, "TOP")
    attic:SetPoint("BOTTOM", root, "TOP", 0, -HEADER_HEIGHT)
    attic:SetPoint("RIGHT", root, "RIGHT")
    attic:SetPoint("LEFT", rowEnd or tabs, "RIGHT")
    local minimized = book.isMinimized
    for _, frame in ipairs(covers) do
        frame.whole:SetShown(minimized)
        frame.left:SetShown(not minimized)
        frame.right:SetShown(not minimized)
    end
    -- Libro grande: la guia ocupa las dos paginas
    local width = PageWidth(minimized)
    page:SetWidth(width)
    right:SetWidth(width)
    right:SetShown(not minimized)

    -- La pestana del juego elegida, sin brillo: pulsarla vuelve al libro
    local native = tabs.selectedTabID and tabs:GetTabButton(tabs.selectedTabID)
    returnTab:SetShown(native ~= nil)
    if native then
        returnTab:ClearAllPoints()
        returnTab:SetPoint("CENTER", native)
        returnTab.icon:SetTexture(native.Icon and native.Icon:GetTexture())
    end
    root:Show()
end

-- Los demas addons colocan su pestana un poco despues: se repinta en el siguiente frame
local function Request()
    if queued then return end
    queued = true
    C_Timer.After(0, function()
        queued = false
        Sync()
    end)
end

function Activate(on)
    if on then
        -- Una sola pagina encima: si WhatsTraining tiene la suya abierta, se cierra
        -- (antes de encender la nuestra: su clic apaga la nuestra, ver WatchWhatsTraining)
        local wt = _G.WhatsTrainingLauncher
        if wt and _G.WhatsTrainingFrame and _G.WhatsTrainingFrame:IsVisible() then wt:Click() end
        shownTab = book.CategoryTabSystem.selectedTabID
        PlaySound(SOUNDKIT.IG_SPELLBOOK_OPEN)
    end
    active = on
    Sync()
end

-- Si se abre la pagina de WhatsTraining, se cierra la nuestra. Su pestana se
-- crea al entrar al juego, puede que despues del libro: se engancha al pintar.
local watching
function WatchWhatsTraining()
    local wt = _G.WhatsTrainingLauncher
    if watching or not wt then return end
    watching = true
    wt:HookScript("OnClick", function()
        if active then
            active = false
            Sync()
        end
    end)
end

-- ------------------------------------------
-- Ventana propia (interfaz de mando del juego): el pergamino del libro y sus dos paginas
-- ------------------------------------------
local WINDOW_PAGE = 380

-- Las paginas de la guia, en el libro (root) o en la ventana
local function MovePages(inWindow)
    local host = inWindow and window or root
    for _, frame in ipairs({ page, right }) do
        frame:SetParent(host)
        frame:SetFrameLevel(host:GetFrameLevel() + 2) -- en el libro, Sync la vuelve a poner
        frame:ClearAllPoints()
    end
    if inWindow then
        page:SetPoint("TOPLEFT", host, "TOPLEFT", 30, -40)
        page:SetPoint("BOTTOMLEFT", host, "BOTTOMLEFT", 30, 10)
        right:SetPoint("TOPRIGHT", host, "TOPRIGHT", -20, -40)
        right:SetPoint("BOTTOMRIGHT", host, "BOTTOMRIGHT", -20, 10)
        page:SetWidth(WINDOW_PAGE)
        right:SetWidth(WINDOW_PAGE)
        right:Show()
    else
        page:SetPoint("TOPLEFT", root, "TOPLEFT", PAGE_LEFT, PAGE_TOP)
        page:SetPoint("BOTTOMLEFT", root, "BOTTOMLEFT", PAGE_LEFT, PAGE_BOTTOM)
        right:SetPoint("TOPRIGHT", root, "TOPRIGHT", -PAGE_RIGHT, PAGE_TOP)
        right:SetPoint("BOTTOMRIGHT", root, "BOTTOMRIGHT", -PAGE_RIGHT, PAGE_BOTTOM)
    end
end

local function CreateWindow()
    window = CreateFrame("Frame", "RotationGuideWindow", UIParent)
    window:Hide()
    window:SetSize(WINDOW_PAGE * 2 + 90, 620)
    window:SetPoint("CENTER")
    window:SetFrameStrata("HIGH")
    window:SetToplevel(true)
    window:SetClampedToScreen(true)
    window:EnableMouse(true)
    window:SetMovable(true)
    window:RegisterForDrag("LeftButton")
    window:SetScript("OnDragStart", window.StartMoving)
    window:SetScript("OnDragStop", window.StopMovingOrSizing)
    table.insert(UISpecialFrames, "RotationGuideWindow") -- Esc la cierra
    local backing = window:CreateTexture(nil, "BACKGROUND")
    backing:SetAllPoints()
    backing:SetColorTexture(BACKING[1], BACKING[2], BACKING[3], 1)
    local left = window:CreateTexture(nil, "BACKGROUND", nil, 1)
    left:SetAtlas(SKIN.pageLeft)
    left:SetPoint("TOPLEFT")
    left:SetPoint("BOTTOMRIGHT", window, "BOTTOM")
    local rightArt = window:CreateTexture(nil, "BACKGROUND", nil, 1)
    rightArt:SetAtlas(SKIN.pageRight)
    rightArt:SetPoint("TOPLEFT", window, "TOP")
    rightArt:SetPoint("BOTTOMRIGHT")
    local close = CreateFrame("Button", nil, window, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -4, -4)
    window:SetScript("OnShow", function() PlaySound(SOUNDKIT.IG_SPELLBOOK_OPEN) end)
    window:SetScript("OnHide", function()
        PlaySound(SOUNDKIT.IG_SPELLBOOK_CLOSE)
        MovePages(false)
    end)
    ns.GamepadNavFor(window) -- con mando, sus botones son de la ventana (UI/GamepadNav.lua)
end

local function ToggleWindow()
    if window and window:IsShown() then return window:Hide() end
    -- Las paginas usan plantillas del libro: se cargan con el (sin abrirlo)
    if not page and PlayerSpellsFrame_LoadUI then PlayerSpellsFrame_LoadUI() end
    if not page then return end
    if not window then CreateWindow() end
    if book and book:IsVisible() then HideUIPanel(PlayerSpellsFrame) end
    MovePages(true)
    window:Show()
end

-- /rg guide: abre el libro en la guia; si ya esta en ella, cierra el libro.
-- Con la interfaz de mando del juego, la ventana propia.
function ns.SpellBookGuide()
    if GamepadUI() then return ToggleWindow() end
    if window and window:IsShown() then window:Hide() end
    if book and book:IsVisible() then
        if active then HideUIPanel(PlayerSpellsFrame) else Activate(true) end
        return
    end
    pending = true
    if PlayerSpellsUtil and PlayerSpellsUtil.OpenToSpellBookTab then
        PlayerSpellsUtil.OpenToSpellBookTab()
    elseif ToggleSpellBook then
        ToggleSpellBook(BOOKTYPE_SPELL)
    end
end

-- Opciones > General: la casilla la enciende y apaga al momento
ns.PlaceSpellBookTab = function() Sync() end

-- ------------------------------------------
-- Montaje, cuando carga el libro
-- ------------------------------------------
local function Create()
    book = PlayerSpellsFrame and PlayerSpellsFrame.SpellBookFrame
    if not book or root then return end

    root = CreateFrame("Frame", "RotationGuideSpellBook", PlayerSpellsFrame)
    root:Hide()
    root:SetAllPoints(book)
    local content = Cover()
    content:SetPoint("TOPLEFT", root, "TOPLEFT", 0, -HEADER_HEIGHT)
    content:SetPoint("BOTTOMRIGHT", root, "BOTTOMRIGHT")
    attic = Cover()

    launcher = MakeTab(PlayerSpellsFrame, LOGO)
    launcher:SetSize(TAB_WIDTH, 32)
    launcher:Hide()
    launcher:SetScript("OnClick", function() Activate(not active) end)
    launcher:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText("|cffd597ffRotation Guide|r")
        GameTooltip:AddLine(L.GUIDE_TAB_TIP, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    launcher:SetScript("OnLeave", GameTooltip_Hide)

    returnTab = MakeTab(root)
    SelectTab(returnTab, false)
    Cover():SetAllPoints(returnTab) -- tapa el brillo de la pestana del juego
    returnTab:SetScript("OnClick", function() Activate(false) end)

    page = CreateFrame("Frame", "RotationGuideGuide", root)
    page:SetWidth(600)
    right = CreateFrame("Frame", "RotationGuideGuideRight", root)
    right:SetWidth(600)
    MovePages(false)
    ns.Guide.Build(page, right)

    -- Con mando (sin la interfaz de mando del juego), la guia se recorre con UI/GamepadNav.lua:
    -- B vuelve al libro, como la pestana del juego que estaba elegida
    root.padCanGoBack = function() return true end
    root.padGoBack = function()
        Activate(false)
        return true
    end
    ns.GamepadNavFor(root)

    -- Eventos y no hooksecurefunc, como WhatsTraining (con taintLog se porta mal)
    for _, event in ipairs({ "SpellBookFrame.Show", "SpellBookFrame.Hide", "SpellBookFrame.DisplayedSpellsChanged" }) do
        EventRegistry:RegisterCallback("PlayerSpellsFrame." .. event, Request, root)
    end
    EventRegistry:RegisterCallback("SpellSearchBox.FocusedGained", Request, root)
    EventRegistry:RegisterCallback("SpellSearchPreview.FocusedGained", Request, root)
    book:HookScript("OnSizeChanged", Request)
    book:HookScript("OnShow", function()
        if pending then
            pending = false
            Activate(true)
        end
        Request()
    end)
    book:HookScript("OnHide", Sync)
    root:RegisterEvent("UI_SCALE_CHANGED")
    root:RegisterEvent("DISPLAY_SIZE_CHANGED")
    root:SetScript("OnEvent", Request)
    if book:IsVisible() then Request() end
end

if EventUtil and EventUtil.ContinueOnAddOnLoaded then
    EventUtil.ContinueOnAddOnLoaded("Blizzard_PlayerSpells", Create)
end
