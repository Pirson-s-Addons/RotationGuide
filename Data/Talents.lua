local ADDON_NAME, ns = ...

-- ==========================================
-- TALENTOS RECOMENDADOS (seccion Talentos de /rg guide)
-- ==========================================
-- GENERADO con _project/talents/gen_talents.py desde el calculador de Wowhead de WoW Forever:
-- no editar a mano, cambiar la URL y volver a generar.
-- Por clase y rama, varias builds; la primera es la que se ve por defecto.
-- order: un punto por nivel desde el 10, en orden; cada entrada junta los
-- puntos seguidos en un talento: { rama (1-3), id del hechizo, rango al acabar }.
-- Las que no traian orden en Wowhead (brujo, druida restauracion, picaro) lo llevan
-- inventado: la rama con mas puntos primero, fila a fila.

ns.Talents = {}

ns.Talents.DRUID = {
    [1] = {
        { name = "RAID", -- 31/0/13
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd5532220115001301--5053_t0/0ACDEhFjKQpBs2ADC
            order = {
                { 1, 16814, 5 }, -- 10-14 starlight-wrath
                { 1, 16845, 3 }, -- 15-17 moonglow
                { 1, 16821, 2 }, -- 18-19 moon-and-stars
                { 1, 1223082, 2 }, -- 20-21 natures-majesty
                { 1, 1223083, 1 }, -- 22 natures-splendor
                { 1, 16819, 2 }, -- 23-24 natures-reach
                { 1, 5570, 1 }, -- 25 insect-swarm
                { 1, 16909, 5 }, -- 26-30 vengeance
                { 1, 408248, 3 }, -- 31-33 eclipse
                { 1, 16880, 1 }, -- 34 natures-grace
                { 1, 1223081, 5 }, -- 35-39 genesis
                { 1, 24858, 1 }, -- 40 moonkin-form
                { 3, 17063, 5 }, -- 41-45 natures-focus
                { 3, 17106, 3 }, -- 46-48 reflection
                { 3, 17069, 5 }, -- 49-53 naturalist
            },
        },
        { name = "PVP", -- 33/0/18
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd5532220115021301--50533001001_t0/2ACDEhm0AFCDEhjKQpNbbbsbb
            order = {
                { 3, 17063, 5 }, -- 10-14 natures-focus
                { 3, 17069, 5 }, -- 15-19 naturalist
                { 3, 17106, 3 }, -- 20-22 reflection
                { 3, 16833, 3 }, -- 23-25 natural-shapeshifter
                { 3, 1328621, 1 }, -- 26 bloom
                { 3, 18562, 1 }, -- 27 swiftmend
                { 1, 16814, 5 }, -- 28-32 starlight-wrath
                { 1, 16819, 2 }, -- 33-34 natures-reach
                { 1, 16845, 3 }, -- 35-37 moonglow
                { 1, 16821, 2 }, -- 38-39 moon-and-stars
                { 1, 1223082, 2 }, -- 40-41 natures-majesty
                { 1, 1223083, 1 }, -- 42 natures-splendor
                { 1, 5570, 1 }, -- 43 insect-swarm
                { 1, 16909, 5 }, -- 44-48 vengeance
                { 1, 408248, 3 }, -- 49-51 eclipse
                { 1, 16880, 1 }, -- 52 natures-grace
                { 1, 17245, 2 }, -- 53-54 overgrowth
                { 1, 1223081, 3 }, -- 55-57 genesis
                { 1, 24858, 1 }, -- 58 moonkin-form
                { 1, 1223081, 5 }, -- 59-60 genesis
            },
        },
    },
    [2] = {
        { name = "CAT", -- 9/32/10
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd050022-53200032123012124001-055_t0/0BEF2BC1ACbbbGHjKMpQrStttzt
            order = {
                { 1, 1223081, 5 }, -- 10-14 genesis
                { 1, 1223082, 2 }, -- 15-16 natures-majesty
                { 1, 16819, 2 }, -- 17-18 natures-reach
                { 3, 17003, 5 }, -- 19-23 heart-of-the-wild
                { 3, 17069, 5 }, -- 24-28 naturalist
                { 2, 16934, 5 }, -- 29-33 ferocity
                { 2, 17002, 2 }, -- 34-35 feral-swiftness
                { 2, 17056, 3 }, -- 36-38 furor
                { 2, 16966, 3 }, -- 39-41 shredding-attacks
                { 2, 16998, 2 }, -- 42-43 savage-fury
                { 2, 1238122, 1 }, -- 44 feral-charge
                { 2, 16942, 2 }, -- 45-46 sharpened-claws
                { 2, 16972, 3 }, -- 47-49 predatory-strikes
                { 2, 1328613, 1 }, -- 50 predatory-discipline
                { 2, 16958, 2 }, -- 51-52 blood-frenzy
                { 2, 17007, 1 }, -- 53 leader-of-the-pack
                { 2, 1223242, 2 }, -- 54-55 natural-instinct
                { 2, 1223246, 3 }, -- 56-58 rend-and-tear
                { 2, 1322605, 1 }, -- 59 shifting-power
                { 2, 1223246, 4 }, -- 60 rend-and-tear
            },
        },
        { name = "CAT_PVP", -- 0/35/16
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd-55202002123112124011-05433000001_t0/1ABCHjKQnMrSttttwpz2BccccDEm1E
            order = {
                { 2, 16934, 5 }, -- 10-14 ferocity
                { 2, 17056, 5 }, -- 15-19 furor
                { 2, 17002, 2 }, -- 20-21 feral-swiftness
                { 2, 16998, 2 }, -- 22-23 savage-fury
                { 2, 1238122, 1 }, -- 24 feral-charge
                { 2, 16942, 2 }, -- 25-26 sharpened-claws
                { 2, 16958, 2 }, -- 27-28 blood-frenzy
                { 2, 1328617, 1 }, -- 29 lacerate
                { 2, 16972, 3 }, -- 30-32 predatory-strikes
                { 2, 17007, 1 }, -- 33 leader-of-the-pack
                { 2, 1223242, 2 }, -- 34-35 natural-instinct
                { 2, 1223246, 4 }, -- 36-39 rend-and-tear
                { 2, 407995, 1 }, -- 40 primal-bite
                { 2, 1328613, 1 }, -- 41 predatory-discipline
                { 2, 1322605, 1 }, -- 42 shifting-power
                { 3, 17003, 5 }, -- 43-47 heart-of-the-wild
                { 3, 17069, 4 }, -- 48-51 naturalist
                { 3, 17106, 3 }, -- 52-54 reflection
                { 3, 16833, 3 }, -- 55-57 natural-shapeshifter
                { 3, 18562, 1 }, -- 58 swiftmend
                { 2, 16940, 2 }, -- 59-60 brutal-impact
            },
        },
        { name = "TANK_HYBRID", -- 9/32/10
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd050022-50230302123110124011-055_t0/0BEF1AC2BC1DFHjKnprSMttttwz
            order = {
                { 1, 1223081, 5 }, -- 10-14 genesis
                { 1, 1223082, 2 }, -- 15-16 natures-majesty
                { 1, 16819, 2 }, -- 17-18 natures-reach
                { 2, 16934, 5 }, -- 19-23 ferocity
                { 2, 17002, 2 }, -- 24-25 feral-swiftness
                { 3, 17003, 5 }, -- 26-30 heart-of-the-wild
                { 3, 17069, 5 }, -- 31-35 naturalist
                { 2, 16947, 3 }, -- 36-38 feral-instinct
                { 2, 16929, 3 }, -- 39-41 thick-hide
                { 2, 16998, 2 }, -- 42-43 savage-fury
                { 2, 1238122, 1 }, -- 44 feral-charge
                { 2, 16942, 2 }, -- 45-46 sharpened-claws
                { 2, 1328617, 1 }, -- 47 lacerate
                { 2, 1328613, 1 }, -- 48 predatory-discipline
                { 2, 17007, 1 }, -- 49 leader-of-the-pack
                { 2, 1223242, 2 }, -- 50-51 natural-instinct
                { 2, 16972, 3 }, -- 52-54 predatory-strikes
                { 2, 1223246, 4 }, -- 55-58 rend-and-tear
                { 2, 407995, 1 }, -- 59 primal-bite
                { 2, 1322605, 1 }, -- 60 shifting-power
            },
        },
        { name = "TANK_BEAR", -- 9/32/10
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd050022-5023030212310112501-055_t0/0BEF1AC2BC1DFHjKnmrSmmTwq
            order = {
                { 1, 1223081, 5 }, -- 10-14 genesis
                { 1, 1223082, 2 }, -- 15-16 natures-majesty
                { 1, 16819, 2 }, -- 17-18 natures-reach
                { 2, 16934, 5 }, -- 19-23 ferocity
                { 2, 17002, 2 }, -- 24-25 feral-swiftness
                { 3, 17003, 5 }, -- 26-30 heart-of-the-wild
                { 3, 17069, 5 }, -- 31-35 naturalist
                { 2, 16947, 3 }, -- 36-38 feral-instinct
                { 2, 16929, 3 }, -- 39-41 thick-hide
                { 2, 16998, 2 }, -- 42-43 savage-fury
                { 2, 1238122, 1 }, -- 44 feral-charge
                { 2, 16942, 2 }, -- 45-46 sharpened-claws
                { 2, 1328617, 1 }, -- 47 lacerate
                { 2, 16972, 1 }, -- 48 predatory-strikes
                { 2, 17007, 1 }, -- 49 leader-of-the-pack
                { 2, 1223242, 2 }, -- 50-51 natural-instinct
                { 2, 16972, 3 }, -- 52-53 predatory-strikes
                { 2, 1223246, 5 }, -- 54-58 rend-and-tear
                { 2, 407995, 1 }, -- 59 primal-bite
                { 2, 16958, 1 }, -- 60 blood-frenzy
            },
        },
        { name = "TANK_PVP", -- 16/11/24
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd053222011-052120001-555330010011_t5/0BFEDChj1BECdj2BACDEhmn
            order = {
                { 1, 1223081, 5 }, -- 10-14 genesis
                { 1, 16819, 2 }, -- 15-16 natures-reach
                { 1, 1223082, 2 }, -- 17-18 natures-majesty
                { 1, 16821, 2 }, -- 19-20 moon-and-stars
                { 1, 16845, 3 }, -- 21-23 moonglow
                { 1, 1223083, 1 }, -- 24 natures-splendor
                { 1, 5570, 1 }, -- 25 insect-swarm
                { 2, 17056, 5 }, -- 26-30 furor
                { 2, 16940, 2 }, -- 31-32 brutal-impact
                { 2, 17002, 2 }, -- 33-34 feral-swiftness
                { 2, 16947, 1 }, -- 35 feral-instinct
                { 2, 1238122, 1 }, -- 36 feral-charge
                { 3, 17003, 5 }, -- 37-41 heart-of-the-wild
                { 3, 17063, 5 }, -- 42-46 natures-focus
                { 3, 17069, 5 }, -- 47-51 naturalist
                { 3, 17106, 3 }, -- 52-54 reflection
                { 3, 16833, 3 }, -- 55-57 natural-shapeshifter
                { 3, 1328621, 1 }, -- 58 bloom
                { 3, 18562, 1 }, -- 59 swiftmend
                { 3, 17116, 1 }, -- 60 natures-swiftness
            },
        },
    },
    [3] = {
        { name = "RESTOKIN", -- 30/0/21, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd55322201150013--055300510011_t0
            order = {
                { 1, 16814, 5 }, -- 10-14 starlight-wrath
                { 1, 1223081, 5 }, -- 15-19 genesis
                { 1, 16845, 3 }, -- 20-22 moonglow
                { 1, 16821, 2 }, -- 23-24 moon-and-stars
                { 1, 1223082, 2 }, -- 25-26 natures-majesty
                { 1, 16819, 2 }, -- 27-28 natures-reach
                { 1, 1223083, 1 }, -- 29 natures-splendor
                { 1, 5570, 1 }, -- 30 insect-swarm
                { 1, 16909, 5 }, -- 31-35 vengeance
                { 1, 16880, 1 }, -- 36 natures-grace
                { 1, 408248, 3 }, -- 37-39 eclipse
                { 3, 17003, 5 }, -- 40-44 heart-of-the-wild
                { 3, 17069, 5 }, -- 45-49 naturalist
                { 3, 17106, 3 }, -- 50-52 reflection
                { 3, 17104, 5 }, -- 53-57 gift-of-nature
                { 3, 1328621, 1 }, -- 58 bloom
                { 3, 18562, 1 }, -- 59 swiftmend
                { 3, 17116, 1 }, -- 60 natures-swiftness
            },
        },
        { name = "RESTOCAT", -- 0/32/19, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd-55000032023012125001-05530011031_t0
            order = {
                { 2, 17056, 5 }, -- 10-14 furor
                { 2, 16934, 5 }, -- 15-19 ferocity
                { 2, 16942, 2 }, -- 20-21 sharpened-claws
                { 2, 16966, 3 }, -- 22-24 shredding-attacks
                { 2, 16998, 2 }, -- 25-26 savage-fury
                { 2, 16972, 3 }, -- 27-29 predatory-strikes
                { 2, 1328613, 1 }, -- 30 predatory-discipline
                { 2, 16958, 2 }, -- 31-32 blood-frenzy
                { 2, 17007, 1 }, -- 33 leader-of-the-pack
                { 2, 1223242, 2 }, -- 34-35 natural-instinct
                { 2, 1223246, 5 }, -- 36-40 rend-and-tear
                { 2, 1322605, 1 }, -- 41 shifting-power
                { 3, 17003, 5 }, -- 42-46 heart-of-the-wild
                { 3, 17069, 5 }, -- 47-51 naturalist
                { 3, 17106, 3 }, -- 52-54 reflection
                { 3, 17104, 1 }, -- 55 gift-of-nature
                { 3, 1328621, 1 }, -- 56 bloom
                { 3, 17111, 3 }, -- 57-59 improved-rejuvenation
                { 3, 18562, 1 }, -- 60 swiftmend
            },
        },
        { name = "RAID", -- 18/0/33, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd552022011--0553005103113051_t0
            order = {
                { 3, 17003, 5 }, -- 10-14 heart-of-the-wild
                { 3, 17069, 5 }, -- 15-19 naturalist
                { 3, 17106, 3 }, -- 20-22 reflection
                { 3, 17104, 5 }, -- 23-27 gift-of-nature
                { 3, 1328621, 1 }, -- 28 bloom
                { 3, 17111, 3 }, -- 29-31 improved-rejuvenation
                { 3, 18562, 1 }, -- 32 swiftmend
                { 3, 17116, 1 }, -- 33 natures-swiftness
                { 3, 1309631, 3 }, -- 34-36 living-spirit
                { 3, 17074, 5 }, -- 37-41 improved-regrowth
                { 3, 408120, 1 }, -- 42 wild-growth
                { 1, 16814, 5 }, -- 43-47 starlight-wrath
                { 1, 1223081, 5 }, -- 48-52 genesis
                { 1, 16845, 2 }, -- 53-54 moonglow
                { 1, 1223082, 2 }, -- 55-56 natures-majesty
                { 1, 16819, 2 }, -- 57-58 natures-reach
                { 1, 1223083, 1 }, -- 59 natures-splendor
                { 1, 5570, 1 }, -- 60 insect-swarm
            },
        },
        { name = "PVP", -- 16/11/24, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/druid/vgakgd500222311-052021001-555330010011_t0
            order = {
                { 3, 17003, 5 }, -- 10-14 heart-of-the-wild
                { 3, 17063, 5 }, -- 15-19 natures-focus
                { 3, 17069, 5 }, -- 20-24 naturalist
                { 3, 17106, 3 }, -- 25-27 reflection
                { 3, 16833, 3 }, -- 28-30 natural-shapeshifter
                { 3, 1328621, 1 }, -- 31 bloom
                { 3, 18562, 1 }, -- 32 swiftmend
                { 3, 17116, 1 }, -- 33 natures-swiftness
                { 1, 16814, 5 }, -- 34-38 starlight-wrath
                { 1, 16821, 2 }, -- 39-40 moon-and-stars
                { 1, 1223082, 2 }, -- 41-42 natures-majesty
                { 1, 16819, 2 }, -- 43-44 natures-reach
                { 1, 16918, 3 }, -- 45-47 improved-entangling-roots
                { 1, 1223083, 1 }, -- 48 natures-splendor
                { 1, 5570, 1 }, -- 49 insect-swarm
                { 2, 17056, 5 }, -- 50-54 furor
                { 2, 17002, 2 }, -- 55-56 feral-swiftness
                { 2, 16940, 2 }, -- 57-58 brutal-impact
                { 2, 16929, 1 }, -- 59 thick-hide
                { 2, 1238122, 1 }, -- 60 feral-charge
            },
        },
    },
}

