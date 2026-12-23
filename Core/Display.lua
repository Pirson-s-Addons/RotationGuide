local ADDON_NAME, ns = ...

-- ==========================================
-- PRESENTACION: brillo en la barra + icono movible
-- ==========================================

local Display = {}
ns.Display = Display

local Clean = ns.Clean

-- Barras de Blizzard; las de Bartender4, ElvUI y Dominos, en ScanAddonBars
local BARS = {
    "ActionButton", "MultiBarBottomLeftButton", "MultiBarBottomRightButton",
    "MultiBarRightButton", "MultiBarLeftButton", "MultiBar5Button",
    "MultiBar6Button", "MultiBar7Button",
}

local buttonsByName = {}
local keyByName = {}
local macroButtons = {} -- { name, button, key }: hechizos de una macro que no son el que muestra
local totemBar = {}     -- elemento (1 fuego, 2 tierra, 3 agua, 4 aire) -> totem puesto en la barra de totems
local glowing

-- Nombre del comando de enlace de cada barra (para leer su tecla)
local BINDING = {
    ActionButton = "ACTIONBUTTON",
    MultiBarBottomLeftButton = "MULTIACTIONBAR1BUTTON",
    MultiBarBottomRightButton = "MULTIACTIONBAR2BUTTON",
    MultiBarRightButton = "MULTIACTIONBAR3BUTTON",
    MultiBarLeftButton = "MULTIACTIONBAR4BUTTON",
    MultiBar5Button = "MULTIACTIONBAR5BUTTON",
    MultiBar6Button = "MULTIACTIONBAR6BUTTON",
    MultiBar7Button = "MULTIACTIONBAR7BUTTON",
}

local function KeyText(command)
    local key = GetBindingKey(command)
    return key and GetBindingText(key, "", true) or ""
end

-- Hechizos conocidos que nombra el texto de la macro de un hueco. El juego no da el numero
-- de la macro si muestra un hechizo: se busca por su nombre.
-- ponytail: con dos macros del mismo nombre se lee la primera
local function MacroSpells(slot)
    local title = C_ActionBar and C_ActionBar.GetActionText and Clean(C_ActionBar.GetActionText(slot))
    local index = title and GetMacroIndexByName(title) or 0
    return index > 0 and ns.State.SpellsInMacro(Clean(GetMacroBody(index))) or nil
end

-- Hechizos de un hueco: uno, o todos los aprendidos si es un desplegable (sellos, auras,
-- portales...: la barra de mando los usa mucho)
-- Segundo valor: los demas hechizos de una macro
local function SpellNamesInSlot(slot)
    if not slot or not Clean(HasAction(slot)) then return {} end
    local kind, id, subType = GetActionInfo(slot)
    kind, id = Clean(kind), Clean(id)
    if kind == "flyout" and id and C_Flyout and C_Flyout.GetFlyoutInfo then
        local names = {}
        local info = C_Flyout.GetFlyoutInfo(id)
        for i = 1, info and info.numSlots or 0 do
            local spell = C_Flyout.GetFlyoutSlotInfo(id, i)
            local name = spell and spell.isKnown and C_Spell.GetSpellName(spell.overrideSpellID or spell.spellID)
            if name then table.insert(names, name) end
        end
        return names
    end
    if kind == "macro" then
        -- Si la macro muestra un hechizo, el id ya es el del hechizo y no el de la macro
        if Clean(subType) ~= "spell" then id = id and Clean(GetMacroSpell(id)) end
        local shown = id and C_Spell.GetSpellName(id)
        return { shown }, ns.db.macros and MacroSpells(slot) or nil
    elseif kind ~= "spell" then
        return {}
    end
    return { id and C_Spell.GetSpellName(id) }
end

local function AddButton(name, button, key)
    buttonsByName[name] = buttonsByName[name] or {}
    table.insert(buttonsByName[name], button)
    if (keyByName[name] or "") == "" then keyByName[name] = key() end
end

-- Los hechizos de un hueco, a su boton
local function AddSlot(slot, button, key)
    local names, others = SpellNamesInSlot(slot)
    for _, name in ipairs(names) do AddButton(name, button, key) end
    for _, name in ipairs(others or {}) do table.insert(macroButtons, { name, button, key }) end
end

-- Al final: una macro solo brilla por un hechizo que no muestra si no hay otro boton para el
local function AddMacroButtons()
    local direct = {}
    for name in pairs(buttonsByName) do direct[name] = true end
    for _, entry in ipairs(macroButtons) do
        if not direct[entry[1]] then AddButton(entry[1], entry[2], entry[3]) end
    end
    wipe(macroButtons)
