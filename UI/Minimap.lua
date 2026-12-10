local ADDON_NAME, ns = ...
local L = ns.L

-- ==========================================
-- BOTON DEL MINIMAPA (LibDataBroker + LibDBIcon) y menu de addons del minimapa
-- ==========================================
-- Clic izquierdo: la guia. Clic derecho: las opciones. Se arrastra por el borde del minimapa.
-- Su sitio y si se ve, en la cuenta (RotationGuideAccountDB.minimap): el mismo boton en
-- todos los personajes. Sin las librerias no hay boton y el addon sigue con /rg.

local NAME = "RotationGuide"
local LOGO = "Interface\\AddOns\\RotationGuide\\img\\logo_rg"
local icon

local function OnClick(button)
    if button == "RightButton" then ns.OpenOptions() else ns.Guide.Open() end
end

local function Tooltip(tooltip)
    tooltip:AddLine("|cffd597ffRotation Guide|r")
    if ns.specName then tooltip:AddLine(ns.specName, 1, 1, 1) end
    tooltip:AddLine(" ")
    tooltip:AddLine(L.MM_LEFT, 0.8, 0.8, 0.8)
    tooltip:AddLine(L.MM_RIGHT, 0.8, 0.8, 0.8)
end

local function Settings()
    RotationGuideAccountDB.minimap = RotationGuideAccountDB.minimap or { hide = false }
    return RotationGuideAccountDB.minimap
end

-- Opciones > General
function ns.MinimapShown() return RotationGuideAccountDB and not Settings().hide end

function ns.SetMinimapShown(on)
    Settings().hide = not on
    if icon then
        if on then icon:Show(NAME) else icon:Hide(NAME) end
    end
end

local function Create()
    local LDB = LibStub and LibStub("LibDataBroker-1.1", true)
    icon = LibStub and LibStub("LibDBIcon-1.0", true)
    if not (LDB and icon and RotationGuideAccountDB) then return end
    local launcher = LDB:NewDataObject(NAME, {
        type = "launcher",
        icon = LOGO,
        OnClick = function(_, button) OnClick(button) end,
        OnTooltipShow = Tooltip,
    })
    if not icon:IsRegistered(NAME) then icon:Register(NAME, launcher, Settings()) end
end

-- Los ajustes guardados ya estan al entrar al juego (Core/Init.lua los lee en ADDON_LOADED)
local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:SetScript("OnEvent", Create)

-- Menu de addons del minimapa (## AddonCompartmentFunc del .toc): los mismos clics
function RotationGuide_OnAddonCompartmentClick(_, button)
    OnClick(button)
end
