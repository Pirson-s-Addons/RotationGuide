local ADDON_NAME, ns = ...
local L = ns.L

-- ==========================================
-- PLAN DE TALENTOS en la ventana de talentos del juego
-- ==========================================
-- Un desplegable junto al buscador elige la rama y la build (las de Data/Talents.lua,
-- la misma eleccion que la guia del libro). Sobre cada talento de la build que falta
-- pinta su orden (1 = el siguiente) y cuantos puntos poner; en verde lo que ya
-- puedes poner, en amarillo lo que viene despues. En rojo, los puntos que sobran
-- (talentos que la build no lleva, o con mas rango): "-N" a quitar.
-- La logica, en Guide.TalentPlan.

local GREEN = { 0.25, 1, 0.25 }
local YELLOW = { 1, 0.82, 0 }
local RED = { 1, 0.15, 0.1 }

local frame, dropdown
local overlays = {}  -- boton de talento -> marca
local queued = false

-- Rama pintada: la elegida en este grupo de talentos (0 = ninguna) o la de tus talentos
local function PlanSpec()
    local spec = ns.GetPlan()
    if spec == nil then spec = ns.spec or 1 end
    return spec
end

local function BuildIndex(spec, builds)
    local index = ns.char and ns.char.talentBuild and ns.char.talentBuild[spec]
    return builds[index] and index or 1
end

local function Choose(spec, index)
    if not ns.char then return end
    ns.SetPlan(spec)
    if index then
        ns.char.talentBuild = ns.char.talentBuild or {}
        ns.char.talentBuild[spec] = index
    end
    ns.TalentPlanner.Refresh()
    -- La build elige la rama de la rotacion (DetectSpec); LoadRotation tambien repinta la guia
    if ns.db and ns.LoadRotation then ns.LoadRotation() end
end

local function Menu(_, root)
    local talents = ns.Talents[ns.class] or {}
    for spec, info in ipairs(ns.Rotations[ns.class] or {}) do
        local builds = talents[spec]
        if builds then
            local sub = root:CreateButton(info.name)
            for index, build in ipairs(builds) do
                sub:CreateRadio(L["BUILD_" .. build.name],
                    function() return PlanSpec() == spec and BuildIndex(spec, builds) == index end,
                    function() Choose(spec, index) end)
            end
        end
    end
    root:CreateDivider()
    root:CreateRadio(L.TALENT_PLAN_OFF, function() return PlanSpec() == 0 end, function() Choose(0) end)
end

-- Marca sobre un boton: brillo, orden arriba a la izquierda y puntos abajo
local function Mark(button)
    local mark = overlays[button]
    if mark then return mark end
    mark = CreateFrame("Frame", nil, button)
    mark:SetAllPoints()
    mark.glow = mark:CreateTexture(nil, "OVERLAY")
    mark.glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
    mark.glow:SetBlendMode("ADD")
    mark.glow:SetPoint("CENTER")
    mark.back = mark:CreateTexture(nil, "OVERLAY")
    mark.back:SetColorTexture(0, 0, 0, 0.75)
    mark.back:SetSize(20, 16)
    mark.back:SetPoint("TOPLEFT", -6, 6)
    mark.order = mark:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    mark.order:SetPoint("CENTER", mark.back)
    mark.points = mark:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
    mark.points:SetPoint("BOTTOMLEFT", -4, -2)
    -- Latido del brillo para el siguiente talento en el modo paso a paso
    mark.pulse = mark.glow:CreateAnimationGroup()
    mark.pulse:SetLooping("BOUNCE")
    local fade = mark.pulse:CreateAnimation("Alpha")
    fade:SetFromAlpha(1)
    fade:SetToAlpha(0.2)
    fade:SetDuration(0.6)
    -- Tras el tooltip del juego, una linea con el paso
    button:HookScript("OnEnter", function()
        local m = overlays[button]
        if m and m:IsShown() and m.tip and GameTooltip:IsOwned(button) then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(m.tip, m.color[1], m.color[2], m.color[3], true)
            GameTooltip:Show()
        end
    end)
    overlays[button] = mark
    return mark