end

-- Barra de totems de Blizzard: solo la pagina elegida, las otras estan ocultas
local function ScanTotemBar()
    local bar = MultiCastActionBarFrame
    if not (bar and bar:IsShown()) then return end
    if not bar.RotationGuideHooked and ChangeMultiCastActionPage then
        bar.RotationGuideHooked = true
        hooksecurefunc("ChangeMultiCastActionPage", function() C_Timer.After(0, Display.Refresh) end)
    end
    local first = ((bar.currentPage or 1) - 1) * 4
    for i = first + 1, first + 4 do
        local button = _G["MultiCastActionButton" .. i]
        if button then
            AddSlot(button.action, button, function() return KeyText("MULTICASTACTIONBUTTON" .. i) end)
            local name = SpellNamesInSlot(button.action)[1]
            if name then totemBar[(button:GetID() - 1) % 4 + 1] = name end
        end
    end
end

-- Para State: el totem que el jugador lleva en su barra para ese elemento, si hay barra
-- de totems a la vista y si un hechizo esta en algun boton
function Display.TotemInBar(slot) return totemBar[slot] end
function Display.HasTotemBar()
    return MultiCastActionBarFrame and MultiCastActionBarFrame:IsShown()
        and not (InputUtil and InputUtil.IsGamepadUIEnabled and InputUtil.IsGamepadUIEnabled()) or false
end
function Display.HasButton(name) return buttonsByName[name] ~= nil end

-- Icono de un boton del mando (PAD1, PADLTRIGGER...) con los dibujos del mando conectado
local function PadGlyph(key)
    local util = key and InputIconTextureSetUtility
    local ok, atlas = pcall(function() return util.GetNormalActiveInputIconButtonTexture(key) end)
    if ok and atlas then return "|A:" .. atlas .. ":{s}:{s}|a" end -- {s}: tamano de la tecla, en Show
    return key and GetBindingText(key, "", true) or ""
end

-- Barras del modo mando del juego (Blizzard_GamepadActionBars): arriba sin modificador,
-- izquierda L2, derecha R2, abajo L2+R2. Cada boton lleva su boton del mando en ButtonIcon.
local L2, R2 = GAMEPAD_TRIGGER_LEFT or "PADLTRIGGER", GAMEPAD_TRIGGER_RIGHT or "PADRTRIGGER"
local PAD_BARS = { topBar = {}, leftBar = { L2 }, rightBar = { R2 }, bottomBar = { L2, R2 } }

local function ScanGamepadBars()
    local unit = GamepadMainActionBarFrame and GamepadMainActionBarFrame.PageUnit
    local bars = unit and unit.actionBars
    if not bars then return end
    -- Al cambiar de pagina (L1+L2...) los botones cambian de hechizo: se vuelven a leer.
    -- hooksecurefunc y no AddPageChangeCallback, para no ensuciar el codigo seguro del juego.
    if not unit.RotationGuideHooked and unit.SetCurrentPage then
        unit.RotationGuideHooked = true
        hooksecurefunc(unit, "SetCurrentPage", function() C_Timer.After(0, Display.Refresh) end)
    end
    for barKey, mods in pairs(PAD_BARS) do
        local bar = bars[barKey]
        local prefix = ""
        for _, mod in ipairs(mods) do prefix = prefix .. PadGlyph(mod) end
        for _, button in ipairs(bar and bar.actionButtons or {}) do
            AddSlot(button.action, button, function()
                return prefix .. PadGlyph(button.ButtonIcon and button.ButtonIcon.mappedButtonKey)
            end)
        end
    end
end

local function ScanLibButtons(lib)
    for button in pairs(lib:GetAllButtons()) do
        local kind, slot = button:GetAction()
        AddSlot(kind == "action" and slot or nil, button, function()
            local config = button.config or {}
            local key = config.keyBoundTarget and KeyText(config.keyBoundTarget) or ""
            if key ~= "" or not button:GetName() then return key end
            return KeyText(("CLICK %s:%s"):format(button:GetName(), config.keyBoundClickButton or "LeftButton"))
        end)
    end
end