ns.Talents.HUNTER = {
    [1] = {
        { name = "RAID", -- 31/20/0
            -- https://www.wowhead.com/forever/talent-calc/hunter/vgakgd5320001505101251-00530520014_t0/0ACbbbghhhhmhkkkQkkpRs1CFDGkmmmm
            order = {
                { 1, 19552, 5 }, -- 10-14 deadly-aspects
                { 1, 1223755, 2 }, -- 15-16 focused-fire
                { 1, 19583, 3 }, -- 17-19 endurance-training
                { 1, 19596, 1 }, -- 20 bestial-swiftness
                { 1, 19616, 4 }, -- 21-24 unleashed-fury
                { 1, 1293241, 1 }, -- 25 summon-hawk
                { 1, 19616, 5 }, -- 26 unleashed-fury
                { 1, 19598, 3 }, -- 27-29 ferocity
                { 1, 19590, 2 }, -- 30-31 bestial-discipline
                { 1, 19598, 5 }, -- 32-33 ferocity
                { 1, 19577, 1 }, -- 34 intimidation
                { 1, 19621, 5 }, -- 35-39 frenzy
                { 1, 19574, 1 }, -- 40 bestial-wrath
                { 2, 19426, 5 }, -- 41-45 lethal-attacks
                { 2, 1223984, 5 }, -- 46-50 careful-aim
                { 2, 1310661, 3 }, -- 51-53 improved-stings
                { 2, 415405, 2 }, -- 54-55 rapid-killing
                { 2, 1299346, 1 }, -- 56 trueshot-aura
                { 2, 19485, 4 }, -- 57-60 mortal-shots
            },
        },
        { name = "PVP", -- 31/16/4
            -- https://www.wowhead.com/forever/talent-calc/hunter/vgakgd5023001505121231-0550050001-4_t0/0ACDghhhhmhkkkQkkprrr1Cffff2aaaa1fBk0Ns
            order = {
                { 1, 19552, 5 }, -- 10-14 deadly-aspects
                { 1, 1223755, 2 }, -- 15-16 focused-fire
                { 1, 19549, 3 }, -- 17-19 improved-aspect-of-the-monkey
                { 1, 19596, 1 }, -- 20 bestial-swiftness
                { 1, 19616, 4 }, -- 21-24 unleashed-fury
                { 1, 1293241, 1 }, -- 25 summon-hawk
                { 1, 19616, 5 }, -- 26 unleashed-fury
                { 1, 19598, 3 }, -- 27-29 ferocity
                { 1, 19590, 2 }, -- 30-31 bestial-discipline
                { 1, 19598, 5 }, -- 32-33 ferocity
                { 1, 19577, 1 }, -- 34 intimidation
                { 1, 19621, 3 }, -- 35-37 frenzy
                { 2, 19426, 5 }, -- 38-42 lethal-attacks
                { 2, 1223984, 4 }, -- 43-46 careful-aim
                { 3, 24293, 4 }, -- 47-50 improved-tracking
                { 2, 1223984, 5 }, -- 51 careful-aim
                { 2, 19407, 5 }, -- 52-56 improved-concussive-shot
                { 2, 1299346, 1 }, -- 57 trueshot-aura
                { 1, 19578, 2 }, -- 58-59 spirit-bond
                { 1, 19574, 1 }, -- 60 bestial-wrath
            },
        },
    },
    [2] = {
        { name = "RAID", -- 7/39/5
            -- https://www.wowhead.com/forever/talent-calc/hunter/vgakgd502-0053552501520051-5_t0/1CFGhhhkMNhhRs0A1E2A1D0C
            order = {
                { 2, 19426, 5 }, -- 10-14 lethal-attacks
                { 2, 1223984, 5 }, -- 15-19 careful-aim
                { 2, 415405, 2 }, -- 20-21 rapid-killing
                { 2, 19454, 3 }, -- 22-24 improved-arcane-shot
                { 2, 1299346, 1 }, -- 25 trueshot-aura
                { 2, 19485, 5 }, -- 26-30 mortal-shots
                { 2, 1223987, 2 }, -- 31-32 rapid-recuperation
                { 2, 19454, 5 }, -- 33-34 improved-arcane-shot
                { 2, 19507, 5 }, -- 35-39 ranged-weapon-specialization
                { 2, 1310687, 1 }, -- 40 sniper-shot
                { 1, 19552, 5 }, -- 41-45 deadly-aspects
                { 2, 19416, 5 }, -- 46-50 efficiency
                { 3, 24293, 5 }, -- 51-55 improved-tracking
                { 2, 1310661, 3 }, -- 56-58 improved-stings
                { 1, 1223755, 2 }, -- 59-60 focused-fire
            },
        },
        { name = "PVP", -- 0/40/11
            -- https://www.wowhead.com/forever/talent-calc/hunter/vgakgd-0553050511503151-500050001_t0/1CFjD2A1hMkPhRshhhqB2Ej
            order = {
                { 2, 19426, 5 }, -- 10-14 lethal-attacks
                { 2, 1223984, 5 }, -- 15-19 careful-aim
                { 2, 415370, 1 }, -- 20 lone-wolf
                { 2, 1310661, 3 }, -- 21-23 improved-stings
                { 3, 24293, 5 }, -- 24-28 improved-tracking
                { 2, 19454, 1 }, -- 29 improved-arcane-shot
                { 2, 19485, 5 }, -- 30-34 mortal-shots
                { 2, 1299346, 1 }, -- 35 trueshot-aura
                { 2, 19461, 3 }, -- 36-38 barrage
                { 2, 19454, 2 }, -- 39 improved-arcane-shot
                { 2, 19507, 5 }, -- 40-44 ranged-weapon-specialization
                { 2, 1310687, 1 }, -- 45 sniper-shot
                { 2, 19454, 5 }, -- 46-48 improved-arcane-shot
                { 2, 19503, 1 }, -- 49 scatter-shot
                { 2, 19407, 5 }, -- 50-54 improved-concussive-shot
                { 3, 19255, 5 }, -- 55-59 survivalist
                { 3, 19263, 1 }, -- 60 deterrence
            },
        },
    },
    [3] = {
        { name = "RAID_MELEE", -- 16/10/25
            -- https://www.wowhead.com/forever/talent-calc/hunter/vgakgd51202005001-005005-5002302300502201_t0/2ADeeeHGMsQ0ACEbHm1cccc2P1cF
            order = {
                { 3, 24293, 5 }, -- 10-14 improved-tracking
                { 3, 19159, 2 }, -- 15-16 savage-strikes
                { 3, 19255, 3 }, -- 17-19 survivalist
                { 3, 19290, 3 }, -- 20-22 surefooted
                { 3, 19239, 2 }, -- 23-24 clever-traps
                { 3, 1310627, 5 }, -- 25-29 predators-edge
                { 3, 1317257, 1 }, -- 30 strider-kick
                { 3, 1310532, 2 }, -- 31-32 expose-prey
                { 1, 19552, 5 }, -- 33-37 deadly-aspects
                { 1, 1223755, 2 }, -- 38-39 focused-fire
                { 1, 24443, 2 }, -- 40-41 improved-revive-pet
                { 1, 19583, 1 }, -- 42 endurance-training
                { 1, 19616, 5 }, -- 43-47 unleashed-fury
                { 1, 1293241, 1 }, -- 48 summon-hawk
                { 2, 19426, 4 }, -- 49-52 lethal-attacks
                { 3, 440529, 2 }, -- 53-54 resourcefulness
                { 2, 19426, 5 }, -- 55 lethal-attacks
                { 2, 1223984, 5 }, -- 56-60 careful-aim
            },
        },
        { name = "RAID_WEAVING", -- 0/20/31
            -- https://www.wowhead.com/forever/talent-calc/hunter/vgakgd-00530502014-500230230050221051_t0/2ADeeeHGMQ1Cfff2P1ffDhhkmmmm2rTv
            order = {
                { 3, 24293, 5 }, -- 10-14 improved-tracking
                { 3, 19159, 2 }, -- 15-16 savage-strikes
                { 3, 19255, 3 }, -- 17-19 survivalist
                { 3, 19290, 3 }, -- 20-22 surefooted
                { 3, 19239, 2 }, -- 23-24 clever-traps
                { 3, 1310627, 5 }, -- 25-29 predators-edge
                { 3, 1310532, 2 }, -- 30-31 expose-prey
                { 2, 19426, 5 }, -- 32-36 lethal-attacks
                { 2, 1223984, 3 }, -- 37-39 careful-aim
                { 3, 440529, 2 }, -- 40-41 resourcefulness
                { 2, 1223984, 5 }, -- 42-43 careful-aim
                { 2, 1310661, 3 }, -- 44-46 improved-stings
                { 2, 19454, 2 }, -- 47-48 improved-arcane-shot
                { 2, 1299346, 1 }, -- 49 trueshot-aura
                { 2, 19485, 4 }, -- 50-53 mortal-shots
                { 3, 1310496, 1 }, -- 54 survivalists-discipline
                { 3, 19168, 5 }, -- 55-59 lightning-reflexes
                { 3, 1310533, 1 }, -- 60 lacerating-strikes
            },
        },
        { name = "PVP", -- 22/0/29
            -- https://www.wowhead.com/forever/talent-calc/hunter/vgakgd5023001504101--5022030310512221_t0/2ADFjHcnmmmmsQR0ACDghhhhm2c0hkkkp2m0k2P
            order = {
                { 3, 24293, 5 }, -- 10-14 improved-tracking
                { 3, 19159, 2 }, -- 15-16 savage-strikes
                { 3, 19228, 3 }, -- 17-19 improved-wing-clip
                { 3, 19263, 1 }, -- 20 deterrence
                { 3, 19290, 3 }, -- 21-23 surefooted
                { 3, 19184, 1 }, -- 24 entrapment
                { 3, 19306, 1 }, -- 25 counterattack
                { 3, 1310627, 4 }, -- 26-29 predators-edge
                { 3, 1317257, 1 }, -- 30 strider-kick
                { 3, 1310532, 2 }, -- 31-32 expose-prey
                { 3, 1310496, 2 }, -- 33-34 survivalists-discipline
                { 1, 19552, 5 }, -- 35-39 deadly-aspects
                { 1, 1223755, 2 }, -- 40-41 focused-fire
                { 1, 19549, 3 }, -- 42-44 improved-aspect-of-the-monkey
                { 1, 19596, 1 }, -- 45 bestial-swiftness
                { 1, 19616, 4 }, -- 46-49 unleashed-fury
                { 1, 1293241, 1 }, -- 50 summon-hawk
                { 3, 19184, 2 }, -- 51 entrapment
                { 1, 19616, 5 }, -- 52 unleashed-fury
                { 1, 19598, 3 }, -- 53-55 ferocity
                { 1, 19577, 1 }, -- 56 intimidation
                { 3, 1310627, 5 }, -- 57 predators-edge
                { 1, 19598, 4 }, -- 58 ferocity
                { 3, 440529, 2 }, -- 59-60 resourcefulness
            },
        },
    },
}

ns.Talents.MAGE = {
    [1] = {
        { name = "RAID_ARCANE_FIRE", -- 32/16/3
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd050205203100311531-525000012001-003_t0/2C1bbAChJn0BDFGJkqPrSTv
            order = {
                { 3, 29438, 3 }, -- 10-12 precision
                { 2, 11069, 2 }, -- 13-14 accelerant
                { 2, 18459, 5 }, -- 15-19 incineration
                { 2, 11119, 5 }, -- 20-24 ignite
                { 2, 11366, 1 }, -- 25 pyroblast
                { 2, 11078, 2 }, -- 26-27 improved-fire-blast
                { 2, 400624, 1 }, -- 28 heating-up
                { 1, 11237, 5 }, -- 29-33 improved-channeling
                { 1, 11210, 2 }, -- 34-35 arcane-subtlety
                { 1, 11213, 5 }, -- 36-40 arcane-concentration
                { 1, 400588, 2 }, -- 41-42 missile-barrage
                { 1, 11242, 3 }, -- 43-45 arcane-impact
                { 1, 400574, 1 }, -- 46 arcane-blast
                { 1, 1326079, 1 }, -- 47 arcane-wrath
                { 1, 18462, 3 }, -- 48-50 arcane-meditation
                { 1, 12043, 1 }, -- 51 presence-of-mind
                { 1, 11232, 5 }, -- 52-56 arcane-mind
                { 1, 15058, 3 }, -- 57-59 arcane-instability
                { 1, 12042, 1 }, -- 60 arcane-power
            },
        },
        { name = "RAID_PURE_ARCANE", -- 35/13/3
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd050205223101311531-5500003-003_t0/0BDFGHJkqPnrSTv1AB2C1G
            order = {
                { 1, 11237, 5 }, -- 10-14 improved-channeling
                { 1, 11210, 2 }, -- 15-16 arcane-subtlety
                { 1, 11213, 5 }, -- 17-21 arcane-concentration
                { 1, 400588, 2 }, -- 22-23 missile-barrage
                { 1, 11247, 2 }, -- 24-25 arcane-geometry
                { 1, 11242, 3 }, -- 26-28 arcane-impact
                { 1, 400574, 1 }, -- 29 arcane-blast
                { 1, 1326079, 1 }, -- 30 arcane-wrath
                { 1, 18462, 3 }, -- 31-33 arcane-meditation
                { 1, 11255, 1 }, -- 34 improved-counterspell
                { 1, 12043, 1 }, -- 35 presence-of-mind
                { 1, 11232, 5 }, -- 36-40 arcane-mind
                { 1, 15058, 3 }, -- 41-43 arcane-instability
                { 1, 12042, 1 }, -- 44 arcane-power
                { 2, 18459, 5 }, -- 45-49 incineration
                { 2, 11069, 5 }, -- 50-54 accelerant
                { 3, 29438, 3 }, -- 55-57 precision
                { 2, 11108, 3 }, -- 58-60 improved-flamestrike
            },
        },
        { name = "RAID_HYBRID", -- 29/19/3
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd05020520310020153-505002012301-003_t0/2C0BDFGkppJSrT1AChJffKn
            order = {
                { 3, 29438, 3 }, -- 10-12 precision
                { 1, 11237, 5 }, -- 13-17 improved-channeling
                { 1, 11210, 2 }, -- 18-19 arcane-subtlety
                { 1, 11213, 5 }, -- 20-24 arcane-concentration
                { 1, 400588, 2 }, -- 25-26 missile-barrage
                { 1, 400574, 1 }, -- 27 arcane-blast
                { 1, 18462, 2 }, -- 28-29 arcane-meditation
                { 1, 11242, 3 }, -- 30-32 arcane-impact
                { 1, 11232, 5 }, -- 33-37 arcane-mind
                { 1, 12043, 1 }, -- 38 presence-of-mind
                { 1, 15058, 3 }, -- 39-41 arcane-instability
                { 2, 18459, 5 }, -- 42-46 incineration
                { 2, 11119, 5 }, -- 47-51 ignite
                { 2, 11366, 1 }, -- 52 pyroblast
                { 2, 11078, 2 }, -- 53-54 improved-fire-blast
                { 2, 11083, 2 }, -- 55-56 burning-soul
                { 2, 11095, 3 }, -- 57-59 improved-scorch
                { 2, 400624, 1 }, -- 60 heating-up
            },
        },
        { name = "PVP", -- 32/19/0
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd050205220102211531-505230012001_t0/0BffffgfgkDNHprpsssTsq1ADcccchJcnE0vs
            order = {
                { 1, 11237, 5 }, -- 10-14 improved-channeling
                { 1, 11213, 4 }, -- 15-18 arcane-concentration
                { 1, 400588, 1 }, -- 19 missile-barrage
                { 1, 11213, 5 }, -- 20 arcane-concentration
                { 1, 400588, 2 }, -- 21 missile-barrage
                { 1, 400574, 1 }, -- 22 arcane-blast
                { 1, 11210, 2 }, -- 23-24 arcane-subtlety
                { 1, 11255, 2 }, -- 25-26 improved-counterspell
                { 1, 11247, 2 }, -- 27-28 arcane-geometry
                { 1, 18462, 1 }, -- 29 arcane-meditation
                { 1, 12043, 1 }, -- 30 presence-of-mind
                { 1, 18462, 2 }, -- 31 arcane-meditation
                { 1, 11232, 3 }, -- 32-34 arcane-mind
                { 1, 15058, 3 }, -- 35-37 arcane-instability
                { 1, 11232, 4 }, -- 38 arcane-mind
                { 1, 1326079, 1 }, -- 39 arcane-wrath
                { 2, 18459, 5 }, -- 40-44 incineration
                { 2, 11100, 2 }, -- 45-46 flame-throwing
                { 2, 11119, 4 }, -- 47-50 ignite
                { 2, 11366, 1 }, -- 51 pyroblast
                { 2, 11078, 2 }, -- 52-53 improved-fire-blast
                { 2, 11119, 5 }, -- 54 ignite
                { 2, 400624, 1 }, -- 55 heating-up
                { 2, 11103, 3 }, -- 56-58 impact
                { 1, 12042, 1 }, -- 59 arcane-power
                { 1, 11232, 5 }, -- 60 arcane-mind
            },
        },
    },
    [2] = {
        { name = "RAID_DEEP_FIRE", -- 16/32/3
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd0502052001001-55500001230133031-003_t0/1bbb2C1bbChaaaanKJQpSppta0BGDfkffffp
            order = {
                { 2, 11069, 3 }, -- 10-12 accelerant
                { 3, 29438, 3 }, -- 13-15 precision
                { 2, 11069, 5 }, -- 16-17 accelerant
                { 2, 11119, 5 }, -- 18-22 ignite
                { 2, 11366, 1 }, -- 23 pyroblast
                { 2, 18459, 4 }, -- 24-27 incineration
                { 2, 400624, 1 }, -- 28 heating-up
                { 2, 11095, 3 }, -- 29-31 improved-scorch
                { 2, 11078, 2 }, -- 32-33 improved-fire-blast
                { 2, 11115, 3 }, -- 34-36 critical-mass
                { 2, 29074, 1 }, -- 37 master-of-elements
                { 2, 11124, 3 }, -- 38-40 fire-power
                { 2, 29074, 3 }, -- 41-42 master-of-elements
                { 2, 11129, 1 }, -- 43 combustion
                { 2, 18459, 5 }, -- 44 incineration
                { 1, 11237, 5 }, -- 45-49 improved-channeling
                { 1, 400588, 2 }, -- 50-51 missile-barrage
                { 1, 11210, 2 }, -- 52-53 arcane-subtlety
                { 1, 11213, 1 }, -- 54 arcane-concentration
                { 1, 400574, 1 }, -- 55 arcane-blast
                { 1, 11213, 5 }, -- 56-59 arcane-concentration
                { 1, 18462, 1 }, -- 60 arcane-meditation
            },
        },
        { name = "RAID_FROSTFIRE", -- 0/29/22
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd-5550000123011303-2035000311113002_t0/2C1BChJaanKpQ2ADkHjPnmS1aaSa
            order = {
                { 3, 29438, 3 }, -- 10-12 precision
                { 2, 11069, 5 }, -- 13-17 accelerant
                { 2, 11119, 5 }, -- 18-22 ignite
                { 2, 11366, 1 }, -- 23 pyroblast
                { 2, 11078, 2 }, -- 24-25 improved-fire-blast
                { 2, 18459, 2 }, -- 26-27 incineration
                { 2, 400624, 1 }, -- 28 heating-up
                { 2, 11095, 3 }, -- 29-31 improved-scorch
                { 2, 29074, 1 }, -- 32 master-of-elements
                { 2, 11115, 3 }, -- 33-35 critical-mass
                { 3, 11189, 2 }, -- 36-37 frost-warding
                { 3, 11207, 5 }, -- 38-42 ice-shards
                { 3, 1312002, 1 }, -- 43 ice-lance
                { 3, 11160, 3 }, -- 44-46 frost-channeling
                { 3, 11185, 1 }, -- 47 improved-blizzard
                { 3, 11170, 3 }, -- 48-50 shatter
                { 3, 11958, 1 }, -- 51 ice-block
                { 3, 16757, 1 }, -- 52 arctic-reach
                { 3, 400647, 2 }, -- 53-54 fingers-of-frost
                { 2, 18459, 4 }, -- 55-56 incineration
                { 2, 11124, 3 }, -- 57-59 fire-power
                { 2, 18459, 5 }, -- 60 incineration
            },
        },
        { name = "PVP", -- 21/28/2
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd050205220002201-35523001230103-002_t0/1aaaBChJne0BfDfGfff1kkqqk0hNpphr1q2cc1Dee
            order = {
                { 2, 18459, 3 }, -- 10-12 incineration
                { 2, 11069, 5 }, -- 13-17 accelerant
                { 2, 11119, 5 }, -- 18-22 ignite
                { 2, 11366, 1 }, -- 23 pyroblast
                { 2, 11078, 2 }, -- 24-25 improved-fire-blast
                { 2, 400624, 1 }, -- 26 heating-up
                { 2, 11103, 1 }, -- 27 impact
                { 1, 11237, 5 }, -- 28-32 improved-channeling
                { 1, 11213, 1 }, -- 33 arcane-concentration
                { 1, 11210, 2 }, -- 34-35 arcane-subtlety
                { 1, 11213, 2 }, -- 36 arcane-concentration
                { 1, 400588, 2 }, -- 37-38 missile-barrage
                { 1, 11213, 5 }, -- 39-41 arcane-concentration
                { 2, 11095, 2 }, -- 42-43 improved-scorch
                { 2, 11115, 2 }, -- 44-45 critical-mass
                { 2, 11095, 3 }, -- 46 improved-scorch
                { 1, 11247, 1 }, -- 47 arcane-geometry
                { 1, 11255, 2 }, -- 48-49 improved-counterspell
                { 1, 18462, 2 }, -- 50-51 arcane-meditation
                { 1, 11247, 2 }, -- 52 arcane-geometry
                { 1, 12043, 1 }, -- 53 presence-of-mind
                { 2, 11115, 3 }, -- 54 critical-mass
                { 3, 29438, 2 }, -- 55-56 precision
                { 2, 11100, 2 }, -- 57-58 flame-throwing
                { 2, 11103, 3 }, -- 59-60 impact
            },
        },
    },
    [3] = {
        { name = "DUNGEON", -- 18/0/33
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd2032250100003--053530001100331251_t5_l58/0ACDEFhP2BCDjEPrQkSTv
            order = {
                { 1, 6057, 2 }, -- 10-11 wand-specialization
                { 1, 28574, 3 }, -- 12-14 arcane-resilience
                { 1, 11210, 2 }, -- 15-16 arcane-subtlety
                { 1, 29441, 2 }, -- 17-18 magic-absorption
                { 1, 11213, 5 }, -- 19-23 arcane-concentration
                { 1, 11247, 1 }, -- 24 arcane-geometry
                { 1, 18462, 3 }, -- 25-27 arcane-meditation
                { 3, 11070, 5 }, -- 28-32 improved-frostbolt
                { 3, 29438, 3 }, -- 33-35 precision
                { 3, 11207, 5 }, -- 36-40 ice-shards
                { 3, 11185, 1 }, -- 41 improved-blizzard
                { 3, 11071, 3 }, -- 42-44 frostbite
                { 3, 11170, 3 }, -- 45-47 shatter
                { 3, 12472, 1 }, -- 48 cold-snap
                { 3, 11190, 3 }, -- 49-51 improved-cone-of-cold
                { 3, 1312002, 1 }, -- 52 ice-lance
                { 3, 400647, 2 }, -- 53-54 fingers-of-frost
                { 3, 11180, 5 }, -- 55-59 winters-chill
                { 3, 11426, 1 }, -- 60 ice-barrier
            },
        },
        { name = "RAID", -- 18/0/33
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd2032250100003--053500020120331251_t5_l58/0ACDEFhP2BCDkhPhmrQSTvm
            order = {
                { 1, 6057, 2 }, -- 10-11 wand-specialization
                { 1, 28574, 3 }, -- 12-14 arcane-resilience
                { 1, 11210, 2 }, -- 15-16 arcane-subtlety
                { 1, 29441, 2 }, -- 17-18 magic-absorption
                { 1, 11213, 5 }, -- 19-23 arcane-concentration
                { 1, 11247, 1 }, -- 24 arcane-geometry
                { 1, 18462, 3 }, -- 25-27 arcane-meditation
                { 3, 11070, 5 }, -- 28-32 improved-frostbolt
                { 3, 29438, 3 }, -- 33-35 precision
                { 3, 11207, 5 }, -- 36-40 ice-shards
                { 3, 1312002, 1 }, -- 41 ice-lance
                { 3, 11160, 1 }, -- 42 frost-channeling
                { 3, 11170, 3 }, -- 43-45 shatter
                { 3, 11160, 2 }, -- 46 frost-channeling
                { 3, 16757, 1 }, -- 47 arctic-reach
                { 3, 12472, 1 }, -- 48 cold-snap
                { 3, 11190, 3 }, -- 49-51 improved-cone-of-cold
                { 3, 400647, 2 }, -- 52-53 fingers-of-frost
                { 3, 11180, 5 }, -- 54-58 winters-chill
                { 3, 11426, 1 }, -- 59 ice-barrier
                { 3, 16757, 2 }, -- 60 arctic-reach
            },
        },
        { name = "RAID_AOE", -- 18/0/33
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd2032050030003--250501333121301201_t5_l58/2BDJhhPMrhksgg0ACDF2gnsava0JP2f
            order = {
                { 3, 11070, 5 }, -- 10-14 improved-frostbolt
                { 3, 11207, 5 }, -- 15-19 ice-shards
                { 3, 11185, 3 }, -- 20-22 improved-blizzard
                { 3, 11160, 2 }, -- 23-24 frost-channeling
                { 3, 11170, 3 }, -- 25-27 shatter
                { 3, 16757, 2 }, -- 28-29 arctic-reach
                { 3, 12472, 1 }, -- 30 cold-snap
                { 3, 11160, 3 }, -- 31 frost-channeling
                { 3, 1312002, 1 }, -- 32 ice-lance
                { 3, 400647, 1 }, -- 33 fingers-of-frost
                { 3, 11175, 2 }, -- 34-35 permafrost
                { 1, 6057, 2 }, -- 36-37 wand-specialization
                { 1, 28574, 3 }, -- 38-40 arcane-resilience
                { 1, 11210, 2 }, -- 41-42 arcane-subtlety
                { 1, 11213, 5 }, -- 43-47 arcane-concentration
                { 3, 11175, 3 }, -- 48 permafrost
                { 3, 11958, 1 }, -- 49 ice-block
                { 3, 400647, 2 }, -- 50 fingers-of-frost
                { 3, 11189, 1 }, -- 51 frost-warding
                { 3, 11426, 1 }, -- 52 ice-barrier
                { 3, 11189, 2 }, -- 53 frost-warding
                { 1, 11242, 3 }, -- 54-56 arcane-impact
                { 1, 18462, 3 }, -- 57-59 arcane-meditation
                { 3, 11165, 1 }, -- 60 improved-frost-nova
            },
        },
        { name = "PVP", -- 17/0/34
            -- https://www.wowhead.com/forever/talent-calc/mage/vgakgd203204220002--050530300121331241_t5/0ACDGfHfffN2BDEggMnkPSrQttvtgt
            order = {
                { 1, 6057, 2 }, -- 10-11 wand-specialization
                { 1, 28574, 3 }, -- 12-14 arcane-resilience
                { 1, 11210, 2 }, -- 15-16 arcane-subtlety
                { 1, 400588, 2 }, -- 17-18 missile-barrage
                { 1, 11213, 1 }, -- 19 arcane-concentration
                { 1, 11247, 2 }, -- 20-21 arcane-geometry
                { 1, 11213, 4 }, -- 22-24 arcane-concentration
                { 1, 11255, 2 }, -- 25-26 improved-counterspell
                { 3, 11070, 5 }, -- 27-31 improved-frostbolt
                { 3, 11207, 5 }, -- 32-36 ice-shards
                { 3, 11071, 3 }, -- 37-39 frostbite
                { 3, 11175, 2 }, -- 40-41 permafrost
                { 3, 16757, 2 }, -- 42-43 arctic-reach
                { 3, 11958, 1 }, -- 44 ice-block
                { 3, 1312002, 1 }, -- 45 ice-lance
                { 3, 11170, 3 }, -- 46-48 shatter
                { 3, 400647, 2 }, -- 49-50 fingers-of-frost
                { 3, 12472, 1 }, -- 51 cold-snap
                { 3, 11190, 3 }, -- 52-54 improved-cone-of-cold
                { 3, 11180, 2 }, -- 55-56 winters-chill
                { 3, 11426, 1 }, -- 57 ice-barrier
                { 3, 11180, 3 }, -- 58 winters-chill
                { 3, 11175, 3 }, -- 59 permafrost
                { 3, 11180, 4 }, -- 60 winters-chill
            },
        },
    },
}

