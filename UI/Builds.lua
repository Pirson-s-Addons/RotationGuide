local ADDON_NAME, ns = ...
local L = ns.L
local Builds = ns.Builds

-- ==========================================
-- BUILDS PROPIAS EN LOS MENUS: "Propias", importar, compartir, copiar y borrar
-- ==========================================
-- El mismo menu en el desplegable de la ventana de talentos (UI/TalentPlanner.lua) y en el
-- de la guia (UI/Guide.lua). La logica, en Core/Builds.lua.

local function Print(text)
    print("|cffd597ffRotation Guide|r: " .. text)
end

local function EditBox(dialog)
    return dialog.GetEditBox and dialog:GetEditBox() or dialog.editBox
end

-- Elegir la build que se acaba de importar (si es de tu clase)
local function Use(build)
    if ns.TalentPlanner and ns.TalentPlanner.Choose then ns.TalentPlanner.Choose(build.spec, build) end
end

StaticPopupDialogs.ROTATIONGUIDE_BUILD_IMPORT = {
    text = L.BUILD_IMPORT_HELP,
    button1 = OKAY,
    button2 = CANCEL,
    hasEditBox = true,
    editBoxWidth = 350,
    maxLetters = 400,
    OnAccept = function(dialog, data)
        local info = Builds.Parse(EditBox(dialog):GetText())
        if not info then
            Print(L.BUILD_BAD)
            return true -- sigue abierta para corregirlo
        end
        -- Un enlace de Wowhead no trae rama ni nombre: la del submenu (si es de tu clase) y se pregunta
        local spec = info.spec or (info.class == ns.class and data.spec) or Builds.MainTree(info.order)
        info.spec = spec
        if info.name then
            local build = Builds.Import(info)
            if info.class == ns.class then Use(build) end
        else
            C_Timer.After(0, function() StaticPopup_Show("ROTATIONGUIDE_BUILD_NAME", nil, nil, info) end)
        end
    end,
    EditBoxOnEnterPressed = function(box, data)
        local dialog = box:GetParent()
        if StaticPopupDialogs.ROTATIONGUIDE_BUILD_IMPORT.OnAccept(dialog, data) ~= true then dialog:Hide() end
    end,
    EditBoxOnEscapePressed = function(box) box:GetParent():Hide() end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

StaticPopupDialogs.ROTATIONGUIDE_BUILD_NAME = {
    text = L.BUILD_NAME_ASK,
    button1 = SAVE,
    button2 = CANCEL,
    hasEditBox = true,
    maxLetters = Builds.MAX_NAME,
    OnShow = function(dialog) EditBox(dialog):SetText(L.BUILD_DEFAULT_NAME) EditBox(dialog):HighlightText() end,
    OnAccept = function(dialog, info)
        local build = Builds.Import(info, nil, EditBox(dialog):GetText())
        if info.class == ns.class then Use(build) end
    end,
    EditBoxOnEnterPressed = function(box, info)
        StaticPopupDialogs.ROTATIONGUIDE_BUILD_NAME.OnAccept(box:GetParent(), info)
        box:GetParent():Hide()
    end,
    EditBoxOnEscapePressed = function(box) box:GetParent():Hide() end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

-- Un addon no puede copiar al portapapeles: el enlace sale marcado para Ctrl+C
StaticPopupDialogs.ROTATIONGUIDE_BUILD_COPY = {
    text = L.BUILD_COPY_HELP,
    button1 = CLOSE,
    hasEditBox = true,
    editBoxWidth = 350,
    maxLetters = 400,
    OnShow = function(dialog, url)
        local box = EditBox(dialog)
        box:SetText(url)
        box:SetFocus()
        box:HighlightText()
    end,
    EditBoxOnEnterPressed = function(box) box:GetParent():Hide() end,
    EditBoxOnEscapePressed = function(box) box:GetParent():Hide() end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

StaticPopupDialogs.ROTATIONGUIDE_BUILD_DELETE = {
    text = L.BUILD_DELETE_ASK,
    button1 = DELETE,
    button2 = CANCEL,
    OnAccept = function(_, build)
        Builds.Delete(ns.class, build)
        if ns.TalentPlanner then ns.TalentPlanner.Refresh() end
        if ns.LoadRotation and ns.db then ns.LoadRotation() end
    end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

-- Abre el chat con el texto para enviarlo donde quiera el jugador
local function Share(build)
    local open = (ChatFrameUtil and ChatFrameUtil.OpenChat) or ChatFrame_OpenChat
    if open then open(Builds.ShareText(ns.class, build)) end
end

-- Builds de una rama en un menu (Menu de Blizzard): las del addon, "Propias" y que hacer con ellas.
-- isSelected(build) / select(build): los pone quien llama.
function ns.BuildMenu(menu, spec, isSelected, select)
    local official = ns.Talents[ns.class] and ns.Talents[ns.class][spec] or {}
    for _, build in ipairs(official) do
        menu:CreateRadio(Builds.Label(build), function() return isSelected(build) end, function() select(build) end)
    end
    menu:CreateDivider()
    menu:CreateTitle(L.BUILDS_OWN)
    local own = Builds.Own(ns.class, spec)
    for _, build in ipairs(own) do
        menu:CreateRadio(build.name, function() return isSelected(build) end, function() select(build) end)
    end
    if #own > 0 then
        local manage = menu:CreateButton(L.BUILD_MANAGE)
        for _, build in ipairs(own) do
            local item = manage:CreateButton(build.name)
            item:CreateButton(L.BUILD_SHARE, function() Share(build) end)
            item:CreateButton(L.BUILD_COPY, function()
                StaticPopup_Show("ROTATIONGUIDE_BUILD_COPY", nil, nil, Builds.WowheadURL(ns.class, build.order))
            end)
            item:CreateButton(L.BUILD_DELETE, function()
                StaticPopup_Show("ROTATIONGUIDE_BUILD_DELETE", build.name, nil, build)
            end)
        end
    end
    menu:CreateButton(L.BUILD_IMPORT, function()
        StaticPopup_Show("ROTATIONGUIDE_BUILD_IMPORT", nil, nil, { spec = spec })
    end)
end