-- Barras de otros addons. Bartender4 y ElvUI usan LibActionButton (ElvUI, su copia con otro
-- nombre); Dominos aprovecha los botones de Blizzard y crea DominosActionButton<n> para el resto.
local function ScanAddonBars()
    if LibStub and LibStub.IterateLibraries then
        for lib, api in LibStub:IterateLibraries() do
            if lib:find("^LibActionButton%-1%.0") and api.GetAllButtons then ScanLibButtons(api) end
        end
    end
    for i = 1, Dominos and 168 or 0 do
        local button = _G["DominosActionButton" .. i]
        if button then
            AddSlot(button:GetAttribute("action"), button, function()
                return KeyText(button:GetAttribute("commandName") or "")
            end)
        end
    end
end

function Display.ScanBars()
    wipe(buttonsByName)
    wipe(keyByName)
    wipe(macroButtons)
    wipe(totemBar)
    -- Con la interfaz de mando solo cuenta el anillo; con la de teclado, solo sus barras
    -- (las del anillo siguen existiendo ocultas: no se mezclan sus botones con las teclas)
    if InputUtil and InputUtil.IsGamepadUIEnabled and InputUtil.IsGamepadUIEnabled() then
        ScanGamepadBars()
        return AddMacroButtons()
    end
    ScanAddonBars() -- antes: sus teclas mandan sobre las de las barras de Blizzard que esconden
    for _, prefix in ipairs(BARS) do
        for i = 1, 12 do
            local button = _G[prefix .. i]
            if button then AddSlot(button.action, button, function() return KeyText(BINDING[prefix] .. i) end) end
        end
    end
    ScanTotemBar()
    -- Barra de posturas: auras de paladin, posturas, formas de druida, sigilo
    for i = 1, 10 do
        local button = _G["StanceButton" .. i]
        local id = button and Clean((select(4, GetShapeshiftFormInfo(button:GetID()))))
        local name = id and C_Spell.GetSpellName(id)
        if name then AddButton(name, button, function() return KeyText("SHAPESHIFTBUTTON" .. i) end) end
    end
    AddMacroButtons()
end

-- Brillos sobre un boton o un icono: rotacion en verde, cura en rojo, interrupcion en azul
local GLOWS = {
    RotationGuideGlow = { 0.3, 1, 0.3, 4, 0 },
    RotationGuideHeal = { 1, 0.2, 0.2, 6, 1 },
    RotationGuideKick = { 0.3, 0.65, 1, 8, 2 },
}

local function Overlay(button, field)
    field = field or "RotationGuideGlow"
    if not button[field] then
        local style = GLOWS[field]
        local glow = button:CreateTexture(nil, "OVERLAY", nil, style[5])
        glow:SetTexture("Interface\\Buttons\\CheckButtonHilight")
        glow:SetBlendMode("ADD")
        glow:SetVertexColor(style[1], style[2], style[3])
        glow:SetPoint("TOPLEFT", -style[4], style[4])
        glow:SetPoint("BOTTOMRIGHT", style[4], -style[4])
        button[field] = glow
    end
    return button[field]
end

local function Glow(name, on)
    for _, button in ipairs(buttonsByName[name] or {}) do
        Overlay(button):SetShown(on)
    end
end

-- notInterruptible puede llegar secreto en combate: no se compara, lo evalua el juego
local function ShowIfInterruptible(region, notInterruptible)
    if issecretvalue and issecretvalue(notInterruptible) then
        if region.SetAlphaFromBoolean then region:SetAlphaFromBoolean(notInterruptible, 0, 1) else region:SetAlpha(1) end
    else
        region:SetAlpha(notInterruptible and 0 or 1)
    end
    region:Show()
end

-- ------------------------------------------
-- Icono: se arrastra con Mayus pulsada mientras no este bloqueado
-- ------------------------------------------
local icon, healIcon, kickIcon

-- Posiciones de la tecla dentro del icono y su separacion del borde
Display.POSITIONS = { "TOPLEFT", "TOP", "TOPRIGHT", "LEFT", "CENTER", "RIGHT", "BOTTOMLEFT", "BOTTOM", "BOTTOMRIGHT" }
local ANCHOR = {
    TOPLEFT = { 2, -2 }, TOP = { 0, -2 }, TOPRIGHT = { -2, -2 },
    LEFT = { 2, 0 }, CENTER = { 0, 0 }, RIGHT = { -2, 0 },
    BOTTOMLEFT = { 2, 2 }, BOTTOM = { 0, 2 }, BOTTOMRIGHT = { -2, 2 },
}