ns.Talents.PALADIN = {
    [1] = {
        { name = "DUNGEON", -- 34/5/12
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd50320015222121251-5-052300002_t0/0ADCHgMnkqRkpSt1A2BD0pJ2CJ
            order = {
                { 1, 20205, 5 }, -- 10-14 spiritual-focus
                { 1, 1310899, 2 }, -- 15-16 reverence
                { 1, 20237, 3 }, -- 17-19 healing-light
                { 1, 20210, 5 }, -- 20-24 illumination
                { 1, 20216, 1 }, -- 25 divine-favor
                { 1, 426065, 2 }, -- 26-27 infusion-of-light
                { 1, 1328548, 1 }, -- 28 oath-of-light
                { 1, 1310904, 1 }, -- 29 divine-precision
                { 1, 1311606, 1 }, -- 30 holy-shock
                { 1, 1328550, 2 }, -- 31-32 boundless-light
                { 1, 1310904, 2 }, -- 33 divine-precision
                { 1, 1310905, 1 }, -- 34 consecrated-ground
                { 1, 5923, 5 }, -- 35-39 holy-power
                { 1, 1310911, 1 }, -- 40 lights-vigil
                { 2, 20257, 5 }, -- 41-45 divine-intellect
                { 3, 20101, 5 }, -- 46-50 benediction
                { 3, 20117, 3 }, -- 51-53 conviction
                { 1, 1310905, 2 }, -- 54 consecrated-ground
                { 1, 1237268, 2 }, -- 55-56 holy-conduit
                { 3, 25956, 2 }, -- 57-58 improved-judgement
                { 3, 26022, 2 }, -- 59-60 pursuit-of-justice
            },
        },
        { name = "RAID", -- 31/7/13
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd50320115022101251-50002-050330002_t0/0ADCHgMnkqRkfSt1A2BDeeJe1E
            order = {
                { 1, 20205, 5 }, -- 10-14 spiritual-focus
                { 1, 1310899, 2 }, -- 15-16 reverence
                { 1, 20237, 3 }, -- 17-19 healing-light
                { 1, 20210, 5 }, -- 20-24 illumination
                { 1, 20216, 1 }, -- 25 divine-favor
                { 1, 426065, 2 }, -- 26-27 infusion-of-light
                { 1, 1328548, 1 }, -- 28 oath-of-light
                { 1, 1310904, 1 }, -- 29 divine-precision
                { 1, 1311606, 1 }, -- 30 holy-shock
                { 1, 1328550, 2 }, -- 31-32 boundless-light
                { 1, 1310904, 2 }, -- 33 divine-precision
                { 1, 429144, 1 }, -- 34 purifying-power
                { 1, 5923, 5 }, -- 35-39 holy-power
                { 1, 1310911, 1 }, -- 40 lights-vigil
                { 2, 20257, 5 }, -- 41-45 divine-intellect
                { 3, 20101, 5 }, -- 46-50 benediction
                { 3, 20117, 3 }, -- 51-53 conviction
                { 3, 1311074, 2 }, -- 54-55 sanctified-judgement
                { 3, 26022, 2 }, -- 56-57 pursuit-of-justice
                { 3, 1311074, 3 }, -- 58 sanctified-judgement
                { 2, 1224697, 2 }, -- 59-60 sacred-duty
            },
        },
        { name = "PVP", -- 32/7/12
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd50320215022101251-5002-052300002_t0/0ADCHMgnkqRkfSt1A2BDCJ1D0f
            order = {
                { 1, 20205, 5 }, -- 10-14 spiritual-focus
                { 1, 1310899, 2 }, -- 15-16 reverence
                { 1, 20237, 3 }, -- 17-19 healing-light
                { 1, 20210, 5 }, -- 20-24 illumination
                { 1, 426065, 2 }, -- 25-26 infusion-of-light
                { 1, 20216, 1 }, -- 27 divine-favor
                { 1, 1328548, 1 }, -- 28 oath-of-light
                { 1, 1310904, 1 }, -- 29 divine-precision
                { 1, 1311606, 1 }, -- 30 holy-shock
                { 1, 1328550, 2 }, -- 31-32 boundless-light
                { 1, 1310904, 2 }, -- 33 divine-precision
                { 1, 429144, 1 }, -- 34 purifying-power
                { 1, 5923, 5 }, -- 35-39 holy-power
                { 1, 1310911, 1 }, -- 40 lights-vigil
                { 2, 20257, 5 }, -- 41-45 divine-intellect
                { 3, 20101, 5 }, -- 46-50 benediction
                { 3, 20117, 3 }, -- 51-53 conviction
                { 3, 25956, 2 }, -- 54-55 improved-judgement
                { 3, 26022, 2 }, -- 56-57 pursuit-of-justice
                { 2, 20174, 2 }, -- 58-59 guardians-favor
                { 1, 429144, 2 }, -- 60 purifying-power
            },
        },
    },
    [2] = {
        { name = "DUNGEON", -- 0/32/19
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd-05322102313001531-50233300201_t0/1BCEfHjjkMjqRS2ACDEJmF1dtd
            order = {
                { 2, 20127, 5 }, -- 10-14 redoubt
                { 2, 20189, 3 }, -- 15-17 precision
                { 2, 1224697, 2 }, -- 18-19 sacred-duty
                { 2, 1311015, 1 }, -- 20 templars-bulwark
                { 2, 20150, 2 }, -- 21-22 shield-specialization
                { 2, 20143, 2 }, -- 23-24 toughness
                { 2, 1310994, 1 }, -- 25 swift-judgement
                { 2, 20468, 3 }, -- 26-28 improved-righteous-fury
                { 2, 20143, 3 }, -- 29 toughness
                { 2, 20925, 1 }, -- 30 holy-shield
                { 2, 20177, 5 }, -- 31-35 reckoning
                { 2, 1311034, 3 }, -- 36-38 iron-creed
                { 3, 20060, 5 }, -- 39-43 deflection
                { 3, 25956, 2 }, -- 44-45 improved-judgement
                { 3, 20117, 3 }, -- 46-48 conviction
                { 3, 1311074, 3 }, -- 49-51 sanctified-judgement
                { 3, 26022, 2 }, -- 52-53 pursuit-of-justice
                { 3, 1311087, 1 }, -- 54 sacred-arbiter
                { 3, 9452, 3 }, -- 55-57 vindication
                { 2, 20174, 1 }, -- 58 guardians-favor
                { 2, 1328544, 1 }, -- 59 shieldsworn
                { 2, 20174, 2 }, -- 60 guardians-favor
            },
        },
        { name = "RAID", -- 0/35/16
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd-05302102313501531-50233000201_t0/1BCEfHjjkMnqRSnt2ACDEJm1nnnj
            order = {
                { 2, 20127, 5 }, -- 10-14 redoubt
                { 2, 20189, 3 }, -- 15-17 precision
                { 2, 1224697, 2 }, -- 18-19 sacred-duty
                { 2, 1311015, 1 }, -- 20 templars-bulwark
                { 2, 20150, 2 }, -- 21-22 shield-specialization
                { 2, 20143, 2 }, -- 23-24 toughness
                { 2, 1310994, 1 }, -- 25 swift-judgement
                { 2, 20468, 3 }, -- 26-28 improved-righteous-fury
                { 2, 20096, 1 }, -- 29 anticipation
                { 2, 20925, 1 }, -- 30 holy-shield
                { 2, 20177, 5 }, -- 31-35 reckoning
                { 2, 1311034, 3 }, -- 36-38 iron-creed
                { 2, 20096, 2 }, -- 39 anticipation
                { 2, 1328544, 1 }, -- 40 shieldsworn
                { 3, 20060, 5 }, -- 41-45 deflection
                { 3, 25956, 2 }, -- 46-47 improved-judgement
                { 3, 20117, 3 }, -- 48-50 conviction
                { 3, 1311074, 3 }, -- 51-53 sanctified-judgement
                { 3, 26022, 2 }, -- 54-55 pursuit-of-justice
                { 3, 1311087, 1 }, -- 56 sacred-arbiter
                { 2, 20096, 5 }, -- 57-59 anticipation
                { 2, 20143, 3 }, -- 60 toughness
            },
        },
        { name = "RAID_SHOCKPROT", -- 23/28/0
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd05025211220021-0530210221310152_t0/0BEFJDgKhqP1BECfHjjkMnqRss
            order = {
                { 1, 20262, 5 }, -- 10-14 divine-strength
                { 1, 20224, 5 }, -- 15-19 improved-seals
                { 1, 429144, 2 }, -- 20-21 purifying-power
                { 1, 1237268, 2 }, -- 22-23 holy-conduit
                { 1, 1310899, 2 }, -- 24-25 reverence
                { 1, 20216, 1 }, -- 26 divine-favor
                { 1, 1310904, 2 }, -- 27-28 divine-precision
                { 1, 20210, 1 }, -- 29 illumination
                { 1, 1311606, 1 }, -- 30 holy-shock
                { 1, 1310905, 2 }, -- 31-32 consecrated-ground
                { 2, 20127, 5 }, -- 33-37 redoubt
                { 2, 1224697, 2 }, -- 38-39 sacred-duty
                { 2, 20189, 3 }, -- 40-42 precision
                { 2, 1311015, 1 }, -- 43 templars-bulwark
                { 2, 20150, 2 }, -- 44-45 shield-specialization
                { 2, 20143, 2 }, -- 46-47 toughness
                { 2, 1310994, 1 }, -- 48 swift-judgement
                { 2, 20468, 3 }, -- 49-51 improved-righteous-fury
                { 2, 20096, 1 }, -- 52 anticipation
                { 2, 20925, 1 }, -- 53 holy-shield
                { 2, 20177, 5 }, -- 54-58 reckoning
                { 2, 1311034, 2 }, -- 59-60 iron-creed
            },
        },
        { name = "RAID_RETPROT", -- 0/21/30
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd-05302102213101-5223330120100035_t0/2AEDChJmFRbbS1BCEfHjjMknq
            order = {
                { 3, 20060, 5 }, -- 10-14 deflection
                { 3, 1311074, 3 }, -- 15-17 sanctified-judgement
                { 3, 20117, 3 }, -- 18-20 conviction
                { 3, 25956, 2 }, -- 21-22 improved-judgement
                { 3, 20375, 1 }, -- 23 seal-of-command
                { 3, 26022, 2 }, -- 24-25 pursuit-of-justice
                { 3, 1311087, 1 }, -- 26 sacred-arbiter
                { 3, 9452, 3 }, -- 27-29 vindication
                { 3, 20049, 3 }, -- 30-32 vengeance
                { 3, 20101, 2 }, -- 33-34 benediction
                { 3, 1311084, 5 }, -- 35-39 champion-of-the-light
                { 2, 20127, 5 }, -- 40-44 redoubt
                { 2, 20189, 3 }, -- 45-47 precision
                { 2, 1224697, 2 }, -- 48-49 sacred-duty
                { 2, 1311015, 1 }, -- 50 templars-bulwark
                { 2, 20150, 2 }, -- 51-52 shield-specialization
                { 2, 20143, 2 }, -- 53-54 toughness
                { 2, 20468, 3 }, -- 55-57 improved-righteous-fury
                { 2, 1310994, 1 }, -- 58 swift-judgement
                { 2, 20096, 1 }, -- 59 anticipation
                { 2, 20925, 1 }, -- 60 holy-shield
            },
        },
        { name = "RAID_OFFTANK", -- 23/0/28
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd05025211220021--5523300120100033_t0/2ADCEhJmbbbRbbsss0BEDFghKJqP
            order = {
                { 3, 20060, 5 }, -- 10-14 deflection
                { 3, 20117, 3 }, -- 15-17 conviction
                { 3, 25956, 2 }, -- 18-19 improved-judgement
                { 3, 1311074, 3 }, -- 20-22 sanctified-judgement
                { 3, 20375, 1 }, -- 23 seal-of-command
                { 3, 26022, 2 }, -- 24-25 pursuit-of-justice
                { 3, 1311087, 1 }, -- 26 sacred-arbiter
                { 3, 20101, 3 }, -- 27-29 benediction
                { 3, 20049, 3 }, -- 30-32 vengeance
                { 3, 20101, 5 }, -- 33-34 benediction
                { 3, 1311084, 3 }, -- 35-37 champion-of-the-light
                { 1, 20262, 5 }, -- 38-42 divine-strength
                { 1, 20224, 5 }, -- 43-47 improved-seals
                { 1, 1310899, 2 }, -- 48-49 reverence
                { 1, 429144, 2 }, -- 50-51 purifying-power
                { 1, 20216, 1 }, -- 52 divine-favor
                { 1, 20210, 1 }, -- 53 illumination
                { 1, 1310904, 2 }, -- 54-55 divine-precision
                { 1, 1237268, 2 }, -- 56-57 holy-conduit
                { 1, 1311606, 1 }, -- 58 holy-shock
                { 1, 1310905, 2 }, -- 59-60 consecrated-ground
            },
        },
        { name = "PVP", -- 23/28/0
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd50325210020021-503221300130215_t0/0AEFDgCKqP1ADEcfGccmkmmqRP
            order = {
                { 1, 20205, 5 }, -- 10-14 spiritual-focus
                { 1, 20224, 5 }, -- 15-19 improved-seals
                { 1, 429144, 2 }, -- 20-21 purifying-power
                { 1, 1310899, 2 }, -- 22-23 reverence
                { 1, 20216, 1 }, -- 24 divine-favor
                { 1, 20237, 3 }, -- 25-27 healing-light
                { 1, 1310904, 2 }, -- 28-29 divine-precision
                { 1, 1311606, 1 }, -- 30 holy-shock
                { 1, 1310905, 2 }, -- 31-32 consecrated-ground
                { 2, 20257, 5 }, -- 33-37 divine-intellect
                { 2, 20174, 2 }, -- 38-39 guardians-favor
                { 2, 1224697, 2 }, -- 40-41 sacred-duty
                { 2, 20189, 1 }, -- 42 precision
                { 2, 1311015, 1 }, -- 43 templars-bulwark
                { 2, 20487, 3 }, -- 44-46 improved-hammer-of-justice
                { 2, 20189, 3 }, -- 47-48 precision
                { 2, 20468, 1 }, -- 49 improved-righteous-fury
                { 2, 1310994, 1 }, -- 50 swift-judgement
                { 2, 20468, 3 }, -- 51-52 improved-righteous-fury
                { 2, 20925, 1 }, -- 53 holy-shield
                { 2, 20177, 5 }, -- 54-58 reckoning
                { 2, 1328546, 2 }, -- 59-60 stoicism
            },
        },
    },
    [3] = {
        { name = "RAID_DUNGEON", -- 12/8/31
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd050050002-503-05233011201301351_t0/2BCEhJddmNdRqgSt0BEJ1AC
            order = {
                { 3, 20101, 5 }, -- 10-14 benediction
                { 3, 25956, 2 }, -- 15-16 improved-judgement
                { 3, 1311074, 3 }, -- 17-19 sanctified-judgement
                { 3, 20375, 1 }, -- 20 seal-of-command
                { 3, 26022, 2 }, -- 21-22 pursuit-of-justice
                { 3, 20117, 2 }, -- 23-24 conviction
                { 3, 1311087, 1 }, -- 25 sacred-arbiter
                { 3, 20111, 3 }, -- 26-28 two-handed-weapon-specialization
                { 3, 20117, 3 }, -- 29 conviction
                { 3, 20049, 3 }, -- 30-32 vengeance
                { 3, 20066, 1 }, -- 33 repentance
                { 3, 9453, 1 }, -- 34 unyielding-faith
                { 3, 1311084, 5 }, -- 35-39 champion-of-the-light
                { 3, 1310735, 1 }, -- 40 unsealed-wrath
                { 1, 20262, 5 }, -- 41-45 divine-strength
                { 1, 20224, 5 }, -- 46-50 improved-seals
                { 1, 1237268, 2 }, -- 51-52 holy-conduit
                { 2, 20257, 5 }, -- 53-57 divine-intellect
                { 2, 20189, 3 }, -- 58-60 precision
            },
        },
        { name = "RAID_SHOCKADIN", -- 23/0/28
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd05025210221021--0523320120130033_t0/2BCDhEjmNjRffsss0BEDFgmJKqP
            order = {
                { 3, 20101, 5 }, -- 10-14 benediction
                { 3, 25956, 2 }, -- 15-16 improved-judgement
                { 3, 20117, 3 }, -- 17-19 conviction
                { 3, 20375, 1 }, -- 20 seal-of-command
                { 3, 1311074, 3 }, -- 21-23 sanctified-judgement
                { 3, 26022, 1 }, -- 24 pursuit-of-justice
                { 3, 1311087, 1 }, -- 25 sacred-arbiter
                { 3, 20111, 3 }, -- 26-28 two-handed-weapon-specialization
                { 3, 26022, 2 }, -- 29 pursuit-of-justice
                { 3, 20049, 3 }, -- 30-32 vengeance
                { 3, 9452, 2 }, -- 33-34 vindication
                { 3, 1311084, 3 }, -- 35-37 champion-of-the-light
                { 1, 20262, 5 }, -- 38-42 divine-strength
                { 1, 20224, 5 }, -- 43-47 improved-seals
                { 1, 1310899, 2 }, -- 48-49 reverence
                { 1, 429144, 2 }, -- 50-51 purifying-power
                { 1, 20216, 1 }, -- 52 divine-favor
                { 1, 426065, 1 }, -- 53 infusion-of-light
                { 1, 1237268, 2 }, -- 54-55 holy-conduit
                { 1, 1310904, 2 }, -- 56-57 divine-precision
                { 1, 1311606, 1 }, -- 58 holy-shock
                { 1, 1310905, 2 }, -- 59-60 consecrated-ground
            },
        },
        { name = "LEVELING_SHOCKADIN", -- 31/0/20
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd05023015210121251--052330012013_t0/2BECJH0BDEHJngkq2DM0PRST2N
            order = {
                { 3, 20101, 5 }, -- 10-14 benediction
                { 3, 1311074, 3 }, -- 15-17 sanctified-judgement
                { 3, 25956, 2 }, -- 18-19 improved-judgement
                { 3, 26022, 2 }, -- 20-21 pursuit-of-justice
                { 3, 20375, 1 }, -- 22 seal-of-command
                { 1, 20262, 5 }, -- 23-27 divine-strength
                { 1, 1310899, 2 }, -- 28-29 reverence
                { 1, 20224, 3 }, -- 30-32 improved-seals
                { 1, 20210, 5 }, -- 33-37 illumination
                { 1, 1237268, 2 }, -- 38-39 holy-conduit
                { 1, 1328548, 1 }, -- 40 oath-of-light
                { 1, 20216, 1 }, -- 41 divine-favor
                { 1, 1310904, 1 }, -- 42 divine-precision
                { 1, 1311606, 1 }, -- 43 holy-shock
                { 3, 20117, 3 }, -- 44-46 conviction
                { 3, 1311087, 1 }, -- 47 sacred-arbiter
                { 1, 1310905, 2 }, -- 48-49 consecrated-ground
                { 1, 1328550, 2 }, -- 50-51 boundless-light
                { 1, 5923, 5 }, -- 52-56 holy-power
                { 1, 1310911, 1 }, -- 57 lights-vigil
                { 3, 20111, 3 }, -- 58-60 two-handed-weapon-specialization
            },
        },
        { name = "PVP", -- 12/8/31
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd050050002-503-50233011201301351_t0/2ACEhJddmdNqRgSt0BEJ1AC
            order = {
                { 3, 20060, 5 }, -- 10-14 deflection
                { 3, 25956, 2 }, -- 15-16 improved-judgement
                { 3, 1311074, 3 }, -- 17-19 sanctified-judgement
                { 3, 20375, 1 }, -- 20 seal-of-command
                { 3, 26022, 2 }, -- 21-22 pursuit-of-justice
                { 3, 20117, 2 }, -- 23-24 conviction
                { 3, 1311087, 1 }, -- 25 sacred-arbiter
                { 3, 20117, 3 }, -- 26 conviction
                { 3, 20111, 3 }, -- 27-29 two-handed-weapon-specialization
                { 3, 20066, 1 }, -- 30 repentance
                { 3, 20049, 3 }, -- 31-33 vengeance
                { 3, 9453, 1 }, -- 34 unyielding-faith
                { 3, 1311084, 5 }, -- 35-39 champion-of-the-light
                { 3, 1310735, 1 }, -- 40 unsealed-wrath
                { 1, 20262, 5 }, -- 41-45 divine-strength
                { 1, 20224, 5 }, -- 46-50 improved-seals
                { 1, 1237268, 2 }, -- 51-52 holy-conduit
                { 2, 20257, 5 }, -- 53-57 divine-intellect
                { 2, 20189, 3 }, -- 58-60 precision
            },
        },
        { name = "PVP_SHOCKADIN", -- 21/0/30
            -- https://www.wowhead.com/forever/talent-calc/paladin/vgakgd50025010222101--5023310120130135_t0/2ACDJheemNeqRfS0AEgJDKMnq
            order = {
                { 3, 20060, 5 }, -- 10-14 deflection
                { 3, 25956, 2 }, -- 15-16 improved-judgement
                { 3, 20117, 3 }, -- 17-19 conviction
                { 3, 26022, 2 }, -- 20-21 pursuit-of-justice
                { 3, 20375, 1 }, -- 22 seal-of-command
                { 3, 1311074, 2 }, -- 23-24 sanctified-judgement
                { 3, 1311087, 1 }, -- 25 sacred-arbiter
                { 3, 20111, 3 }, -- 26-28 two-handed-weapon-specialization
                { 3, 1311074, 3 }, -- 29 sanctified-judgement
                { 3, 20066, 1 }, -- 30 repentance
                { 3, 20049, 3 }, -- 31-33 vengeance
                { 3, 9452, 1 }, -- 34 vindication
                { 3, 1311084, 5 }, -- 35-39 champion-of-the-light
                { 1, 20205, 5 }, -- 40-44 spiritual-focus
                { 1, 20224, 5 }, -- 45-49 improved-seals
                { 1, 20216, 1 }, -- 50 divine-favor
                { 1, 1237268, 2 }, -- 51-52 holy-conduit
                { 1, 1310899, 2 }, -- 53-54 reverence
                { 1, 1310904, 2 }, -- 55-56 divine-precision
                { 1, 426065, 2 }, -- 57-58 infusion-of-light
                { 1, 1328548, 1 }, -- 59 oath-of-light
                { 1, 1311606, 1 }, -- 60 holy-shock
            },
        },
    },
}