end

-- Pone la marca del boton en un color (brillo fuerte si bright) y la muestra
local function Paint1(button, color, bright)
    local mark = Mark(button)
    mark.color = color
    mark:SetFrameLevel(button:GetFrameLevel() + 10)
    local size = button:GetWidth() * 1.8
    mark.glow:SetSize(size, size)
    mark.glow:SetVertexColor(color[1], color[2], color[3], bright and 1 or 0.6)
    mark.order:SetTextColor(color[1], color[2], color[3])
    mark.points:SetTextColor(color[1], color[2], color[3])
    mark.pulse:Stop()
    mark:Show()
    return mark
end

-- Borde de estado del juego (verde = se puede poner) en gris, o como estaba.
-- Blizzard solo le cambia el atlas, nunca el color: el tinte aguanta hasta el siguiente repintado.
local function GreyBorder(button, grey)
    local border = button.StateBorder
    if not border then return end
    border:SetDesaturated(grey)
    local v = grey and 0.45 or 1
    border:SetVertexColor(v, v, v)
end

local function Paint()
    queued = false
    if not (frame and frame:IsVisible()) then return end
    for _, mark in pairs(overlays) do mark:Hide() end
    for button in frame:EnumerateAllTalentButtons() do GreyBorder(button, false) end

    local spec = PlanSpec()
    local specs = ns.Rotations[ns.class] or {}
    local builds = ns.Talents[ns.class] and ns.Talents[ns.class][spec]
    if not builds then
        dropdown:OverrideText(L.TALENT_PLAN_OFF)
        return
    end
    local build = builds[BuildIndex(spec, builds)]
    dropdown:OverrideText((specs[spec] and specs[spec].name or "?") .. ": " .. L["BUILD_" .. build.name])

    -- Botones por id de hechizo y por nombre; rangos con lo que esta sin aplicar
    local bySpell, byName, ranks, spent = {}, {}, {}, 0
    for button in frame:EnumerateAllTalentButtons() do
        local info = button:GetNodeInfo()
        local spell = button.GetSpellID and ns.Clean(button:GetSpellID())
        local rank = info and ns.Clean(info.currentRank) or 0
        spent = spent + rank
        if spell then
            bySpell[spell], ranks[spell] = button, rank
            local name = ns.State.NameOf(spell)
            if name then byName[name] = button end
        end
    end
    local function ButtonOf(spell)
        return bySpell[spell] or byName[ns.State.NameOf(spell) or ""]
    end
    local function RankOf(spell)
        local button = ButtonOf(spell)
        if not button then return nil end
        local info = button:GetNodeInfo()
        return info and ns.Clean(info.currentRank) or 0
    end

    -- Puntos sin gastar: los del contador de la ventana (cuenta lo que esta sin aplicar)
    local currency = frame.treeCurrencyInfo and frame.treeCurrencyInfo[1]
    local budget = currency and ns.Clean(currency.quantity)
    if not budget then budget = math.max(0, UnitLevel("player") - 9) - spent end

    -- Puntos de mas: rango final de cada talento en la build
    local final = {}
    for _, step in ipairs(build.order) do
        local button = ButtonOf(step[2])
        if button then final[button] = math.max(final[button] or 0, step[3]) end
    end
    for button in frame:EnumerateAllTalentButtons() do
        local rank = RankOf(button.GetSpellID and ns.Clean(button:GetSpellID()) or 0) or 0
        local extra = rank - (final[button] or 0)
        if extra > 0 then
            local mark = Paint1(button, RED, false)
            mark.back:Hide()
            mark.order:SetText("")
            mark.points:SetText("-" .. extra)
            mark.tip = string.format(L.TALENT_PLAN_WRONG, final[button] or 0, extra)
        end
    end
    local plan = ns.Guide.TalentPlan(build.order, RankOf, budget)
    -- Paso a paso: solo el siguiente; al poner sus puntos se repinta con el que sigue
    local stepMode = ns.char and ns.char.talentStep
    if stepMode then plan = { plan[1] } end
    -- El verde del juego sale en todo lo que se puede poner: gris salvo lo que el plan
    -- pone ya (los completos, dorados, se quedan como estan)
    local keep = {}
    for _, step in ipairs(plan) do
        local button = step.now and ButtonOf(step.spell)
        if button then keep[button] = true end
    end
    local maxed = TalentButtonUtil and TalentButtonUtil.BaseVisualState.Maxed
    for button in frame:EnumerateAllTalentButtons() do
        if not keep[button] and button.visualState ~= maxed then GreyBorder(button, true) end
    end
    for _, step in ipairs(plan) do
        local button = ButtonOf(step.spell)
        if button and not (overlays[button] and overlays[button]:IsShown()) then
            local mark = Paint1(button, step.now and GREEN or YELLOW, step.now)
            mark.back:Show()
            mark.order:SetText(step.n)
            mark.points:SetText("+" .. step.need)
            if stepMode and step.now then mark.pulse:Play() end
            mark.tip = string.format(step.now and L.TALENT_PLAN_NOW or L.TALENT_PLAN_LATER,
                step.n, step.need, step.target, step.first)
        end
    end