local function CreateIcon()
    icon = CreateFrame("Frame", "RotationGuideIcon", UIParent)
    icon:SetSize(48, 48)
    icon:SetFrameStrata("LOW") -- por debajo de las ventanas (MEDIUM): no las tapa
    icon:SetMovable(true)
    icon:EnableMouse(true)
    icon:RegisterForDrag("LeftButton")
    icon:SetScript("OnDragStart", function(self)
        if not ns.db.locked and IsShiftKeyDown() then self:StartMoving() end
    end)
    icon:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, relative, x, y = self:GetPoint()
        ns.db.point = { point, relative, x, y }
    end)
    -- Desbloqueado (si no, deja pasar el raton): como moverlo y como fijarlo
    icon:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText("|cffd597ffRotation Guide|r")
        GameTooltip:AddLine(ns.L.ICON_DRAG_TIP, 1, 1, 1, true)
        GameTooltip:AddLine(ns.L.ICON_LOCK_TIP, 0.6, 0.6, 0.6, true)
        GameTooltip:Show()
    end)
    icon:SetScript("OnLeave", function() GameTooltip:Hide() end)
    icon.texture = icon:CreateTexture(nil, "ARTWORK")
    icon.texture:SetAllPoints()
    icon.keyText = icon:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
    icon.keyText:SetPoint("BOTTOMRIGHT", -2, 2)
    -- Al cambiar de hechizo aparece grande y encoge a su tamano (como ConRO)
    icon.pop = icon:CreateAnimationGroup()
    local grow = icon.pop:CreateAnimation("Scale")
    grow:SetScaleFrom(1.6, 1.6)
    grow:SetScaleTo(1, 1)
    grow:SetDuration(0.25)
    grow:SetSmoothing("OUT")
    Display.PlaceIcon()
end

function Display.PlaceIcon()
    if not icon then return end
    local size = ns.db.iconSize
    icon:SetSize(size, size)
    if healIcon then healIcon:SetSize(size, size) end
    if kickIcon then kickIcon:SetSize(size, size) end
    local p = ns.db.point
    icon:ClearAllPoints()
    icon:SetPoint(p[1], UIParent, p[2], p[3], p[4])
    icon:EnableMouse(not ns.db.locked)
    Display.StyleKey(icon.keyText)
end

-- Letra, tamano y sitio de la tecla; lo usan el icono y su muestra en Opciones
function Display.StyleKey(key)
    local font = NumberFontNormal:GetFont()
    key:SetFont(font, ns.db.keybindSize, "OUTLINE")
    key:ClearAllPoints()
    local pos = ns.db.keybindPos
    key:SetPoint(pos, ANCHOR[pos][1], ANCHOR[pos][2])
end

-- Para la muestra de Opciones: el hechizo que se recomienda ahora o una interrogacion
function Display.SampleTexture()
    return ns.nextSpell and C_Spell.GetSpellTexture(ns.nextSpell) or "Interface\\Icons\\INV_Misc_QuestionMark"
end

-- spellID nil = nada que recomendar
function Display.Show(spellID)
    local name = spellID and C_Spell.GetSpellName(spellID)
    local changed = name ~= glowing
    if changed then
        if glowing then Glow(glowing, false) end
        if name and ns.db.glow then Glow(name, true) end
        glowing = name
    end
    if not ns.db.icon then
        if icon then icon:Hide() end
        return
    end
    if not icon then CreateIcon() end
    if spellID then
        icon.texture:SetTexture(C_Spell.GetSpellTexture(spellID))
        -- Los iconos del mando, algo mas grandes que la letra para que se distingan
        local key = (ns.db.keybind and name and keyByName[name] or ""):gsub("{s}", math.floor(ns.db.keybindSize * 1.4))
        icon.keyText:SetText(key)
        icon:Show()
        if changed and ns.db.animate then icon.pop:Restart() end
    else
        icon:Hide()
    end
end

-- ------------------------------------------
-- Cura: la vida es secreta, asi que no se compara en Lua. El juego evalua
-- una curva escalonada (1 por debajo del umbral, 0 por encima) sobre la vida
-- y el resultado secreto va directo a SetAlpha, que si lo acepta.
-- ------------------------------------------
local healCurve, healCurveAt
local healGlowing

local function HealCurve()
    if healCurveAt ~= ns.db.healAt then
        healCurve = C_CurveUtil.CreateCurve()
        healCurve:SetType(Enum.LuaCurveType.Step)
        healCurve:AddPoint(0, 1)
        healCurve:AddPoint(ns.db.healAt / 100, 0)
        healCurveAt = ns.db.healAt
    end
    return healCurve
end