ns.Talents.PRIEST = {
    [1] = {
        { name = "DUNGEON", -- 33/18/0
            -- https://www.wowhead.com/forever/talent-calc/priest/vgakgd025015021330011531-0150510303_t0/0BcccFeMjKqcrS1CEfHbK0Tcvhh
            order = {
                { 1, 14524, 2 }, -- 10-11 wand-specialization
                { 1, 1225132, 3 }, -- 12-14 twin-disciplines
                { 1, 18551, 5 }, -- 15-19 mental-strength
                { 1, 1309957, 1 }, -- 20 holy-precision
                { 1, 14521, 3 }, -- 21-23 meditation
                { 1, 14751, 1 }, -- 24 inner-focus
                { 1, 14748, 3 }, -- 25-27 improved-power-word-shield
                { 1, 402000, 1 }, -- 28 soul-warding
                { 1, 1225132, 4 }, -- 29 twin-disciplines
                { 1, 402174, 1 }, -- 30 penance
                { 1, 425280, 5 }, -- 31-35 renewed-hope
                { 2, 14889, 5 }, -- 36-40 holy-specialization
                { 2, 18530, 5 }, -- 41-45 divine-fury
                { 2, 15237, 1 }, -- 46 holy-nova
                { 2, 14892, 3 }, -- 47-49 inspiration
                { 2, 14908, 1 }, -- 50 improved-renew
                { 2, 14912, 3 }, -- 51-53 improved-healing
                { 1, 431622, 3 }, -- 54-56 divine-aegis
                { 1, 1225132, 5 }, -- 57 twin-disciplines
                { 1, 10060, 1 }, -- 58 power-infusion
                { 1, 14520, 2 }, -- 59-60 mental-agility
            },
        },
        { name = "RAID", -- 31/20/0
            -- https://www.wowhead.com/forever/talent-calc/priest/vgakgd005005031330011531-0350501303_t0/0CFMKjqhhrSThv1CEHbbKbg
            order = {
                { 1, 1225132, 5 }, -- 10-14 twin-disciplines
                { 1, 18551, 5 }, -- 15-19 mental-strength
                { 1, 14521, 3 }, -- 20-22 meditation
                { 1, 14748, 3 }, -- 23-25 improved-power-word-shield
                { 1, 14751, 1 }, -- 26 inner-focus
                { 1, 402000, 1 }, -- 27 soul-warding
                { 1, 14520, 2 }, -- 28-29 mental-agility
                { 1, 402174, 1 }, -- 30 penance
                { 1, 425280, 5 }, -- 31-35 renewed-hope
                { 1, 431622, 3 }, -- 36-38 divine-aegis
                { 1, 14520, 3 }, -- 39 mental-agility
                { 1, 10060, 1 }, -- 40 power-infusion
                { 2, 14889, 5 }, -- 41-45 holy-specialization
                { 2, 18530, 5 }, -- 46-50 divine-fury
                { 2, 14892, 3 }, -- 51-53 inspiration
                { 2, 14908, 2 }, -- 54-55 improved-renew
                { 2, 14912, 3 }, -- 56-58 improved-healing
                { 2, 14908, 3 }, -- 59 improved-renew
                { 2, 27811, 1 }, -- 60 blessed-recovery
            },
        },
        { name = "PVP", -- 29/17/5
            -- https://www.wowhead.com/forever/talent-calc/priest/vgakgd0053002013332115-320500330001-05_t0/0CDGjKMqPNr1AbbDGh2B0ssss1hhn0s
            order = {
                { 1, 1225132, 5 }, -- 10-14 twin-disciplines
                { 1, 14523, 3 }, -- 15-17 silent-resolve
                { 1, 14531, 2 }, -- 18-19 martyrdom
                { 1, 14751, 1 }, -- 20 inner-focus
                { 1, 14748, 3 }, -- 21-23 improved-power-word-shield
                { 1, 14521, 3 }, -- 24-26 meditation
                { 1, 402000, 1 }, -- 27 soul-warding
                { 1, 14750, 2 }, -- 28-29 improved-mana-burn
                { 1, 14747, 3 }, -- 30-32 improved-inner-fire
                { 1, 402174, 1 }, -- 33 penance
                { 2, 14913, 3 }, -- 34-36 twilight-focus
                { 2, 14908, 2 }, -- 37-38 improved-renew
                { 2, 27900, 5 }, -- 39-43 spell-warding
                { 2, 27811, 3 }, -- 44-46 blessed-recovery
                { 2, 14892, 1 }, -- 47 inspiration
                { 3, 15326, 5 }, -- 48-52 blackout
                { 1, 425280, 4 }, -- 53-56 renewed-hope
                { 2, 14892, 3 }, -- 57-58 inspiration
                { 2, 1328569, 1 }, -- 59 holy-binding
                { 1, 425280, 5 }, -- 60 renewed-hope
            },
        },
    },
    [2] = {
        { name = "DUNGEON", -- 21/30/0
            -- https://www.wowhead.com/forever/talent-calc/priest/vgakgd005005031330001-0350500303012143_t0/0CFMKjhh1BCEHnKPrrrS0hr1rq
            order = {
                { 1, 1225132, 5 }, -- 10-14 twin-disciplines
                { 1, 18551, 5 }, -- 15-19 mental-strength
                { 1, 14521, 3 }, -- 20-22 meditation
                { 1, 14748, 3 }, -- 23-25 improved-power-word-shield
                { 1, 14751, 1 }, -- 26 inner-focus
                { 1, 14520, 2 }, -- 27-28 mental-agility
                { 2, 14908, 3 }, -- 29-31 improved-renew
                { 2, 14889, 5 }, -- 32-36 holy-specialization
                { 2, 18530, 5 }, -- 37-41 divine-fury
                { 2, 14892, 3 }, -- 42-44 inspiration
                { 2, 1328569, 1 }, -- 45 holy-binding
                { 2, 14912, 3 }, -- 46-48 improved-healing
                { 2, 1317006, 2 }, -- 49-50 litany-of-light
                { 2, 14901, 3 }, -- 51-53 spiritual-guidance
                { 2, 14898, 3 }, -- 54-56 spiritual-healing
                { 1, 14520, 3 }, -- 57 mental-agility
                { 1, 402174, 1 }, -- 58 penance
                { 2, 14901, 4 }, -- 59 spiritual-guidance
                { 2, 20711, 1 }, -- 60 spirit-of-redemption
            },
        },
        { name = "RAID", -- 17/34/0
            -- https://www.wowhead.com/forever/talent-calc/priest/vgakgd00500503103-23505003030121531_t0/1BCEHnKqRPSt0CFMjH1aa
            order = {
                { 2, 14908, 3 }, -- 10-12 improved-renew
                { 2, 14889, 5 }, -- 13-17 holy-specialization
                { 2, 18530, 5 }, -- 18-22 divine-fury
                { 2, 14892, 3 }, -- 23-25 inspiration
                { 2, 1328569, 1 }, -- 26 holy-binding
                { 2, 14912, 3 }, -- 27-29 improved-healing
                { 2, 20711, 1 }, -- 30 spirit-of-redemption
                { 2, 14901, 5 }, -- 31-35 spiritual-guidance
                { 2, 1317006, 2 }, -- 36-37 litany-of-light
                { 2, 14898, 3 }, -- 38-40 spiritual-healing
                { 2, 401859, 1 }, -- 41 prayer-of-mending
                { 1, 1225132, 5 }, -- 42-46 twin-disciplines
                { 1, 18551, 5 }, -- 47-51 mental-strength
                { 1, 14521, 3 }, -- 52-54 meditation
                { 1, 14751, 1 }, -- 55 inner-focus
                { 1, 14520, 3 }, -- 56-58 mental-agility
                { 2, 14913, 2 }, -- 59-60 twilight-focus
            },
        },
        { name = "PVP", -- 34/17/0
            -- https://www.wowhead.com/forever/talent-calc/priest/vgakgd005305201333011331-3020511302_t0/0CFKjMqNrsssTGv1AccEfgHkk0D
            order = {
                { 1, 1225132, 5 }, -- 10-14 twin-disciplines
                { 1, 18551, 5 }, -- 15-19 mental-strength
                { 1, 14748, 3 }, -- 20-22 improved-power-word-shield
                { 1, 14751, 1 }, -- 23 inner-focus
                { 1, 14521, 3 }, -- 24-26 meditation
                { 1, 402000, 1 }, -- 27 soul-warding
                { 1, 14747, 3 }, -- 28-30 improved-inner-fire
                { 1, 402174, 1 }, -- 31 penance
                { 1, 425280, 3 }, -- 32-34 renewed-hope
                { 1, 431622, 3 }, -- 35-37 divine-aegis
                { 1, 14531, 2 }, -- 38-39 martyrdom
                { 1, 10060, 1 }, -- 40 power-infusion
                { 2, 14913, 3 }, -- 41-43 twilight-focus
                { 2, 14889, 2 }, -- 44-45 holy-specialization
                { 2, 18530, 5 }, -- 46-50 divine-fury
                { 2, 15237, 1 }, -- 51 holy-nova
                { 2, 27811, 1 }, -- 52 blessed-recovery
                { 2, 14892, 3 }, -- 53-55 inspiration
                { 2, 14912, 2 }, -- 56-57 improved-healing
                { 1, 14523, 3 }, -- 58-60 silent-resolve
            },
        },
    },
    [3] = {
        { name = "DUNGEON", -- 13/0/38
            -- https://www.wowhead.com/forever/talent-calc/priest/vgakgd00530200003--50542201251302051_t0/2AEFddddhJNmKQSt0CDffM2C
            order = {
                { 3, 15260, 5 }, -- 10-14 shadow-focus
                { 3, 15275, 2 }, -- 15-16 improved-shadow-word-pain
                { 3, 17322, 2 }, -- 17-18 shadow-reach
                { 3, 15273, 4 }, -- 19-22 improved-mind-blast
                { 3, 15407, 1 }, -- 23 mind-flay
                { 3, 1225139, 2 }, -- 24-25 improved-mind-flay
                { 3, 15257, 3 }, -- 26-28 shadow-weaving
                { 3, 15286, 1 }, -- 29 vampiric-embrace
                { 3, 1326159, 5 }, -- 30-34 dark-inspiration
                { 3, 1309950, 2 }, -- 35-36 devouring-contagion
                { 3, 15259, 5 }, -- 37-41 darkness
                { 3, 15473, 1 }, -- 42 shadowform
                { 1, 1225132, 5 }, -- 43-47 twin-disciplines
                { 1, 14523, 3 }, -- 48-50 silent-resolve
                { 1, 18551, 2 }, -- 51-52 mental-strength
                { 1, 14521, 3 }, -- 53-55 meditation
                { 3, 15270, 5 }, -- 56-60 spirit-tap
            },
        },
        { name = "RAID", -- 15/3/33
            -- https://www.wowhead.com/forever/talent-calc/priest/vgakgd00530400003-3-50042201251302051_t0/2AEFddddhJNmKQSt0CDffM1A0ff
            order = {
                { 3, 15260, 5 }, -- 10-14 shadow-focus
                { 3, 15275, 2 }, -- 15-16 improved-shadow-word-pain
                { 3, 17322, 2 }, -- 17-18 shadow-reach
                { 3, 15273, 4 }, -- 19-22 improved-mind-blast
                { 3, 15407, 1 }, -- 23 mind-flay
                { 3, 1225139, 2 }, -- 24-25 improved-mind-flay
                { 3, 15257, 3 }, -- 26-28 shadow-weaving
                { 3, 15286, 1 }, -- 29 vampiric-embrace
                { 3, 1326159, 5 }, -- 30-34 dark-inspiration
                { 3, 1309950, 2 }, -- 35-36 devouring-contagion
                { 3, 15259, 5 }, -- 37-41 darkness
                { 3, 15473, 1 }, -- 42 shadowform
                { 1, 1225132, 5 }, -- 43-47 twin-disciplines
                { 1, 14523, 3 }, -- 48-50 silent-resolve
                { 1, 18551, 2 }, -- 51-52 mental-strength
                { 1, 14521, 3 }, -- 53-55 meditation
                { 2, 14913, 3 }, -- 56-58 twilight-focus
                { 1, 18551, 4 }, -- 59-60 mental-strength
            },
        },
        { name = "PVP", -- 16/3/32
            -- https://www.wowhead.com/forever/talent-calc/priest/vgakgd00530020033-3-55002221201312051_t0/2B0CDGKmm2EFahGJmN1A2aQpaaSt0m2a
            order = {
                { 3, 15326, 5 }, -- 10-14 blackout
                { 1, 1225132, 5 }, -- 15-19 twin-disciplines
                { 1, 14523, 3 }, -- 20-22 silent-resolve
                { 1, 14531, 2 }, -- 23-24 martyrdom
                { 1, 14748, 3 }, -- 25-27 improved-power-word-shield
                { 1, 14521, 2 }, -- 28-29 meditation
                { 3, 15275, 2 }, -- 30-31 improved-shadow-word-pain
                { 3, 17322, 2 }, -- 32-33 shadow-reach
                { 3, 15260, 1 }, -- 34 shadow-focus
                { 3, 15407, 1 }, -- 35 mind-flay
                { 3, 15392, 2 }, -- 36-37 improved-psychic-scream
                { 3, 1225139, 2 }, -- 38-39 improved-mind-flay
                { 3, 15286, 1 }, -- 40 vampiric-embrace
                { 3, 15257, 3 }, -- 41-43 shadow-weaving
                { 2, 14913, 3 }, -- 44-46 twilight-focus
                { 3, 15260, 2 }, -- 47 shadow-focus
                { 3, 1309950, 2 }, -- 48-49 devouring-contagion
                { 3, 15487, 1 }, -- 50 silence
                { 3, 15260, 4 }, -- 51-52 shadow-focus
                { 3, 15259, 5 }, -- 53-57 darkness
                { 3, 15473, 1 }, -- 58 shadowform
                { 1, 14521, 3 }, -- 59 meditation
                { 3, 15260, 5 }, -- 60 shadow-focus
            },
        },
    },
}

