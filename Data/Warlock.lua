local ADDON_NAME, ns = ...
ns.Rotations = ns.Rotations or {}
ns.Heals = ns.Heals or {}
ns.Interrupts = ns.Interrupts or {}

-- En Forever Agonia y Fatalidad son Perdiciones (Banes): el brujo lleva una
-- perdicion y una maldicion suyas a la vez en cada objetivo.
local BANES  = { 980, 603, 1225228 }                     -- Agony, Doom, Havoc
local CURSES = { 440892, 702, 704, 1714, 18223 }         -- Elements, Weakness, Recklessness, Tongues, Exhaustion

-- Segun las guias de rotacion de Wowhead (WoW Forever, parche 1.60.1)
local TAP        = { spell = 1454, lowMana = true }                    -- Life Tap (en el hueco antes de renovar)
local CORRUPTION = { spell = 172, missing = true, dur = 18 }           -- Corruption
local IMMOLATE   = { spell = 348, missing = true, dur = 15 }           -- Immolate
-- Perdicion: Fatalidad en peleas de un minuto o mas (elites); si no, Amplificar + Agonia
local DOOM       = { spell = 603, missing = BANES, dur = 60, elite = true } -- Bane of Doom
local AMPLIFY    = { spell = 18288, missing = BANES, dur = 0 }               -- Amplify Curse (para la Agonia)
local AGONY      = { spell = 980, missing = BANES, dur = 24 }          -- Bane of Agony
local ELEMENTS   = { spell = 440892, missing = CURSES, dur = 300 }     -- Curse of the Elements (si no te asignan otra)
local SEARING    = { spell = 5676, aura = 1293695, missing = true, dur = 10 } -- Searing Pain (Demonic Brand)
local HELLFIRE   = { spell = 1949, aoe = 3, melee = true }             -- Hellfire
local RAIN       = { spell = 5740, aoe = 3 }                           -- Rain of Fire
local BOLT       = { spell = 686 }                                     -- Shadow Bolt
local RACIALS = {
    { spell = 20572, elite = true },                                   -- Blood Fury
    { spell = 20554, elite = true },                                   -- Berserking
}

-- Fuera de combate: armadura y el demonio de cada rama (si no lo conoce, el siguiente)
local ARMORS = { 687, 706 }  -- Demon Skin, Demon Armor
local PREP = {
    { spell = 706, ooc = true, on = "player", missing = ARMORS },              -- Demon Armor
    { spell = 687, ooc = true, on = "player", missing = ARMORS, ifUnknown = 706 }, -- Demon Skin
}
local function Pets(...)
    local list = {}
    for i = 1, select("#", ...) do
        table.insert(list, { spell = (select(i, ...)), ooc = true, noPet = true })
    end
    return list
end
local VOIDWALKER, IMP, SUCCUBUS, INCUBUS = 697, 688, 712, 713
local WRACK = 1316697

ns.Rotations.WARLOCK = {
    -- Build de Wrack: Agonia siempre (Wrack no acelera Fatalidad) y Wrack de relleno.
    -- Sin Wrack (build SM Ruin): Fatalidad en elites, Inmolar y Descarga de relleno.
    [1] = { name = "Affliction", rules = ns.Engine.Join(PREP, Pets(SUCCUBUS, INCUBUS, VOIDWALKER, IMP),
        RACIALS, {
        { spell = 603, missing = BANES, dur = 60, elite = true, ifUnknown = WRACK }, -- Bane of Doom (SM Ruin)
        AMPLIFY, AGONY,
        ELEMENTS,
        CORRUPTION,
        { spell = 18265, missing = true, dur = 30 },            -- Siphon Life
        { spell = 348, missing = true, dur = 15, ifUnknown = WRACK }, -- Immolate (SM Ruin)
        { spell = 686, has = 17941 },                           -- Shadow Bolt (Shadow Trance: instantanea)
        HELLFIRE, RAIN,
        TAP,
        { spell = WRACK },                                      -- Wrack (acelera los DoTs)
        BOLT,
    }) },
    -- Marca demoniaca siempre puesta; Fuego de alma solo con Decimacion
    [2] = { name = "Demonology", rules = ns.Engine.Join(PREP, Pets(SUCCUBUS, INCUBUS, VOIDWALKER, IMP), {
        { spell = 19028, ooc = true, on = "player", missing = true }, -- Soul Link
    }, RACIALS, {
        SEARING,
        DOOM, AMPLIFY, AGONY,
        ELEMENTS,
        IMMOLATE,
        { spell = 6353, has = 440873 },                         -- Soul Fire (Decimation)
        CORRUPTION,
        HELLFIRE, RAIN,
        TAP,
        BOLT,
    }) },
    -- Diablillo en grupo (Pacto de sangre); en solitario, Sayaad.
    -- Conflagrar y Quemadura de las Sombras en cuanto esten listas (con Sombra y llama
    -- Conflagrar deja el Inmolar y Quemadura devuelve el fragmento)
    [3] = { name = "Destruction", rules = ns.Engine.Join(PREP,
        { { spell = IMP, ooc = true, noPet = true, group = true } },
        Pets(SUCCUBUS, INCUBUS, VOIDWALKER, IMP),
        RACIALS, {
        DOOM, AMPLIFY, AGONY,
        ELEMENTS,
        IMMOLATE,
        CORRUPTION,
        { spell = 18932 },                                      -- Conflagrate
        { spell = 17877 },                                      -- Shadowburn
        HELLFIRE, RAIN,
        TAP,
        { spell = 1293813 },                                    -- Incinerate
        BOLT,
    }) },
}

ns.Heals.WARLOCK = {
    { spell = 6789 },                                           -- Death Coil
    { spell = 689 },                                            -- Drain Life
}