local function HealGlow(name, alpha)
    for _, button in ipairs(buttonsByName[name] or {}) do
        local glow = Overlay(button, "RotationGuideHeal")
        if alpha then
            glow:SetAlpha(alpha)
            glow:Show()
        else
            glow:Hide()
        end
    end
end

-- Icono que acompana al de rotacion, con el brillo de su color (cura o interrupcion)
local function SideIcon(name, field)
    local frame = CreateFrame("Frame", name, UIParent)
    frame:SetSize(ns.db.iconSize, ns.db.iconSize)
    frame:SetFrameStrata("LOW")
    frame:SetFrameLevel(20)
    frame:EnableMouse(false)
    frame.texture = frame:CreateTexture(nil, "ARTWORK")
    frame.texture:SetAllPoints()
    Overlay(frame, field)
    return frame
end

-- Icono de cura encima del de rotacion: cuando aparece, lo tapa
local function CreateHealIcon()
    healIcon = SideIcon("RotationGuideHealIcon", "RotationGuideHeal")
end

-- spellID nil = sin cura lista (o desactivada con /rg heal 0)
function Display.ShowHeal(spellID)
    local name = spellID and ns.db.healAt > 0 and C_Spell.GetSpellName(spellID) or nil
    if not name then
        if healGlowing then HealGlow(healGlowing, nil) end
        healGlowing = nil
        if healIcon then healIcon:Hide() end
        return
    end
    local alpha = UnitHealthPercent("player", true, HealCurve())
    if healGlowing and healGlowing ~= name then HealGlow(healGlowing, nil) end
    healGlowing = name
    if ns.db.glow then HealGlow(name, alpha) end
    if not ns.db.icon then
        if healIcon then healIcon:Hide() end
        return
    end
    if not icon then
        CreateIcon()
        icon:Hide()
    end
    if not healIcon then
        CreateHealIcon()
        healIcon:SetPoint("CENTER", icon, "CENTER")
    end
    healIcon.texture:SetTexture(C_Spell.GetSpellTexture(spellID))
    healIcon:SetAlpha(alpha)
    healIcon:Show()
end

-- ------------------------------------------
-- Interrupcion: el objetivo lanza algo que se puede cortar y tu interrupcion esta lista.
-- Brillo azul en su boton e icono a la izquierda del de rotacion, que late.
-- ------------------------------------------
local kickGlowing

local function KickGlow(name, on, notInterruptible)
    for _, button in ipairs(buttonsByName[name] or {}) do
        local glow = Overlay(button, "RotationGuideKick")
        if on then ShowIfInterruptible(glow, notInterruptible) else glow:Hide() end
    end
end

local function CreateKickIcon()
    kickIcon = SideIcon("RotationGuideKickIcon", "RotationGuideKick")
    kickIcon:SetPoint("RIGHT", icon, "LEFT", -10, 0)
    local pulse = kickIcon.RotationGuideKick:CreateAnimationGroup()
    pulse:SetLooping("BOUNCE")
    local fade = pulse:CreateAnimation("Alpha")
    fade:SetFromAlpha(1)
    fade:SetToAlpha(0.25)
    fade:SetDuration(0.3)
    pulse:Play()
end

-- spellID: la interrupcion lista (Engine.Next sobre ns.Interrupts), o nil
function Display.ShowInterrupt(spellID)
    local casting, notInterruptible
    if spellID then casting, notInterruptible = ns.State.TargetCast() end
    local name = casting and C_Spell.GetSpellName(spellID) or nil
    if kickGlowing and kickGlowing ~= name then KickGlow(kickGlowing, false) end
    kickGlowing = name
    -- notInterruptible nil (no se sabe) cuenta como interrumpible, como en la barra del juego
    if name and ns.db.glow then KickGlow(name, true, notInterruptible) end
    if not (name and ns.db.icon) then
        if kickIcon then kickIcon:Hide() end
        return
    end
    if not icon then
        CreateIcon()
        icon:Hide()
    end
    if not kickIcon then CreateKickIcon() end
    kickIcon.texture:SetTexture(C_Spell.GetSpellTexture(spellID))
    ShowIfInterruptible(kickIcon, notInterruptible)
end

-- Tras cambiar barras hay que volver a pintar el brillo sobre los botones nuevos
function Display.Refresh()
    if glowing then Glow(glowing, false) end
    glowing = nil
    if healGlowing then HealGlow(healGlowing, nil) end
    healGlowing = nil
    if kickGlowing then KickGlow(kickGlowing, false) end
    kickGlowing = nil
    Display.ScanBars()
end