ns.Talents.ROGUE = {
    [1] = {
        { name = "DUNGEON", -- 31/19/1, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/rogue/vgakgd00530311231251031-32030302020103-001_t0
            order = {
                { 1, 14138, 5 }, -- 10-14 malice
                { 1, 14156, 3 }, -- 15-17 ruthlessness
                { 1, 14165, 3 }, -- 18-20 improved-slice-and-dice
                { 1, 14128, 2 }, -- 21-22 lethality
                { 1, 14983, 1 }, -- 23 vigor
                { 1, 1329256, 1 }, -- 24 blood-splatter
                { 1, 16513, 3 }, -- 25-27 vile-poisons
                { 1, 14113, 2 }, -- 28-29 improved-poisons
                { 1, 14177, 1 }, -- 30 cold-blood
                { 1, 14179, 5 }, -- 31-35 relentless-strikes
                { 1, 1329328, 1 }, -- 36 venom
                { 1, 14186, 3 }, -- 37-39 seal-fate
                { 1, 399956, 1 }, -- 40 mutilate
                { 2, 14162, 3 }, -- 41-43 coup-de-grace
                { 2, 13732, 2 }, -- 44-45 efficient-strikes
                { 2, 13705, 3 }, -- 46-48 precision
                { 2, 1224716, 3 }, -- 49-51 puncturing-wounds
                { 2, 13742, 2 }, -- 52-53 endurance
                { 2, 1329265, 2 }, -- 54-55 composure
                { 2, 18427, 3 }, -- 56-58 aggression
                { 2, 1310711, 1 }, -- 59 flawless-execution
                { 3, 14057, 1 }, -- 60 opportunity
            },
        },
        { name = "PVP", -- 16/14/21, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/rogue/vgakgd32501020201-3203002202-023213231020101_t0
            order = {
                { 3, 14057, 3 }, -- 10-12 opportunity
                { 3, 13958, 2 }, -- 13-14 master-of-deception
                { 3, 14082, 2 }, -- 15-16 dirty-deeds
                { 3, 13975, 1 }, -- 17 camouflage
                { 3, 14079, 3 }, -- 18-20 improved-ambush
                { 3, 1224782, 2 }, -- 21-22 dirty-tricks
                { 3, 13976, 3 }, -- 23-25 initiative
                { 3, 14183, 1 }, -- 26 premeditation
                { 3, 13981, 2 }, -- 27-28 elusiveness
                { 3, 1310728, 1 }, -- 29 quick-getaway
                { 3, 14185, 1 }, -- 30 preparation
                { 1, 14138, 5 }, -- 31-35 malice
                { 1, 13741, 3 }, -- 36-38 improved-gouge
                { 1, 14144, 2 }, -- 39-40 remorseless-attacks
                { 1, 14168, 1 }, -- 41 improved-expose-armor
                { 1, 14128, 2 }, -- 42-43 lethality
                { 1, 14983, 2 }, -- 44-45 vigor
                { 1, 14177, 1 }, -- 46 cold-blood
                { 2, 14162, 3 }, -- 47-49 coup-de-grace
                { 2, 13732, 2 }, -- 50-51 efficient-strikes
                { 2, 1224716, 3 }, -- 52-54 puncturing-wounds
                { 2, 13743, 2 }, -- 55-56 improved-sprint
                { 2, 13742, 2 }, -- 57-58 endurance
                { 2, 1329265, 2 }, -- 59-60 composure
            },
        },
        { name = "PVP_MUTILATE", -- 31/8/12, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/rogue/vgakgd30520021251301231-3203-0250300011_t0
            order = {
                { 1, 14138, 5 }, -- 10-14 malice
                { 1, 13741, 3 }, -- 15-17 improved-gouge
                { 1, 14156, 2 }, -- 18-19 ruthlessness
                { 1, 14128, 2 }, -- 20-21 lethality
                { 1, 14983, 2 }, -- 22-23 vigor
                { 1, 1329256, 1 }, -- 24 blood-splatter
                { 1, 16513, 5 }, -- 25-29 vile-poisons
                { 1, 14113, 3 }, -- 30-32 improved-poisons
                { 1, 14177, 1 }, -- 33 cold-blood
                { 1, 1329328, 1 }, -- 34 venom
                { 1, 14174, 2 }, -- 35-36 improved-kidney-shot
                { 1, 14186, 3 }, -- 37-39 seal-fate
                { 1, 399956, 1 }, -- 40 mutilate
                { 3, 14057, 5 }, -- 41-45 opportunity
                { 3, 13958, 2 }, -- 46-47 master-of-deception
                { 3, 13975, 3 }, -- 48-50 camouflage
                { 3, 14171, 1 }, -- 51 serrated-blades
                { 3, 14183, 1 }, -- 52 premeditation
                { 2, 14162, 3 }, -- 53-55 coup-de-grace
                { 2, 13732, 2 }, -- 56-57 efficient-strikes
                { 2, 1224716, 3 }, -- 58-60 puncturing-wounds
            },
        },
    },
    [2] = {
        { name = "SINISTER_STRIKE", -- 16/35/0, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/rogue/vgakgd00530320201-3200132202012321551_t0
            order = {
                { 2, 14162, 3 }, -- 10-12 coup-de-grace
                { 2, 13732, 2 }, -- 13-14 efficient-strikes
                { 2, 13705, 3 }, -- 15-17 precision
                { 2, 13713, 1 }, -- 18 deflection
                { 2, 13743, 2 }, -- 19-20 improved-sprint
                { 2, 13742, 2 }, -- 21-22 endurance
                { 2, 1329265, 2 }, -- 23-24 composure
                { 2, 18427, 3 }, -- 25-27 aggression
                { 2, 1310711, 1 }, -- 28 flawless-execution
                { 2, 30919, 2 }, -- 29-30 weapon-expertise
                { 2, 13715, 2 }, -- 31-32 dual-wield-specialization
                { 2, 13960, 5 }, -- 33-37 hack-and-slash
                { 2, 13877, 1 }, -- 38 blade-flurry
                { 2, 1329284, 5 }, -- 39-43 flash-of-steel
                { 2, 13750, 1 }, -- 44 adrenaline-rush
                { 1, 14138, 5 }, -- 45-49 malice
                { 1, 14156, 3 }, -- 50-52 ruthlessness
                { 1, 14165, 3 }, -- 53-55 improved-slice-and-dice
                { 1, 14128, 2 }, -- 56-57 lethality
                { 1, 14983, 2 }, -- 58-59 vigor
                { 1, 14177, 1 }, -- 60 cold-blood
            },
        },
        { name = "BACKSTAB", -- 13/33/5, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/rogue/vgakgd005303002-3203030202012221451-005_t0
            order = {
                { 2, 14162, 3 }, -- 10-12 coup-de-grace
                { 2, 13732, 2 }, -- 13-14 efficient-strikes
                { 2, 13705, 3 }, -- 15-17 precision
                { 2, 1224716, 3 }, -- 18-20 puncturing-wounds
                { 2, 13742, 2 }, -- 21-22 endurance
                { 2, 1329265, 2 }, -- 23-24 composure
                { 2, 18427, 2 }, -- 25-26 aggression
                { 2, 1310711, 1 }, -- 27 flawless-execution
                { 2, 30919, 2 }, -- 28-29 weapon-expertise
                { 2, 13715, 2 }, -- 30-31 dual-wield-specialization
                { 2, 13960, 4 }, -- 32-35 hack-and-slash
                { 2, 13877, 1 }, -- 36 blade-flurry
                { 2, 1329284, 5 }, -- 37-41 flash-of-steel
                { 2, 13750, 1 }, -- 42 adrenaline-rush
                { 1, 14138, 5 }, -- 43-47 malice
                { 1, 14156, 3 }, -- 48-50 ruthlessness
                { 1, 14165, 3 }, -- 51-53 improved-slice-and-dice
                { 1, 14128, 2 }, -- 54-55 lethality
                { 3, 14057, 5 }, -- 56-60 opportunity
            },
        },
        { name = "VENOM", -- 21/30/0, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/rogue/vgakgd00530320241001-320013220201232115_t0
            order = {
                { 2, 14162, 3 }, -- 10-12 coup-de-grace
                { 2, 13732, 2 }, -- 13-14 efficient-strikes
                { 2, 13705, 3 }, -- 15-17 precision
                { 2, 13713, 1 }, -- 18 deflection
                { 2, 13743, 2 }, -- 19-20 improved-sprint
                { 2, 13742, 2 }, -- 21-22 endurance
                { 2, 1329265, 2 }, -- 23-24 composure
                { 2, 18427, 3 }, -- 25-27 aggression
                { 2, 1310711, 1 }, -- 28 flawless-execution
                { 2, 30919, 2 }, -- 29-30 weapon-expertise
                { 2, 13715, 2 }, -- 31-32 dual-wield-specialization
                { 2, 13960, 1 }, -- 33 hack-and-slash
                { 2, 13877, 1 }, -- 34 blade-flurry
                { 2, 1329284, 5 }, -- 35-39 flash-of-steel
                { 1, 14138, 5 }, -- 40-44 malice
                { 1, 14156, 3 }, -- 45-47 ruthlessness
                { 1, 14165, 3 }, -- 48-50 improved-slice-and-dice
                { 1, 14128, 2 }, -- 51-52 lethality
                { 1, 14983, 2 }, -- 53-54 vigor
                { 1, 16513, 4 }, -- 55-58 vile-poisons
                { 1, 14177, 1 }, -- 59 cold-blood
                { 1, 1329328, 1 }, -- 60 venom
            },
        },
        { name = "PVP", -- 16/14/21, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/rogue/vgakgd32501020201-3203002202-023213231020101_t0
            order = {
                { 3, 14057, 3 }, -- 10-12 opportunity
                { 3, 13958, 2 }, -- 13-14 master-of-deception
                { 3, 14082, 2 }, -- 15-16 dirty-deeds
                { 3, 13975, 1 }, -- 17 camouflage
                { 3, 14079, 3 }, -- 18-20 improved-ambush
                { 3, 1224782, 2 }, -- 21-22 dirty-tricks
                { 3, 13976, 3 }, -- 23-25 initiative
                { 3, 14183, 1 }, -- 26 premeditation
                { 3, 13981, 2 }, -- 27-28 elusiveness
                { 3, 1310728, 1 }, -- 29 quick-getaway
                { 3, 14185, 1 }, -- 30 preparation
                { 1, 14138, 5 }, -- 31-35 malice
                { 1, 13741, 3 }, -- 36-38 improved-gouge
                { 1, 14144, 2 }, -- 39-40 remorseless-attacks
                { 1, 14168, 1 }, -- 41 improved-expose-armor
                { 1, 14128, 2 }, -- 42-43 lethality
                { 1, 14983, 2 }, -- 44-45 vigor
                { 1, 14177, 1 }, -- 46 cold-blood
                { 2, 14162, 3 }, -- 47-49 coup-de-grace
                { 2, 13732, 2 }, -- 50-51 efficient-strikes
                { 2, 1224716, 3 }, -- 52-54 puncturing-wounds
                { 2, 13743, 2 }, -- 55-56 improved-sprint
                { 2, 13742, 2 }, -- 57-58 endurance
                { 2, 1329265, 2 }, -- 59-60 composure
            },
        },
    },
    [3] = {
        { name = "DEEP_SUB", -- 12/8/31, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/rogue/vgakgd005320011-320003-035230031321001151_t0
            order = {
                { 3, 14057, 5 }, -- 10-14 opportunity
                { 3, 13958, 3 }, -- 15-17 master-of-deception
                { 3, 14082, 2 }, -- 18-19 dirty-deeds
                { 3, 13975, 3 }, -- 20-22 camouflage
                { 3, 14171, 3 }, -- 23-25 serrated-blades
                { 3, 13976, 3 }, -- 26-28 initiative
                { 3, 14183, 1 }, -- 29 premeditation
                { 3, 13981, 2 }, -- 30-31 elusiveness
                { 3, 14278, 1 }, -- 32 ghostly-strike
                { 3, 14185, 1 }, -- 33 preparation
                { 3, 16511, 1 }, -- 34 hemorrhage
                { 3, 1329286, 5 }, -- 35-39 boot-knife
                { 3, 1316709, 1 }, -- 40 death-mark
                { 1, 14138, 5 }, -- 41-45 malice
                { 1, 14156, 3 }, -- 46-48 ruthlessness
                { 1, 14168, 2 }, -- 49-50 improved-expose-armor
                { 1, 14128, 1 }, -- 51 lethality
                { 1, 1329256, 1 }, -- 52 blood-splatter
                { 2, 14162, 3 }, -- 53-55 coup-de-grace
                { 2, 13732, 2 }, -- 56-57 efficient-strikes
                { 2, 13705, 3 }, -- 58-60 precision
            },
        },
        { name = "HEMO_SEAL_FATE", -- 28/2/21, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/rogue/vgakgd0053031121135102-02-0052030313210001_t0
            order = {
                { 1, 14138, 5 }, -- 10-14 malice
                { 1, 14156, 3 }, -- 15-17 ruthlessness
                { 1, 14165, 3 }, -- 18-20 improved-slice-and-dice
                { 1, 14128, 2 }, -- 21-22 lethality
                { 1, 14983, 1 }, -- 23 vigor
                { 1, 1329256, 1 }, -- 24 blood-splatter
                { 1, 16513, 1 }, -- 25 vile-poisons
                { 1, 14113, 3 }, -- 26-28 improved-poisons
                { 1, 14177, 1 }, -- 29 cold-blood
                { 1, 14179, 5 }, -- 30-34 relentless-strikes
                { 1, 1329328, 1 }, -- 35 venom
                { 1, 14186, 2 }, -- 36-37 seal-fate
                { 3, 14057, 5 }, -- 38-42 opportunity
                { 3, 14082, 2 }, -- 43-44 dirty-deeds
                { 3, 14079, 3 }, -- 45-47 improved-ambush
                { 3, 14171, 3 }, -- 48-50 serrated-blades
                { 3, 13976, 3 }, -- 51-53 initiative
                { 3, 14183, 1 }, -- 54 premeditation
                { 3, 13981, 2 }, -- 55-56 elusiveness
                { 3, 14278, 1 }, -- 57 ghostly-strike
                { 3, 16511, 1 }, -- 58 hemorrhage
                { 2, 13732, 2 }, -- 59-60 efficient-strikes
            },
        },
        { name = "PVP", -- 16/14/21, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/rogue/vgakgd32501020201-3203002202-023213231020101_t0
            order = {
                { 3, 14057, 3 }, -- 10-12 opportunity
                { 3, 13958, 2 }, -- 13-14 master-of-deception
                { 3, 14082, 2 }, -- 15-16 dirty-deeds
                { 3, 13975, 1 }, -- 17 camouflage
                { 3, 14079, 3 }, -- 18-20 improved-ambush
                { 3, 1224782, 2 }, -- 21-22 dirty-tricks
                { 3, 13976, 3 }, -- 23-25 initiative
                { 3, 14183, 1 }, -- 26 premeditation
                { 3, 13981, 2 }, -- 27-28 elusiveness
                { 3, 1310728, 1 }, -- 29 quick-getaway
                { 3, 14185, 1 }, -- 30 preparation
                { 1, 14138, 5 }, -- 31-35 malice
                { 1, 13741, 3 }, -- 36-38 improved-gouge
                { 1, 14144, 2 }, -- 39-40 remorseless-attacks
                { 1, 14168, 1 }, -- 41 improved-expose-armor
                { 1, 14128, 2 }, -- 42-43 lethality
                { 1, 14983, 2 }, -- 44-45 vigor
                { 1, 14177, 1 }, -- 46 cold-blood
                { 2, 14162, 3 }, -- 47-49 coup-de-grace
                { 2, 13732, 2 }, -- 50-51 efficient-strikes
                { 2, 1224716, 3 }, -- 52-54 puncturing-wounds
                { 2, 13743, 2 }, -- 55-56 improved-sprint
                { 2, 13742, 2 }, -- 57-58 endurance
                { 2, 1329265, 2 }, -- 59-60 composure
            },
        },
    },
}