end

local function Request()
    if queued then return end
    queued = true
    C_Timer.After(0, Paint)
end

ns.TalentPlanner = { Refresh = Request }

local function Create()
    frame = PlayerSpellsFrame and PlayerSpellsFrame.TalentsFrame
    if not frame or dropdown then return end
    dropdown = CreateFrame("DropdownButton", nil, frame, "WowStyle1DropdownTemplate")
    dropdown:SetWidth(260)
    dropdown:SetPoint("RIGHT", frame.SearchBox, "LEFT", -36, 0)
    dropdown:SetFrameLevel(frame.SearchBox:GetFrameLevel())
    dropdown:SetupMenu(Menu)
    dropdown:HookScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:SetText(L.TALENT_PLAN_TIP, 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    dropdown:HookScript("OnLeave", GameTooltip_Hide)

    -- Casilla "Paso a paso" a la izquierda del desplegable (ns.char.talentStep)
    local step = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    step:SetSize(26, 26)
    step:SetPoint("RIGHT", dropdown, "LEFT", -4, 0)
    step:SetFrameLevel(frame.SearchBox:GetFrameLevel())
    local label = step:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    label:SetPoint("RIGHT", step, "LEFT", -2, 0)
    label:SetText(L.TALENT_STEP)
    step:SetScript("OnShow", function(self) self:SetChecked(ns.char and ns.char.talentStep or false) end)
    step:GetScript("OnShow")(step)
    step:SetScript("OnClick", function(self)
        if ns.char then ns.char.talentStep = self:GetChecked() or nil end
        Request()
    end)
    step:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:SetText(L.TALENT_STEP_TIP, 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    step:SetScript("OnLeave", GameTooltip_Hide)

    -- Eventos y no hooksecurefunc (como UI/SpellBookTab.lua): se repinta un frame despues
    local events = CreateFrame("Frame")
    for _, event in ipairs({ "TRAIT_NODE_CHANGED", "TRAIT_TREE_CURRENCY_INFO_UPDATED",
        "TRAIT_CONFIG_UPDATED", "PLAYER_LEVEL_UP" }) do
        events:RegisterEvent(event)
    end
    events:SetScript("OnEvent", Request)
    EventRegistry:RegisterCallback("TalentFrameBase.ButtonsUpdated", Request, events)
    frame:HookScript("OnShow", Request)
    Request()
end

if EventUtil and EventUtil.ContinueOnAddOnLoaded then
    EventUtil.ContinueOnAddOnLoaded("Blizzard_PlayerSpells", Create)
end