ns.Talents.SHAMAN = {
    [1] = {
        { name = "DUNGEON", -- 32/11/8
            -- https://www.wowhead.com/forever/talent-calc/shaman/vgakgd5500331023001351-05500001-053_t0/0BEFgaaaKaapQjRs2BC1bbbb0j1bCh
            order = {
                { 1, 16035, 5 }, -- 10-14 concussion
                { 1, 16578, 3 }, -- 15-17 elemental-alacrity
                { 1, 16038, 3 }, -- 18-20 call-of-flame
                { 1, 16164, 1 }, -- 21 elemental-focus
                { 1, 16039, 3 }, -- 22-24 convection
                { 1, 29062, 3 }, -- 25-27 eye-of-the-storm
                { 1, 16039, 5 }, -- 28-29 convection
                { 1, 16120, 1 }, -- 30 call-of-thunder
                { 1, 408438, 3 }, -- 31-33 lightning-overload
                { 1, 16086, 1 }, -- 34 trial-by-fire
                { 1, 16089, 5 }, -- 35-39 elemental-fury
                { 1, 16166, 1 }, -- 40 lightning-mastery
                { 3, 16179, 5 }, -- 41-45 tidal-focus
                { 3, 1223033, 3 }, -- 46-48 mindfulness
                { 2, 16255, 4 }, -- 49-52 thundering-strikes
                { 1, 16086, 2 }, -- 53 trial-by-fire
                { 2, 16255, 5 }, -- 54 thundering-strikes
                { 2, 17485, 5 }, -- 55-59 ancestral-knowledge
                { 2, 1223030, 1 }, -- 60 shamanistic-focus
            },
        },
        { name = "RAID", -- 31/4/16
            -- https://www.wowhead.com/forever/talent-calc/shaman/vgakgd5500331013001351-04-053150001001_t0/0BEffgfaaaKaapQjRs2BCeejeeedn1bbbb
            order = {
                { 1, 16035, 5 }, -- 10-14 concussion
                { 1, 16578, 3 }, -- 15-17 elemental-alacrity
                { 1, 16038, 2 }, -- 18-19 call-of-flame
                { 1, 16164, 1 }, -- 20 elemental-focus
                { 1, 16038, 3 }, -- 21 call-of-flame
                { 1, 16039, 3 }, -- 22-24 convection
                { 1, 29062, 3 }, -- 25-27 eye-of-the-storm
                { 1, 16039, 5 }, -- 28-29 convection
                { 1, 16120, 1 }, -- 30 call-of-thunder
                { 1, 408438, 3 }, -- 31-33 lightning-overload
                { 1, 16086, 1 }, -- 34 trial-by-fire
                { 1, 16089, 5 }, -- 35-39 elemental-fury
                { 1, 16166, 1 }, -- 40 lightning-mastery
                { 3, 16179, 5 }, -- 41-45 tidal-focus
                { 3, 1223033, 3 }, -- 46-48 mindfulness
                { 3, 16173, 2 }, -- 49-50 totemic-focus
                { 3, 408510, 1 }, -- 51 water-shield
                { 3, 16173, 5 }, -- 52-54 totemic-focus
                { 3, 29187, 1 }, -- 55 natural-grace
                { 3, 16190, 1 }, -- 56 mana-tide-totem
                { 2, 16255, 4 }, -- 57-60 thundering-strikes
            },
        },
        { name = "PVP", -- 33/17/1
            -- https://www.wowhead.com/forever/talent-calc/shaman/vgakgd5500331003121351-2502020130002-01_t0/0BEFg1BA0aaaKmapQnrrnarrr1D2b0s1fhJfP
            order = {
                { 1, 16035, 5 }, -- 10-14 concussion
                { 1, 16578, 3 }, -- 15-17 elemental-alacrity
                { 1, 16038, 3 }, -- 18-20 call-of-flame
                { 1, 16164, 1 }, -- 21 elemental-focus
                { 2, 16255, 5 }, -- 22-26 thundering-strikes
                { 2, 16043, 2 }, -- 27-28 earths-grasp
                { 1, 16039, 3 }, -- 29-31 convection
                { 1, 29062, 3 }, -- 32-34 eye-of-the-storm
                { 1, 1222988, 1 }, -- 35 earthbound
                { 1, 16039, 4 }, -- 36 convection
                { 1, 16120, 1 }, -- 37 call-of-thunder
                { 1, 408438, 3 }, -- 38-40 lightning-overload
                { 1, 28999, 1 }, -- 41 elemental-reach
                { 1, 16089, 2 }, -- 42-43 elemental-fury
                { 1, 28999, 2 }, -- 44 elemental-reach
                { 1, 16039, 5 }, -- 45 convection
                { 1, 16089, 5 }, -- 46-48 elemental-fury
                { 2, 16258, 2 }, -- 49-50 guardian-totems
                { 3, 16179, 1 }, -- 51 tidal-focus
                { 1, 16166, 1 }, -- 52 lightning-mastery
                { 2, 16261, 1 }, -- 53 improved-lightning-shield
                { 2, 1223030, 1 }, -- 54 shamanistic-focus
                { 2, 16254, 3 }, -- 55-57 anticipation
                { 2, 16261, 2 }, -- 58 improved-lightning-shield
                { 2, 16262, 2 }, -- 59-60 improved-ghost-wolf
            },
        },
    },
    [2] = {
        { name = "DUNGEON", -- 17/26/8
            -- https://www.wowhead.com/forever/talent-calc/shaman/vgakgd053303102-05303031002121221-053_t0/1BEcchGcnPmmSRqt2BC0BFCgdddJ
            order = {
                { 2, 16255, 5 }, -- 10-14 thundering-strikes
                { 2, 415140, 3 }, -- 15-17 mental-dexterity
                { 2, 17485, 2 }, -- 18-19 ancestral-knowledge
                { 2, 1223030, 1 }, -- 20 shamanistic-focus
                { 2, 16266, 3 }, -- 21-23 elemental-weapons
                { 2, 17485, 3 }, -- 24 ancestral-knowledge
                { 2, 17364, 1 }, -- 25 stormstrike
                { 2, 16262, 2 }, -- 26-27 improved-ghost-wolf
                { 2, 16256, 2 }, -- 28-29 flurry
                { 2, 1223031, 2 }, -- 30-31 improved-stormstrike
                { 2, 30812, 2 }, -- 32-33 mental-quickness
                { 2, 16268, 1 }, -- 34 spirit-weapons
                { 2, 408498, 1 }, -- 35 maelstrom-weapon
                { 3, 16179, 5 }, -- 36-40 tidal-focus
                { 3, 1223033, 3 }, -- 41-43 mindfulness
                { 1, 16035, 5 }, -- 44-48 concussion
                { 1, 16038, 3 }, -- 49-51 call-of-flame
                { 1, 30160, 3 }, -- 52-54 elemental-devastation
                { 1, 16164, 1 }, -- 55 elemental-focus
                { 1, 16040, 3 }, -- 56-58 reverberation
                { 1, 16086, 2 }, -- 59-60 trial-by-fire
            },
        },
        { name = "RAID", -- 17/34/0
            -- https://www.wowhead.com/forever/talent-calc/shaman/vgakgd053303102-053030310051212251_t0/1BEcchGcMnPSRqTv0BFCgdddJ
            order = {
                { 2, 16255, 5 }, -- 10-14 thundering-strikes
                { 2, 415140, 3 }, -- 15-17 mental-dexterity
                { 2, 17485, 2 }, -- 18-19 ancestral-knowledge
                { 2, 1223030, 1 }, -- 20 shamanistic-focus
                { 2, 16266, 3 }, -- 21-23 elemental-weapons
                { 2, 17485, 3 }, -- 24 ancestral-knowledge
                { 2, 16256, 5 }, -- 25-29 flurry
                { 2, 17364, 1 }, -- 30 stormstrike
                { 2, 16262, 2 }, -- 31-32 improved-ghost-wolf
                { 2, 1223031, 2 }, -- 33-34 improved-stormstrike
                { 2, 30812, 2 }, -- 35-36 mental-quickness
                { 2, 16268, 1 }, -- 37 spirit-weapons
                { 2, 408498, 5 }, -- 38-42 maelstrom-weapon
                { 2, 425336, 1 }, -- 43 rage-of-the-farseer
                { 1, 16035, 5 }, -- 44-48 concussion
                { 1, 16038, 3 }, -- 49-51 call-of-flame
                { 1, 30160, 3 }, -- 52-54 elemental-devastation
                { 1, 16164, 1 }, -- 55 elemental-focus
                { 1, 16040, 3 }, -- 56-58 reverberation
                { 1, 16086, 2 }, -- 59-60 trial-by-fire
            },
        },
        { name = "PVP", -- 18/26/7
            -- https://www.wowhead.com/forever/talent-calc/shaman/vgakgd05350310001-2502300130212122-050002_t0/1ABDEhjjPn0BFDCgm2BF1jmSRqm
            order = {
                { 2, 16043, 2 }, -- 10-11 earths-grasp
                { 2, 16255, 5 }, -- 12-16 thundering-strikes
                { 2, 16258, 2 }, -- 17-18 guardian-totems
                { 2, 415140, 3 }, -- 19-21 mental-dexterity
                { 2, 1223030, 1 }, -- 22 shamanistic-focus
                { 2, 16254, 2 }, -- 23-24 anticipation
                { 2, 16262, 2 }, -- 25-26 improved-ghost-wolf
                { 2, 17364, 1 }, -- 27 stormstrike
                { 1, 16035, 5 }, -- 28-32 concussion
                { 1, 16038, 3 }, -- 33-35 call-of-flame
                { 1, 16040, 5 }, -- 36-40 reverberation
                { 1, 30160, 3 }, -- 41-43 elemental-devastation
                { 1, 16164, 1 }, -- 44 elemental-focus
                { 1, 1222988, 1 }, -- 45 earthbound
                { 3, 16179, 5 }, -- 46-50 tidal-focus
                { 3, 16184, 2 }, -- 51-52 improved-reincarnation
                { 2, 16254, 3 }, -- 53 anticipation
                { 2, 16256, 1 }, -- 54 flurry
                { 2, 1223031, 2 }, -- 55-56 improved-stormstrike
                { 2, 30812, 2 }, -- 57-58 mental-quickness
                { 2, 16268, 1 }, -- 59 spirit-weapons
                { 2, 16256, 2 }, -- 60 flurry
            },
        },
    },
    [3] = {
        { name = "RAID_DUNGEON", -- 0/17/34
            -- https://www.wowhead.com/forever/talent-calc/shaman/vgakgd-2552000100002-5330003315013151_t0/2ACbbHjGKnqPRs1BC2b1DhAP
            order = {
                { 3, 16182, 5 }, -- 10-14 improved-healing-wave
                { 3, 1223033, 3 }, -- 15-17 mindfulness
                { 3, 16179, 2 }, -- 18-19 tidal-focus
                { 3, 16181, 3 }, -- 20-22 healing-focus
                { 3, 408510, 1 }, -- 23 water-shield
                { 3, 16176, 3 }, -- 24-26 ancestral-healing
                { 3, 16194, 5 }, -- 27-31 tidal-mastery
                { 3, 16190, 1 }, -- 32 mana-tide-totem
                { 3, 16188, 1 }, -- 33 natures-swiftness
                { 3, 29206, 3 }, -- 34-36 healing-way
                { 3, 16178, 5 }, -- 37-41 purification
                { 3, 408521, 1 }, -- 42 riptide
                { 2, 16255, 5 }, -- 43-47 thundering-strikes
                { 2, 17485, 5 }, -- 48-52 ancestral-knowledge
                { 3, 16179, 3 }, -- 53 tidal-focus
                { 2, 16258, 2 }, -- 54-55 guardian-totems
                { 2, 1223030, 1 }, -- 56 shamanistic-focus
                { 2, 16043, 2 }, -- 57-58 earths-grasp
                { 2, 16262, 2 }, -- 59-60 improved-ghost-wolf
            },
        },
        { name = "RAID_TOTEMS", -- 0/10/41
            -- https://www.wowhead.com/forever/talent-calc/shaman/vgakgd-055-5530003315513151_t0/2ACbbHjGKnqPRs1BC2Mbbb
            order = {
                { 3, 16182, 5 }, -- 10-14 improved-healing-wave
                { 3, 1223033, 3 }, -- 15-17 mindfulness
                { 3, 16179, 2 }, -- 18-19 tidal-focus
                { 3, 16181, 3 }, -- 20-22 healing-focus
                { 3, 408510, 1 }, -- 23 water-shield
                { 3, 16176, 3 }, -- 24-26 ancestral-healing
                { 3, 16194, 5 }, -- 27-31 tidal-mastery
                { 3, 16190, 1 }, -- 32 mana-tide-totem
                { 3, 16188, 1 }, -- 33 natures-swiftness
                { 3, 29206, 3 }, -- 34-36 healing-way
                { 3, 16178, 5 }, -- 37-41 purification
                { 3, 408521, 1 }, -- 42 riptide
                { 2, 16255, 5 }, -- 43-47 thundering-strikes
                { 2, 17485, 5 }, -- 48-52 ancestral-knowledge
                { 3, 16187, 5 }, -- 53-57 restorative-totems
                { 3, 16179, 5 }, -- 58-60 tidal-focus
            },
        },
        { name = "PVP", -- 0/17/34
            -- https://www.wowhead.com/forever/talent-calc/shaman/vgakgd-2552000100002-5330003315013151_t0/2ACbbHjggkkkknqPrrrr1BC2b1AhDP2srgk
            order = {
                { 3, 16182, 5 }, -- 10-14 improved-healing-wave
                { 3, 1223033, 3 }, -- 15-17 mindfulness
                { 3, 16179, 2 }, -- 18-19 tidal-focus
                { 3, 16181, 3 }, -- 20-22 healing-focus
                { 3, 408510, 1 }, -- 23 water-shield
                { 3, 16176, 2 }, -- 24-25 ancestral-healing
                { 3, 16194, 4 }, -- 26-29 tidal-mastery
                { 3, 16190, 1 }, -- 30 mana-tide-totem
                { 3, 16188, 1 }, -- 31 natures-swiftness
                { 3, 29206, 3 }, -- 32-34 healing-way
                { 3, 16178, 4 }, -- 35-38 purification
                { 2, 16255, 5 }, -- 39-43 thundering-strikes
                { 2, 17485, 5 }, -- 44-48 ancestral-knowledge
                { 3, 16179, 3 }, -- 49 tidal-focus
                { 2, 16043, 2 }, -- 50-51 earths-grasp
                { 2, 1223030, 1 }, -- 52 shamanistic-focus
                { 2, 16258, 2 }, -- 53-54 guardian-totems
                { 2, 16262, 2 }, -- 55-56 improved-ghost-wolf
                { 3, 408521, 1 }, -- 57 riptide
                { 3, 16178, 5 }, -- 58 purification
                { 3, 16176, 3 }, -- 59 ancestral-healing
                { 3, 16194, 5 }, -- 60 tidal-mastery
            },
        },
    },
}

ns.Talents.WARLOCK = {
    [1] = {
        { name = "DUNGEON", -- 30/0/21, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/warlock/vgakgd2550001013520105--0550205103_t0
            order = {
                { 1, 17810, 5 }, -- 10-14 improved-corruption
                { 1, 18182, 2 }, -- 15-16 improved-life-tap
                { 1, 18174, 5 }, -- 17-21 suppression
                { 1, 18827, 1 }, -- 22 improved-bane-of-agony
                { 1, 18288, 1 }, -- 23 amplify-curse
                { 1, 427712, 3 }, -- 24-26 pandemic
                { 1, 18094, 2 }, -- 27-28 nightfall
                { 1, 1310949, 5 }, -- 29-33 malevolence
                { 1, 18265, 1 }, -- 34 siphon-life
                { 1, 18271, 5 }, -- 35-39 shadow-mastery
                { 3, 17793, 5 }, -- 40-44 improved-shadow-bolt
                { 3, 17788, 5 }, -- 45-49 bane
                { 3, 17778, 2 }, -- 50-51 cataclysm
                { 3, 17959, 5 }, -- 52-56 ruin
                { 3, 17877, 1 }, -- 57 shadowburn
                { 3, 17927, 3 }, -- 58-60 agonizing-flames
            },
        },
        { name = "RAID", -- 35/11/5, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/warlock/vgakgd25500020135201351-0050203001-05_t0
            order = {
                { 1, 17810, 5 }, -- 10-14 improved-corruption
                { 1, 18182, 2 }, -- 15-16 improved-life-tap
                { 1, 18174, 5 }, -- 17-21 suppression
                { 1, 18827, 2 }, -- 22-23 improved-bane-of-agony
                { 1, 18288, 1 }, -- 24 amplify-curse
                { 1, 427712, 3 }, -- 25-27 pandemic
                { 1, 18094, 2 }, -- 28-29 nightfall
                { 1, 1310949, 5 }, -- 30-34 malevolence
                { 1, 18265, 1 }, -- 35 siphon-life
                { 1, 17804, 3 }, -- 36-38 soul-siphon
                { 1, 18271, 5 }, -- 39-43 shadow-mastery
                { 1, 1316697, 1 }, -- 44 wrack
                { 2, 18697, 5 }, -- 45-49 demonic-embrace
                { 2, 1235316, 2 }, -- 50-51 demonic-aegis
                { 2, 18731, 3 }, -- 52-54 fel-vitality
                { 2, 18788, 1 }, -- 55 demonic-sacrifice
                { 3, 17793, 5 }, -- 56-60 improved-shadow-bolt
            },
        },
        { name = "PVP", -- 30/21/0, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/warlock/vgakgd2252002013421105-0050233201201101_t0
            order = {
                { 1, 17810, 5 }, -- 10-14 improved-corruption
                { 1, 18182, 2 }, -- 15-16 improved-life-tap
                { 1, 18174, 2 }, -- 17-18 suppression
                { 1, 18218, 2 }, -- 19-20 grim-reach
                { 1, 18827, 2 }, -- 21-22 improved-bane-of-agony
                { 1, 18288, 1 }, -- 23 amplify-curse
                { 1, 427712, 3 }, -- 24-26 pandemic
                { 1, 18094, 2 }, -- 27-28 nightfall
                { 1, 1310949, 4 }, -- 29-32 malevolence
                { 1, 18223, 1 }, -- 33 curse-of-exhaustion
                { 1, 18265, 1 }, -- 34 siphon-life
                { 1, 18271, 5 }, -- 35-39 shadow-mastery
                { 2, 18697, 5 }, -- 40-44 demonic-embrace
                { 2, 18705, 3 }, -- 45-47 improved-voidwalker
                { 2, 1235316, 2 }, -- 48-49 demonic-aegis
                { 2, 18731, 3 }, -- 50-52 fel-vitality
                { 2, 1225214, 2 }, -- 53-54 demonic-energies
                { 2, 18788, 1 }, -- 55 demonic-sacrifice
                { 2, 18709, 2 }, -- 56-57 master-summoner
                { 2, 18708, 1 }, -- 58 fel-domination
                { 2, 1293695, 1 }, -- 59 demonic-brand
                { 2, 19028, 1 }, -- 60 soul-link
            },
        },
    },
    [2] = {
        { name = "RAID_DUNGEON", -- 2/31/18, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/warlock/vgakgd011-0305003201220301351-0050055003_t0
            order = {
                { 2, 18694, 3 }, -- 10-12 improved-imp
                { 2, 18769, 5 }, -- 13-17 unholy-power
                { 2, 18731, 3 }, -- 18-20 fel-vitality
                { 2, 1225214, 2 }, -- 21-22 demonic-energies
                { 2, 18788, 1 }, -- 23 demonic-sacrifice
                { 2, 18709, 2 }, -- 24-25 master-summoner
                { 2, 440870, 2 }, -- 26-27 decimation
                { 2, 1293695, 3 }, -- 28-30 demonic-brand
                { 2, 19028, 1 }, -- 31 soul-link
                { 2, 412732, 3 }, -- 32-34 demonic-knowledge
                { 2, 23785, 5 }, -- 35-39 master-demonologist
                { 2, 425464, 1 }, -- 40 demonic-pact
                { 3, 17788, 5 }, -- 41-45 bane
                { 3, 18119, 5 }, -- 46-50 aftermath
                { 3, 17959, 5 }, -- 51-55 ruin
                { 3, 17927, 3 }, -- 56-58 agonizing-flames
                { 1, 17810, 1 }, -- 59 improved-corruption
                { 1, 18174, 1 }, -- 60 suppression
            },
        },
        { name = "PVP", -- 20/31/0, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/warlock/vgakgd0052030313021-0050233201201131151_t0
            order = {
                { 2, 18697, 5 }, -- 10-14 demonic-embrace
                { 2, 18705, 3 }, -- 15-17 improved-voidwalker
                { 2, 1235316, 2 }, -- 18-19 demonic-aegis
                { 2, 18731, 3 }, -- 20-22 fel-vitality
                { 2, 1225214, 2 }, -- 23-24 demonic-energies
                { 2, 18788, 1 }, -- 25 demonic-sacrifice
                { 2, 18709, 2 }, -- 26-27 master-summoner
                { 2, 18708, 1 }, -- 28 fel-domination
                { 2, 1293695, 1 }, -- 29 demonic-brand
                { 2, 19028, 1 }, -- 30 soul-link
                { 2, 1225217, 3 }, -- 31-33 improved-felhunter
                { 2, 412732, 1 }, -- 34 demonic-knowledge
                { 2, 23785, 5 }, -- 35-39 master-demonologist
                { 2, 425464, 1 }, -- 40 demonic-pact
                { 1, 17810, 5 }, -- 41-45 improved-corruption
                { 1, 403511, 3 }, -- 46-48 improved-drains
                { 1, 18218, 2 }, -- 49-50 grim-reach
                { 1, 17783, 3 }, -- 51-53 fel-concentration
                { 1, 18288, 1 }, -- 54 amplify-curse
                { 1, 427712, 3 }, -- 55-57 pandemic
                { 1, 18094, 2 }, -- 58-59 nightfall
                { 1, 18223, 1 }, -- 60 curse-of-exhaustion
            },
        },
    },
    [3] = {
        { name = "DUNGEON", -- 14/4/33, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/warlock/vgakgd2350000013-0004-0050355103101351_t0
            order = {
                { 3, 17788, 5 }, -- 10-14 bane
                { 3, 17778, 3 }, -- 15-17 cataclysm
                { 3, 18119, 5 }, -- 18-22 aftermath
                { 3, 17959, 5 }, -- 23-27 ruin
                { 3, 17877, 1 }, -- 28 shadowburn
                { 3, 1293817, 1 }, -- 29 conflagrate
                { 3, 17927, 3 }, -- 30-32 agonizing-flames
                { 3, 1225228, 1 }, -- 33 bane-of-havoc
                { 3, 412751, 3 }, -- 34-36 fire-and-brimstone
                { 3, 426316, 5 }, -- 37-41 shadow-and-flame
                { 3, 412758, 1 }, -- 42 incinerate
                { 1, 17810, 5 }, -- 43-47 improved-corruption
                { 1, 18182, 2 }, -- 48-49 improved-life-tap
                { 1, 18174, 3 }, -- 50-52 suppression
                { 1, 18288, 1 }, -- 53 amplify-curse
                { 1, 427712, 3 }, -- 54-56 pandemic
                { 2, 18769, 4 }, -- 57-60 unholy-power
            },
        },
        { name = "RAID", -- 14/4/33, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/warlock/vgakgd2530000013-0004-0050355103101351_t0
            order = {
                { 3, 17788, 5 }, -- 10-14 bane
                { 3, 17778, 3 }, -- 15-17 cataclysm
                { 3, 18119, 5 }, -- 18-22 aftermath
                { 3, 17959, 5 }, -- 23-27 ruin
                { 3, 17877, 1 }, -- 28 shadowburn
                { 3, 1293817, 1 }, -- 29 conflagrate
                { 3, 17927, 3 }, -- 30-32 agonizing-flames
                { 3, 1225228, 1 }, -- 33 bane-of-havoc
                { 3, 412751, 3 }, -- 34-36 fire-and-brimstone
                { 3, 426316, 5 }, -- 37-41 shadow-and-flame
                { 3, 412758, 1 }, -- 42 incinerate
                { 1, 17810, 3 }, -- 43-45 improved-corruption
                { 1, 18182, 2 }, -- 46-47 improved-life-tap
                { 1, 18174, 5 }, -- 48-52 suppression
                { 1, 18288, 1 }, -- 53 amplify-curse
                { 1, 427712, 3 }, -- 54-56 pandemic
                { 2, 18769, 4 }, -- 57-60 unholy-power
            },
        },
        { name = "PVP", -- 0/21/30, orden inventado
            -- https://www.wowhead.com/forever/talent-calc/warlock/vgakgd-1050203201221101-20550551031003_t0
            order = {
                { 3, 17788, 5 }, -- 10-14 bane
                { 3, 17917, 2 }, -- 15-16 destructive-reach
                { 3, 1225220, 5 }, -- 17-21 molten-skin
                { 3, 18119, 5 }, -- 22-26 aftermath
                { 3, 17959, 5 }, -- 27-31 ruin
                { 3, 17877, 1 }, -- 32 shadowburn
                { 3, 1293817, 1 }, -- 33 conflagrate
                { 3, 17927, 3 }, -- 34-36 agonizing-flames
                { 3, 412751, 3 }, -- 37-39 fire-and-brimstone
                { 2, 18697, 5 }, -- 40-44 demonic-embrace
                { 2, 18703, 1 }, -- 45 improved-health-funnel
                { 2, 1235316, 2 }, -- 46-47 demonic-aegis
                { 2, 18731, 3 }, -- 48-50 fel-vitality
                { 2, 1225214, 2 }, -- 51-52 demonic-energies
                { 2, 18788, 1 }, -- 53 demonic-sacrifice
                { 2, 18709, 2 }, -- 54-55 master-summoner
                { 2, 18708, 1 }, -- 56 fel-domination
                { 2, 440870, 2 }, -- 57-58 decimation
                { 2, 1293695, 1 }, -- 59 demonic-brand
                { 2, 19028, 1 }, -- 60 soul-link
            },
        },
    },
}

ns.Talents.WARRIOR = {
    [1] = {
        { name = "RAID", -- 32/17/2
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd30303213132215201-05500005002-2_t0/0ACFEHgMKpNQRt2A1B0j1CHM
            order = {
                { 1, 12282, 3 }, -- 10-12 improved-heroic-strike
                { 1, 12286, 3 }, -- 13-15 improved-rend
                { 1, 12290, 2 }, -- 16-17 improved-overpower
                { 1, 12295, 3 }, -- 18-20 improved-tactical-mastery
                { 1, 12834, 3 }, -- 21-23 deep-wounds
                { 1, 12296, 1 }, -- 24 anger-management
                { 1, 16493, 2 }, -- 25-26 impale
                { 1, 12163, 3 }, -- 27-29 two-handed-weapon-specialization
                { 1, 12292, 1 }, -- 30 sweeping-strikes
                { 1, 1289682, 2 }, -- 31-32 bloodthrill
                { 1, 1290261, 5 }, -- 33-37 weaponmaster
                { 1, 12862, 2 }, -- 38-39 improved-slam
                { 1, 12294, 1 }, -- 40 mortal-strike
                { 3, 12301, 2 }, -- 41-42 improved-bloodrage
                { 2, 12320, 5 }, -- 43-47 cruelty
                { 1, 1310222, 1 }, -- 48 spearing-strike
                { 2, 1323964, 5 }, -- 49-53 lingering-rage
                { 2, 12317, 5 }, -- 54-58 enrage
                { 2, 20502, 2 }, -- 59-60 improved-execute
            },
        },
        { name = "PVP", -- 35/16/0
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd03303213132215231-55000105_t0/0CbbFEgHbMKjNQSpt1BAfH0R
            order = {
                { 1, 12286, 3 }, -- 10-12 improved-rend
                { 1, 16462, 2 }, -- 13-14 deflection
                { 1, 12290, 2 }, -- 15-16 improved-overpower
                { 1, 12295, 3 }, -- 17-19 improved-tactical-mastery
                { 1, 12296, 1 }, -- 20 anger-management
                { 1, 12834, 3 }, -- 21-23 deep-wounds
                { 1, 16462, 3 }, -- 24 deflection
                { 1, 16493, 2 }, -- 25-26 impale
                { 1, 12163, 3 }, -- 27-29 two-handed-weapon-specialization
                { 1, 1310222, 1 }, -- 30 spearing-strike
                { 1, 1289682, 2 }, -- 31-32 bloodthrill
                { 1, 1290261, 5 }, -- 33-37 weaponmaster
                { 1, 12289, 3 }, -- 38-40 improved-hamstring
                { 1, 12292, 1 }, -- 41 sweeping-strikes
                { 1, 12294, 1 }, -- 42 mortal-strike
                { 2, 12320, 5 }, -- 43-47 cruelty
                { 2, 12321, 5 }, -- 48-52 booming-voice
                { 2, 12323, 1 }, -- 53 piercing-howl
                { 2, 12317, 5 }, -- 54-58 enrage
                { 1, 12862, 2 }, -- 59-60 improved-slam
            },
        },
    },
    [2] = {
        { name = "DUNGEON", -- 17/34/0
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd30303213002-051530055120100231_t0/0CaaEafHgfM1BDEhhJkphhhSTvMc
            order = {
                { 1, 12286, 3 }, -- 10-12 improved-rend
                { 1, 12282, 2 }, -- 13-14 improved-heroic-strike
                { 1, 12295, 3 }, -- 15-17 improved-tactical-mastery
                { 1, 12282, 3 }, -- 18 improved-heroic-strike
                { 1, 12290, 1 }, -- 19 improved-overpower
                { 1, 12834, 3 }, -- 20-22 deep-wounds
                { 1, 12296, 1 }, -- 23 anger-management
                { 1, 12290, 2 }, -- 24 improved-overpower
                { 1, 16493, 2 }, -- 25-26 impale
                { 2, 12320, 5 }, -- 27-31 cruelty
                { 2, 12322, 5 }, -- 32-36 unbridled-wrath
                { 2, 1323963, 3 }, -- 37-39 furious-precision
                { 2, 12317, 2 }, -- 40-41 enrage
                { 2, 23584, 5 }, -- 42-46 dual-wield-specialization
                { 2, 1329555, 1 }, -- 47 reckless-swings
                { 2, 12328, 1 }, -- 48 death-wish
                { 2, 12317, 5 }, -- 49-51 enrage
                { 2, 1310315, 2 }, -- 52-53 improved-whirlwind
                { 2, 12319, 3 }, -- 54-56 flurry
                { 2, 23881, 1 }, -- 57 bloodthirst
                { 2, 20502, 2 }, -- 58-59 improved-execute
                { 2, 1323964, 1 }, -- 60 lingering-rage
            },
        },
        { name = "RAID", -- 17/34/0
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd30303213002-050530045122100231_t0/0CaaEafHgfM1BDEhhJkMpNSTvhh
            order = {
                { 1, 12286, 3 }, -- 10-12 improved-rend
                { 1, 12282, 2 }, -- 13-14 improved-heroic-strike
                { 1, 12295, 3 }, -- 15-17 improved-tactical-mastery
                { 1, 12282, 3 }, -- 18 improved-heroic-strike
                { 1, 12290, 1 }, -- 19 improved-overpower
                { 1, 12834, 3 }, -- 20-22 deep-wounds
                { 1, 12296, 1 }, -- 23 anger-management
                { 1, 12290, 2 }, -- 24 improved-overpower
                { 1, 16493, 2 }, -- 25-26 impale
                { 2, 12320, 5 }, -- 27-31 cruelty
                { 2, 12322, 5 }, -- 32-36 unbridled-wrath
                { 2, 1323963, 3 }, -- 37-39 furious-precision
                { 2, 12317, 2 }, -- 40-41 enrage
                { 2, 23584, 5 }, -- 42-46 dual-wield-specialization
                { 2, 1329555, 1 }, -- 47 reckless-swings
                { 2, 20502, 2 }, -- 48-49 improved-execute
                { 2, 12328, 1 }, -- 50 death-wish
                { 2, 20500, 2 }, -- 51-52 improved-berserker-rage
                { 2, 1310315, 2 }, -- 53-54 improved-whirlwind
                { 2, 12319, 3 }, -- 55-57 flurry
                { 2, 23881, 1 }, -- 58 bloodthirst
                { 2, 12317, 4 }, -- 59-60 enrage
            },
        },
        { name = "PVP", -- 17/34/0
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd03303213002-550011350102122231_t0/0CbbEFHgbM1BAfGekhhhhQRNpTvSh
            order = {
                { 1, 12286, 3 }, -- 10-12 improved-rend
                { 1, 16462, 2 }, -- 13-14 deflection
                { 1, 12295, 3 }, -- 15-17 improved-tactical-mastery
                { 1, 12290, 2 }, -- 18-19 improved-overpower
                { 1, 12834, 3 }, -- 20-22 deep-wounds
                { 1, 12296, 1 }, -- 23 anger-management
                { 1, 16462, 3 }, -- 24 deflection
                { 1, 16493, 2 }, -- 25-26 impale
                { 2, 12320, 5 }, -- 27-31 cruelty
                { 2, 12321, 5 }, -- 32-36 booming-voice
                { 2, 12323, 1 }, -- 37 piercing-howl
                { 2, 16487, 3 }, -- 38-40 blood-craze
                { 2, 1323963, 1 }, -- 41 furious-precision
                { 2, 1329555, 1 }, -- 42 reckless-swings
                { 2, 12317, 4 }, -- 43-46 enrage
                { 2, 1323967, 2 }, -- 47-48 gore-drinker
                { 2, 20504, 2 }, -- 49-50 improved-intercept
                { 2, 20500, 2 }, -- 51-52 improved-berserker-rage
                { 2, 12328, 1 }, -- 53 death-wish
                { 2, 12319, 3 }, -- 54-56 flurry
                { 2, 23881, 1 }, -- 57 bloodthirst
                { 2, 1310315, 2 }, -- 58-59 improved-whirlwind
                { 2, 12317, 5 }, -- 60 enrage
            },
        },
    },
    [3] = {
        { name = "DUNGEON", -- 4/15/32
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd04-05050005-050233120301021351_t0/2BEffHfkknkgddrSqTvq1BDH0bbbb
            order = {
                { 3, 12298, 5 }, -- 10-14 shield-specialization
                { 3, 12797, 3 }, -- 15-17 improved-revenge
                { 3, 12287, 2 }, -- 18-19 improved-thunder-clap
                { 3, 1310316, 2 }, -- 20-21 master-of-defense
                { 3, 12287, 3 }, -- 22 improved-thunder-clap
                { 3, 12792, 2 }, -- 23-24 defiance
                { 3, 1310317, 1 }, -- 25 vanguard
                { 3, 12792, 3 }, -- 26 defiance
                { 3, 12975, 1 }, -- 27 last-stand
                { 3, 12297, 2 }, -- 28-29 anticipation
                { 3, 12809, 1 }, -- 30 concussion-blow
                { 3, 29787, 3 }, -- 31-33 focused-rage
                { 3, 12312, 1 }, -- 34 improved-shield-wall
                { 3, 16538, 5 }, -- 35-39 bastion
                { 3, 23922, 1 }, -- 40 shield-slam
                { 3, 12312, 2 }, -- 41 improved-shield-wall
                { 2, 12320, 5 }, -- 42-46 cruelty
                { 2, 12322, 5 }, -- 47-51 unbridled-wrath
                { 2, 12317, 5 }, -- 52-56 enrage
                { 1, 16462, 4 }, -- 57-60 deflection
            },
        },
        { name = "RAID", -- 4/15/32
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd04-05050005-050530120301021351_t0/2BEddHgKndddQrssTv1BDH0bbbb2s
            order = {
                { 3, 12298, 5 }, -- 10-14 shield-specialization
                { 3, 12797, 3 }, -- 15-17 improved-revenge
                { 3, 12297, 2 }, -- 18-19 anticipation
                { 3, 1310316, 2 }, -- 20-21 master-of-defense
                { 3, 12975, 1 }, -- 22 last-stand
                { 3, 12792, 3 }, -- 23-25 defiance
                { 3, 1310317, 1 }, -- 26 vanguard
                { 3, 12297, 5 }, -- 27-29 anticipation
                { 3, 12312, 2 }, -- 30-31 improved-shield-wall
                { 3, 12809, 1 }, -- 32 concussion-blow
                { 3, 29787, 2 }, -- 33-34 focused-rage
                { 3, 16538, 5 }, -- 35-39 bastion
                { 3, 23922, 1 }, -- 40 shield-slam
                { 2, 12320, 5 }, -- 41-45 cruelty
                { 2, 12322, 5 }, -- 46-50 unbridled-wrath
                { 2, 12317, 5 }, -- 51-55 enrage
                { 1, 16462, 4 }, -- 56-59 deflection
                { 3, 29787, 3 }, -- 60 focused-rage
            },
        },
        { name = "RAID_IMPALE", -- 17/2/32
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd35301003002-02-050530120301021351_t0/2BEddHgKndddQrssTv0BCeaH1bb0aaM2s
            order = {
                { 3, 12298, 5 }, -- 10-14 shield-specialization
                { 3, 12797, 3 }, -- 15-17 improved-revenge
                { 3, 12297, 2 }, -- 18-19 anticipation
                { 3, 1310316, 2 }, -- 20-21 master-of-defense
                { 3, 12975, 1 }, -- 22 last-stand
                { 3, 12792, 3 }, -- 23-25 defiance
                { 3, 1310317, 1 }, -- 26 vanguard
                { 3, 12297, 5 }, -- 27-29 anticipation
                { 3, 12312, 2 }, -- 30-31 improved-shield-wall
                { 3, 12809, 1 }, -- 32 concussion-blow
                { 3, 29787, 2 }, -- 33-34 focused-rage
                { 3, 16538, 5 }, -- 35-39 bastion
                { 3, 23922, 1 }, -- 40 shield-slam
                { 1, 16462, 5 }, -- 41-45 deflection
                { 1, 12286, 3 }, -- 46-48 improved-rend
                { 1, 12295, 1 }, -- 49 improved-tactical-mastery
                { 1, 12282, 1 }, -- 50 improved-heroic-strike
                { 1, 12834, 3 }, -- 51-53 deep-wounds
                { 2, 12320, 2 }, -- 54-55 cruelty
                { 1, 12282, 3 }, -- 56-57 improved-heroic-strike
                { 1, 16493, 2 }, -- 58-59 impale
                { 3, 29787, 3 }, -- 60 focused-rage
            },
        },
        { name = "RAID_FURY_PROT", -- 3/31/17
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd3-050501350122120031-050230120301_t0/0A1BDGHkMpQfTNv2BEddgHKn
            order = {
                { 1, 12282, 3 }, -- 10-12 improved-heroic-strike
                { 2, 12320, 5 }, -- 13-17 cruelty
                { 2, 12322, 5 }, -- 18-22 unbridled-wrath
                { 2, 16487, 3 }, -- 23-25 blood-craze
                { 2, 12317, 5 }, -- 26-30 enrage
                { 2, 1329555, 1 }, -- 31 reckless-swings
                { 2, 20502, 2 }, -- 32-33 improved-execute
                { 2, 12328, 1 }, -- 34 death-wish
                { 2, 1323967, 2 }, -- 35-36 gore-drinker
                { 2, 12323, 1 }, -- 37 piercing-howl
                { 2, 12319, 3 }, -- 38-40 flurry
                { 2, 20500, 2 }, -- 41-42 improved-berserker-rage
                { 2, 23881, 1 }, -- 43 bloodthirst
                { 3, 12298, 5 }, -- 44-48 shield-specialization
                { 3, 12797, 3 }, -- 49-51 improved-revenge
                { 3, 12297, 2 }, -- 52-53 anticipation
                { 3, 12975, 1 }, -- 54 last-stand
                { 3, 1310316, 2 }, -- 55-56 master-of-defense
                { 3, 12792, 3 }, -- 57-59 defiance
                { 3, 1310317, 1 }, -- 60 vanguard
            },
        },
        { name = "RAID_DUAL_WIELD", -- 20/31/0
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd35303013002-050530055120100031_t0/0A1BDHkMeepejjjTjjv0BCEgHM
            order = {
                { 1, 12282, 3 }, -- 10-12 improved-heroic-strike
                { 2, 12320, 5 }, -- 13-17 cruelty
                { 2, 12322, 5 }, -- 18-22 unbridled-wrath
                { 2, 12317, 5 }, -- 23-27 enrage
                { 2, 1329555, 1 }, -- 28 reckless-swings
                { 2, 20502, 2 }, -- 29-30 improved-execute
                { 2, 1323963, 2 }, -- 31-32 furious-precision
                { 2, 12328, 1 }, -- 33 death-wish
                { 2, 1323963, 3 }, -- 34 furious-precision
                { 2, 23584, 3 }, -- 35-37 dual-wield-specialization
                { 2, 12319, 3 }, -- 38-40 flurry
                { 2, 23584, 5 }, -- 41-42 dual-wield-specialization
                { 2, 23881, 1 }, -- 43 bloodthirst
                { 1, 16462, 5 }, -- 44-48 deflection
                { 1, 12286, 3 }, -- 49-51 improved-rend
                { 1, 12295, 3 }, -- 52-54 improved-tactical-mastery
                { 1, 12296, 1 }, -- 55 anger-management
                { 1, 12834, 3 }, -- 56-58 deep-wounds
                { 1, 16493, 2 }, -- 59-60 impale
            },
        },
        { name = "PVP", -- 0/19/32
            -- https://www.wowhead.com/forever/talent-calc/warrior/vgakgd-05050135-055030123001201351_t0/1B2BCEgHJnPSrTv1DGHf
            order = {
                { 2, 12320, 5 }, -- 10-14 cruelty
                { 3, 12298, 5 }, -- 15-19 shield-specialization
                { 3, 12962, 5 }, -- 20-24 iron-will
                { 3, 12797, 3 }, -- 25-27 improved-revenge
                { 3, 12975, 1 }, -- 28 last-stand
                { 3, 1310316, 2 }, -- 29-30 master-of-defense
                { 3, 12313, 3 }, -- 31-33 improved-disarm
                { 3, 1310317, 1 }, -- 34 vanguard
                { 3, 12311, 2 }, -- 35-36 improved-shield-bash
                { 3, 29787, 3 }, -- 37-39 focused-rage
                { 3, 12809, 1 }, -- 40 concussion-blow
                { 3, 16538, 5 }, -- 41-45 bastion
                { 3, 23922, 1 }, -- 46 shield-slam
                { 2, 12322, 5 }, -- 47-51 unbridled-wrath
                { 2, 16487, 3 }, -- 52-54 blood-craze
                { 2, 12317, 5 }, -- 55-59 enrage
                { 2, 12323, 1 }, -- 60 piercing-howl
            },
        },
    },
}

-- Arbol de cada clase en el orden del calculador de Wowhead: { id del hechizo, rango maximo }
ns.TalentTrees = {}
ns.TalentTrees.DRUID = {
    { { 16814, 5 }, { 1223081, 5 }, { 16845, 3 }, { 16821, 2 }, { 1223082, 2 }, { 16819, 2 }, { 16918, 3 }, { 1223083, 1 }, { 5570, 1 }, { 16909, 5 }, { 16850, 2 }, { 17245, 2 }, { 16880, 1 }, { 408248, 3 }, { 408258, 5 }, { 24858, 1 } },
    { { 16934, 5 }, { 17056, 5 }, { 17002, 2 }, { 16947, 3 }, { 16940, 2 }, { 16929, 3 }, { 16966, 3 }, { 16998, 2 }, { 1238122, 1 }, { 16942, 2 }, { 16972, 3 }, { 1328617, 1 }, { 1328613, 1 }, { 16958, 2 }, { 17007, 1 }, { 1223242, 2 }, { 1223246, 5 }, { 417051, 5 }, { 407995, 1 }, { 1322605, 1 } },
    { { 17063, 5 }, { 17003, 5 }, { 17069, 5 }, { 17106, 3 }, { 16833, 3 }, { 17118, 3 }, { 17104, 5 }, { 1328621, 1 }, { 24968, 5 }, { 17111, 3 }, { 18562, 1 }, { 17116, 1 }, { 1309631, 3 }, { 17123, 2 }, { 17074, 5 }, { 408120, 1 } },
}
ns.TalentTrees.HUNTER = {
    { { 19552, 5 }, { 19583, 5 }, { 1223755, 2 }, { 19549, 3 }, { 24443, 2 }, { 19559, 2 }, { 19596, 1 }, { 19616, 5 }, { 19572, 2 }, { 19598, 5 }, { 1293241, 1 }, { 19578, 2 }, { 19577, 1 }, { 19590, 2 }, { 19621, 5 }, { 19574, 1 } },
    { { 19498, 3 }, { 19407, 5 }, { 19426, 5 }, { 1310661, 3 }, { 19416, 5 }, { 1223984, 5 }, { 415405, 2 }, { 19454, 5 }, { 415370, 1 }, { 1299346, 1 }, { 19485, 5 }, { 1223987, 2 }, { 19461, 3 }, { 19503, 1 }, { 19507, 5 }, { 1310687, 1 } },
    { { 24293, 5 }, { 19295, 5 }, { 19184, 5 }, { 19159, 2 }, { 19255, 5 }, { 19228, 3 }, { 19239, 2 }, { 19290, 3 }, { 19263, 1 }, { 19376, 2 }, { 1310627, 5 }, { 19306, 1 }, { 440529, 2 }, { 1310532, 2 }, { 1310496, 2 }, { 1317257, 1 }, { 19168, 5 }, { 1310533, 1 } },
}
ns.TalentTrees.MAGE = {
    { { 6057, 2 }, { 11237, 5 }, { 28574, 3 }, { 11210, 2 }, { 29441, 2 }, { 11213, 5 }, { 400588, 2 }, { 11247, 2 }, { 11242, 3 }, { 400574, 1 }, { 11252, 2 }, { 11255, 2 }, { 18462, 3 }, { 1326079, 1 }, { 12043, 1 }, { 11232, 5 }, { 15058, 3 }, { 12042, 1 } },
    { { 18459, 5 }, { 11069, 5 }, { 11119, 5 }, { 11100, 2 }, { 11103, 3 }, { 11083, 3 }, { 11108, 3 }, { 11366, 1 }, { 11078, 2 }, { 11095, 3 }, { 11094, 2 }, { 400624, 1 }, { 29074, 3 }, { 11115, 3 }, { 11113, 1 }, { 11124, 3 }, { 11129, 1 } },
    { { 11189, 2 }, { 11070, 5 }, { 29438, 3 }, { 11207, 5 }, { 11071, 3 }, { 11165, 2 }, { 11175, 3 }, { 11160, 3 }, { 11185, 3 }, { 1312002, 1 }, { 16757, 2 }, { 11958, 1 }, { 11170, 3 }, { 11190, 3 }, { 12472, 1 }, { 400647, 2 }, { 11180, 5 }, { 11426, 1 } },
}
ns.TalentTrees.PALADIN = {
    { { 20205, 5 }, { 20262, 5 }, { 20237, 3 }, { 1310899, 2 }, { 20224, 5 }, { 429144, 2 }, { 20216, 1 }, { 20210, 5 }, { 1237268, 2 }, { 1310904, 2 }, { 426065, 2 }, { 1328548, 1 }, { 1310905, 2 }, { 1311606, 1 }, { 1328550, 2 }, { 5923, 5 }, { 1310911, 1 } },
    { { 20257, 5 }, { 20127, 5 }, { 20189, 3 }, { 20174, 2 }, { 1224697, 2 }, { 1311015, 1 }, { 20487, 3 }, { 20150, 2 }, { 20143, 5 }, { 1310994, 1 }, { 20468, 3 }, { 20096, 5 }, { 1328546, 2 }, { 20925, 1 }, { 20177, 5 }, { 1311034, 3 }, { 1328544, 1 } },
    { { 20060, 5 }, { 20101, 5 }, { 25956, 2 }, { 20117, 3 }, { 1311074, 3 }, { 9452, 3 }, { 9453, 2 }, { 20375, 1 }, { 26022, 2 }, { 9799, 2 }, { 1311087, 1 }, { 20111, 3 }, { 1328370, 2 }, { 20066, 1 }, { 20049, 3 }, { 1311084, 5 }, { 1310735, 1 } },
}
ns.TalentTrees.PRIEST = {
    { { 1309969, 5 }, { 14524, 2 }, { 1225132, 5 }, { 14523, 3 }, { 1309957, 3 }, { 18551, 5 }, { 14531, 2 }, { 14520, 3 }, { 14751, 1 }, { 14748, 3 }, { 14521, 3 }, { 14747, 3 }, { 14750, 2 }, { 402000, 1 }, { 402174, 1 }, { 425280, 5 }, { 431622, 3 }, { 10060, 1 } },
    { { 14913, 3 }, { 14908, 3 }, { 14889, 5 }, { 27900, 5 }, { 18530, 5 }, { 15237, 1 }, { 27811, 3 }, { 14892, 3 }, { 27789, 2 }, { 14912, 3 }, { 14909, 2 }, { 1328569, 1 }, { 1317006, 2 }, { 20711, 1 }, { 14901, 5 }, { 14898, 3 }, { 401859, 1 } },
    { { 15260, 5 }, { 15326, 5 }, { 15270, 5 }, { 15273, 5 }, { 15275, 2 }, { 17322, 2 }, { 15392, 2 }, { 15407, 1 }, { 1225139, 2 }, { 1326159, 5 }, { 15286, 1 }, { 15257, 3 }, { 15487, 1 }, { 1309950, 2 }, { 1310076, 2 }, { 15259, 5 }, { 15473, 1 } },
}
ns.TalentTrees.ROGUE = {
    { { 13741, 3 }, { 14144, 2 }, { 14138, 5 }, { 14156, 3 }, { 14168, 2 }, { 14165, 3 }, { 14983, 2 }, { 1329256, 1 }, { 14128, 2 }, { 16513, 5 }, { 14177, 1 }, { 14113, 5 }, { 14179, 5 }, { 1329328, 1 }, { 14174, 2 }, { 14186, 3 }, { 399956, 1 } },
    { { 14162, 3 }, { 13732, 2 }, { 13712, 5 }, { 1224716, 3 }, { 13713, 3 }, { 13705, 3 }, { 13743, 2 }, { 13742, 2 }, { 14251, 1 }, { 1329265, 2 }, { 13754, 2 }, { 1310711, 1 }, { 30919, 2 }, { 18427, 3 }, { 13715, 2 }, { 13877, 1 }, { 13960, 5 }, { 1329284, 5 }, { 13750, 1 } },
    { { 13983, 3 }, { 13958, 3 }, { 14057, 5 }, { 14082, 2 }, { 13975, 3 }, { 14079, 3 }, { 1224782, 2 }, { 13976, 3 }, { 14183, 1 }, { 14171, 3 }, { 13981, 2 }, { 14278, 1 }, { 1310728, 2 }, { 30894, 2 }, { 14185, 1 }, { 16511, 1 }, { 1329286, 5 }, { 1316709, 1 } },
}
ns.TalentTrees.SHAMAN = {
    { { 16039, 5 }, { 16035, 5 }, { 30160, 3 }, { 16040, 5 }, { 16578, 3 }, { 16038, 3 }, { 16164, 1 }, { 28996, 3 }, { 16086, 2 }, { 29062, 3 }, { 1222988, 1 }, { 28999, 2 }, { 16120, 1 }, { 408438, 3 }, { 16089, 5 }, { 16166, 1 } },
    { { 16043, 2 }, { 16255, 5 }, { 17485, 5 }, { 16258, 2 }, { 415140, 3 }, { 16261, 3 }, { 16266, 3 }, { 1223030, 1 }, { 16254, 3 }, { 16252, 5 }, { 16256, 5 }, { 17364, 1 }, { 16262, 2 }, { 16268, 1 }, { 30812, 2 }, { 1223031, 2 }, { 408498, 5 }, { 425336, 1 } },
    { { 16182, 5 }, { 16179, 5 }, { 1223033, 3 }, { 29187, 3 }, { 16173, 5 }, { 16184, 2 }, { 16176, 3 }, { 16181, 3 }, { 408510, 1 }, { 16194, 5 }, { 16187, 5 }, { 16190, 1 }, { 29206, 3 }, { 16188, 1 }, { 16178, 5 }, { 408521, 1 } },
}
ns.TalentTrees.WARLOCK = {
    { { 18182, 2 }, { 18174, 5 }, { 17810, 5 }, { 18218, 2 }, { 437032, 2 }, { 403511, 3 }, { 18827, 2 }, { 17783, 3 }, { 18288, 1 }, { 427712, 3 }, { 1310949, 5 }, { 18094, 2 }, { 18223, 1 }, { 18265, 1 }, { 17804, 3 }, { 18271, 5 }, { 1316697, 1 } },
    { { 18703, 2 }, { 18694, 3 }, { 18697, 5 }, { 18769, 5 }, { 1235316, 2 }, { 18705, 3 }, { 18731, 3 }, { 1225214, 2 }, { 18754, 3 }, { 18788, 1 }, { 18709, 2 }, { 440870, 2 }, { 18708, 1 }, { 1293695, 3 }, { 1225217, 3 }, { 19028, 1 }, { 412732, 3 }, { 23785, 5 }, { 425464, 1 } },
    { { 17917, 2 }, { 17793, 5 }, { 17788, 5 }, { 1225220, 5 }, { 17778, 3 }, { 18119, 5 }, { 17959, 5 }, { 17877, 1 }, { 18135, 3 }, { 17927, 3 }, { 1293817, 1 }, { 18073, 2 }, { 1225228, 1 }, { 412751, 3 }, { 426316, 5 }, { 412758, 1 } },
}
ns.TalentTrees.WARRIOR = {
    { { 12282, 3 }, { 16462, 5 }, { 12286, 3 }, { 12285, 2 }, { 12295, 3 }, { 12290, 2 }, { 12296, 1 }, { 12834, 3 }, { 1310222, 1 }, { 12163, 3 }, { 16493, 2 }, { 1289682, 2 }, { 12292, 1 }, { 1290261, 5 }, { 12862, 2 }, { 12289, 3 }, { 12294, 1 } },
    { { 12321, 5 }, { 12320, 5 }, { 1323964, 5 }, { 12322, 5 }, { 1323963, 3 }, { 12323, 1 }, { 16487, 3 }, { 12317, 5 }, { 23584, 5 }, { 1329555, 1 }, { 20502, 2 }, { 20500, 2 }, { 12328, 1 }, { 1323967, 2 }, { 20504, 2 }, { 1310315, 2 }, { 12319, 3 }, { 23881, 1 } },
    { { 12301, 2 }, { 12298, 5 }, { 12962, 5 }, { 12297, 5 }, { 12797, 3 }, { 12287, 3 }, { 12975, 1 }, { 1310316, 2 }, { 12313, 3 }, { 12792, 3 }, { 12308, 3 }, { 1310317, 1 }, { 12311, 2 }, { 12312, 2 }, { 12809, 1 }, { 29787, 3 }, { 16538, 5 }, { 23922, 1 } },
}
