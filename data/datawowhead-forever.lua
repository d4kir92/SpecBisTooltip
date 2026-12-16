-- By D4KiR
local _, SpecBisTooltip = ...
local BIS = {}
if SpecBisTooltip:GetBisPool() == "CLASSIC" and SpecBisTooltip:IsForever() then
    function SpecBisTooltip:GetBisTable()
        return BIS
    end
    SpecBisTooltip.LivePhase = 1
end

-- DATA FROM BIS,PVE,P1: 17.12.2026
if SpecBisTooltip:GetBisPool() == "CLASSIC" and SpecBisTooltip:IsForever() then
    BIS["CLASSIC"] = {}
    BIS["CLASSIC"]["DRUID"] = {}
    BIS["CLASSIC"]["DRUID"][1] = {
        ["BIS,PVE,P1"] = {
            [278457] = {"npc;drop=250083", "INVTYPE_HEAD"},
            [278495] = {"unknown=unknown", "INVTYPE_NECK"},
            [278607] = {"npc;drop=259867", "INVTYPE_SHOULDER"},
            [278236] = {"npc;drop=250076", "INVTYPE_CHEST"},
            [18405] = {"spell;created=22866", "INVTYPE_WAIST"},
            [278414] = {"npc;drop=250070", "INVTYPE_LEGS"},
            [278274] = {"npc;drop=257638", "INVTYPE_FEET"},
            [280208] = {"npc;drop=250079", "INVTYPE_WRIST"},
            [278552] = {"npc;drop=10184", "INVTYPE_HAND"},
            [278395] = {"unknown=unknown", "INVTYPE_FINGER"},
            [275982] = {"unknown=unknown", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [278304] = {"npc;drop=249787", "INVTYPE_TRINKET"},
            [278270] = {"npc;drop=250076", "INVTYPE_CLOAK"},
            [278229] = {"npc;drop=250077", "INVTYPE_2HWEAPON"},
            [272430] = {"npc;sold=227853", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["DRUID"][2] = {
        ["BIS,PVE,P1"] = {
            [278488] = {"unknown=unknown", "INVTYPE_HEAD"},
            [19491] = {"quest;reward=7981", "INVTYPE_NECK"},
            [271955] = {"npc;sold=263569", "INVTYPE_SHOULDER"},
            [252484] = {"spell;created=1255014", "INVTYPE_CHEST"},
            [272396] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [15065] = {"spell;created=19080", "INVTYPE_LEGS"},
            [278930] = {"npc;drop=259866", "INVTYPE_FEET"},
            [278435] = {"npc;drop=250075", "INVTYPE_WRIST"},
            [280209] = {"unknown=unknown", "INVTYPE_HAND"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [278426] = {"npc;drop=250070", "INVTYPE_FINGER"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [280065] = {"npc;drop=247207", "INVTYPE_TRINKET"},
            [278412] = {"npc;drop=250074", "INVTYPE_CLOAK"},
            [278477] = {"npc;drop=250079", "INVTYPE_2HWEAPON"},
            [220606] = {"npc;drop=221943", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["DRUID"][3] = {
        ["BIS,PVE,P1"] = {
            [278488] = {"unknown=unknown", "INVTYPE_HEAD"},
            [278323] = {"npc;drop=253861", "INVTYPE_NECK"},
            [280987] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [280988] = {"unknown=unknown", "INVTYPE_CHEST"},
            [278497] = {"npc;drop=250076", "INVTYPE_WAIST"},
            [280989] = {"unknown=unknown", "INVTYPE_LEGS"},
            [280990] = {"unknown=unknown", "INVTYPE_FEET"},
            [278300] = {"npc;drop=249787", "INVTYPE_WRIST"},
            [280991] = {"unknown=unknown", "INVTYPE_HAND"},
            [279518] = {"npc;drop=256503", "INVTYPE_FINGER"},
            [278506] = {"unknown=unknown", "INVTYPE_FINGER"},
            [10418] = {"quest;reward=3321", "INVTYPE_TRINKET"},
            [278208] = {"npc;drop=249790", "INVTYPE_TRINKET"},
            [278446] = {"npc;drop=250085", "INVTYPE_CLOAK"},
            [278228] = {"npc;drop=250075", "INVTYPE_2HWEAPON"},
            [23198] = {"npc;drop=10435", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["DRUID"][4] = {
        ["BIS,PVE,P1"] = {
            [280977] = {"unknown=unknown", "INVTYPE_HEAD"},
            [278913] = {"unknown=unknown", "INVTYPE_NECK"},
            [280976] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [280974] = {"unknown=unknown", "INVTYPE_CHEST"},
            [278272] = {"npc;drop=257638", "INVTYPE_WAIST"},
            [280971] = {"unknown=unknown", "INVTYPE_LEGS"},
            [278522] = {"unknown=unknown", "INVTYPE_FEET"},
            [278505] = {"npc;drop=250077", "INVTYPE_WRIST"},
            [280965] = {"unknown=unknown", "INVTYPE_HAND"},
            [278498] = {"unknown=unknown", "INVTYPE_FINGER"},
            [275983] = {"unknown=unknown", "INVTYPE_FINGER"},
            [272439] = {"unknown=unknown", "INVTYPE_TRINKET"},
            [19288] = {"quest;reward=7907", "INVTYPE_TRINKET"},
            [278317] = {"npc;drop=253861", "INVTYPE_CLOAK"},
            [266153] = {"unknown=unknown", "INVTYPE_2HWEAPON"},
            [279250] = {"unknown=unknown", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["HUNTER"] = {}
    BIS["CLASSIC"]["HUNTER"][1] = {
        ["BIS,PVE,P1"] = {
            [280898] = {"quest;reward=98970", "INVTYPE_HEAD"},
            [18404] = {"quest;reward=7491", "INVTYPE_NECK"},
            [280897] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [252483] = {"spell;created=1255015", "INVTYPE_CHEST"},
            [278308] = {"npc;drop=249787", "INVTYPE_WAIST"},
            [280895] = {"unknown=unknown", "INVTYPE_LEGS"},
            [280894] = {"unknown=unknown", "INVTYPE_FEET"},
            [278473] = {"object;contained=673725", "INVTYPE_WRIST"},
            [280893] = {"unknown=unknown", "INVTYPE_HAND"},
            [278426] = {"npc;drop=250070", "INVTYPE_FINGER"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [19120] = {"quest;reward=7862", "INVTYPE_TRINKET"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [278259] = {"npc;drop=250081", "INVTYPE_CLOAK"},
            [278669] = {"npc;drop=259904", "INVTYPE_2HWEAPON"},
            [272594] = {"unknown=unknown", "INVTYPE_RANGED"},
        },
    }

    BIS["CLASSIC"]["HUNTER"][2] = {
        ["BIS,PVE,P1"] = {
            [252605] = {"spell;created=1254968", "INVTYPE_HEAD"},
            [18404] = {"quest;reward=7491", "INVTYPE_NECK"},
            [280897] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [252483] = {"spell;created=1255015", "INVTYPE_CHEST"},
            [278308] = {"npc;drop=249787", "INVTYPE_WAIST"},
            [278436] = {"npc;drop=250075", "INVTYPE_LEGS"},
            [280894] = {"unknown=unknown", "INVTYPE_FEET"},
            [278473] = {"object;contained=673725", "INVTYPE_WRIST"},
            [278205] = {"npc;drop=249790", "INVTYPE_HAND"},
            [278426] = {"npc;drop=250070", "INVTYPE_FINGER"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [19120] = {"quest;reward=7862", "INVTYPE_TRINKET"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [278259] = {"npc;drop=250081", "INVTYPE_CLOAK"},
            [278669] = {"npc;drop=259904", "INVTYPE_2HWEAPON"},
            [272594] = {"unknown=unknown", "INVTYPE_RANGED"},
        },
    }

    BIS["CLASSIC"]["HUNTER"][3] = {
        ["BIS,PVE,P1"] = {
            [278488] = {"unknown=unknown", "INVTYPE_HEAD"},
            [18404] = {"quest;reward=7491", "INVTYPE_NECK"},
            [280897] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [252483] = {"spell;created=1255015", "INVTYPE_CHEST"},
            [278616] = {"npc;drop=259867", "INVTYPE_WAIST"},
            [278436] = {"npc;drop=250075", "INVTYPE_LEGS"},
            [280894] = {"unknown=unknown", "INVTYPE_FEET"},
            [278473] = {"object;contained=673725", "INVTYPE_WRIST"},
            [278205] = {"npc;drop=249790", "INVTYPE_HAND"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [278433] = {"npc;drop=250075", "INVTYPE_FINGER"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [19120] = {"quest;reward=7862", "INVTYPE_TRINKET"},
            [13340] = {"npc;drop=10440", "INVTYPE_CLOAK"},
            [272452] = {"npc;sold=14581", "INVTYPE_WEAPON"},
            [18392] = {"npc;drop=11486", "INVTYPE_WEAPONOFFHAND"},
            [278666] = {"npc;drop=259867", "INVTYPE_RANGED"},
        },
    }

    BIS["CLASSIC"]["MAGE"] = {}
    BIS["CLASSIC"]["MAGE"][1] = {
        ["BIS,PVE,P1"] = {
            [280455] = {"unknown=unknown", "INVTYPE_HEAD"},
            [278495] = {"unknown=unknown", "INVTYPE_NECK"},
            [280454] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [280450] = {"unknown=unknown", "INVTYPE_CHEST"},
            [18405] = {"spell;created=22866", "INVTYPE_WAIST"},
            [278520] = {"npc;drop=250081", "INVTYPE_LEGS"},
            [280452] = {"unknown=unknown", "INVTYPE_FEET"},
            [280208] = {"npc;drop=250079", "INVTYPE_WRIST"},
            [280451] = {"unknown=unknown", "INVTYPE_HAND"},
            [278981] = {"unknown=unknown", "INVTYPE_FINGER"},
            [278395] = {"unknown=unknown", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [278304] = {"npc;drop=249787", "INVTYPE_TRINKET"},
            [278270] = {"npc;drop=250076", "INVTYPE_CLOAK"},
            [278229] = {"npc;drop=250077", "INVTYPE_2HWEAPON"},
            [278226] = {"npc;drop=250070", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["MAGE"][2] = {
        ["BIS,PVE,P1"] = {
            [280455] = {"unknown=unknown", "INVTYPE_HEAD"},
            [278495] = {"unknown=unknown", "INVTYPE_NECK"},
            [280454] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [280450] = {"unknown=unknown", "INVTYPE_CHEST"},
            [18405] = {"spell;created=22866", "INVTYPE_WAIST"},
            [278389] = {"npc;drop=250074", "INVTYPE_LEGS"},
            [280452] = {"unknown=unknown", "INVTYPE_FEET"},
            [279047] = {"npc;drop=10184", "INVTYPE_WRIST"},
            [280451] = {"unknown=unknown", "INVTYPE_HAND"},
            [272406] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [278395] = {"unknown=unknown", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [278304] = {"npc;drop=249787", "INVTYPE_TRINKET"},
            [278539] = {"npc;drop=250081", "INVTYPE_CLOAK"},
            [944] = {"npc;drop=15742", "INVTYPE_2HWEAPON"},
            [278226] = {"npc;drop=250070", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["MAGE"][3] = {
        ["BIS,PVE,P1"] = {
            [280455] = {"unknown=unknown", "INVTYPE_HEAD"},
            [278495] = {"unknown=unknown", "INVTYPE_NECK"},
            [280454] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [14152] = {"spell;created=18457", "INVTYPE_CHEST"},
            [278659] = {"npc;drop=259902", "INVTYPE_WAIST"},
            [280453] = {"unknown=unknown", "INVTYPE_LEGS"},
            [280452] = {"unknown=unknown", "INVTYPE_FEET"},
            [19595] = {"npc;sold=14753", "INVTYPE_WRIST"},
            [280451] = {"unknown=unknown", "INVTYPE_HAND"},
            [272406] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [278395] = {"unknown=unknown", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [278304] = {"npc;drop=249787", "INVTYPE_TRINKET"},
            [278539] = {"npc;drop=250081", "INVTYPE_CLOAK"},
            [944] = {"npc;drop=15742", "INVTYPE_2HWEAPON"},
            [278226] = {"npc;drop=250070", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["PALADIN"] = {}
    BIS["CLASSIC"]["PALADIN"][1] = {
        ["BIS,PVE,P1"] = {
            [226981] = {"npc;sold=230319", "INVTYPE_HEAD"},
            [278453] = {"npc;drop=250077", "INVTYPE_NECK"},
            [280935] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [280934] = {"unknown=unknown", "INVTYPE_CHEST"},
            [278272] = {"npc;drop=257638", "INVTYPE_WAIST"},
            [280933] = {"unknown=unknown", "INVTYPE_LEGS"},
            [280932] = {"unknown=unknown", "INVTYPE_FEET"},
            [278321] = {"npc;drop=253861", "INVTYPE_WRIST"},
            [274250] = {"unknown=unknown", "INVTYPE_HAND"},
            [280213] = {"npc;drop=250079", "INVTYPE_FINGER"},
            [275983] = {"unknown=unknown", "INVTYPE_FINGER"},
            [272439] = {"unknown=unknown", "INVTYPE_TRINKET"},
            [18472] = {"quest;reward=7501", "INVTYPE_TRINKET"},
            [18510] = {"spell;created=22927", "INVTYPE_CLOAK"},
            [278551] = {"npc;drop=10184", "INVTYPE_WEAPONMAINHAND"},
            [279262] = {"spell;created=1306536", "INVTYPE_SHIELD"},
            [279248] = {"spell;created=1306522", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["PALADIN"][2] = {
        ["BIS,PVE,P1"] = {
            [280937] = {"quest;reward=98974", "INVTYPE_HEAD"},
            [278475] = {"object;contained=673725", "INVTYPE_NECK"},
            [278297] = {"npc;drop=257638", "INVTYPE_SHOULDER"},
            [280941] = {"unknown=unknown", "INVTYPE_CHEST"},
            [278240] = {"npc;drop=250076", "INVTYPE_WAIST"},
            [280940] = {"unknown=unknown", "INVTYPE_LEGS"},
            [280939] = {"unknown=unknown", "INVTYPE_FEET"},
            [278507] = {"object;contained=673725", "INVTYPE_WRIST"},
            [278418] = {"npc;drop=250070", "INVTYPE_HAND"},
            [275984] = {"unknown=unknown", "INVTYPE_FINGER"},
            [278426] = {"npc;drop=250070", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [278208] = {"npc;drop=249790", "INVTYPE_TRINKET"},
            [278446] = {"npc;drop=250085", "INVTYPE_CLOAK"},
            [280207] = {"npc;drop=250079", "INVTYPE_WEAPON"},
            [278216] = {"npc;drop=250076", "INVTYPE_SHIELD"},
            [23203] = {"npc;drop=11447", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["PALADIN"][3] = {
        ["BIS,PVE,P1"] = {
            [280930] = {"quest;reward=98974", "INVTYPE_HEAD"},
            [18404] = {"quest;reward=7491", "INVTYPE_NECK"},
            [280929] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [280928] = {"unknown=unknown", "INVTYPE_CHEST"},
            [278616] = {"npc;drop=259867", "INVTYPE_WAIST"},
            [278932] = {"npc;drop=259866", "INVTYPE_LEGS"},
            [280926] = {"unknown=unknown", "INVTYPE_FEET"},
            [280211] = {"unknown=unknown", "INVTYPE_WRIST"},
            [280925] = {"unknown=unknown", "INVTYPE_HAND"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [278921] = {"npc;drop=259907", "INVTYPE_FINGER"},
            [19289] = {"quest;reward=7929", "INVTYPE_TRINKET"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [278412] = {"npc;drop=250074", "INVTYPE_CLOAK"},
            [272682] = {"npc;sold=14581", "INVTYPE_2HWEAPON"},
            [23203] = {"npc;drop=11447", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["PRIEST"] = {}
    BIS["CLASSIC"]["PRIEST"][1] = {
        ["BIS,PVE,P1"] = {
            [278318] = {"npc;drop=253861", "INVTYPE_HEAD"},
            [18723] = {"npc;drop=10439", "INVTYPE_NECK"},
            [280917] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [280912] = {"unknown=unknown", "INVTYPE_CHEST"},
            [278272] = {"npc;drop=257638", "INVTYPE_WAIST"},
            [280915] = {"unknown=unknown", "INVTYPE_LEGS"},
            [280914] = {"unknown=unknown", "INVTYPE_FEET"},
            [278505] = {"npc;drop=250077", "INVTYPE_WRIST"},
            [280913] = {"unknown=unknown", "INVTYPE_HAND"},
            [275983] = {"unknown=unknown", "INVTYPE_FINGER"},
            [278519] = {"npc;drop=249790", "INVTYPE_FINGER"},
            [19288] = {"quest;reward=7907", "INVTYPE_TRINKET"},
            [272439] = {"unknown=unknown", "INVTYPE_TRINKET"},
            [278317] = {"npc;drop=253861", "INVTYPE_CLOAK"},
            [278551] = {"npc;drop=10184", "INVTYPE_WEAPONMAINHAND"},
            [15805] = {"quest;reward=5384", "INVTYPE_HOLDABLE"},
            [279246] = {"spell;created=1306520", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["PRIEST"][2] = {
        ["BIS,PVE,P1"] = {
            [278318] = {"npc;drop=253861", "INVTYPE_HEAD"},
            [1443] = {"npc;drop=15742", "INVTYPE_NECK"},
            [280917] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [14154] = {"spell;created=18456", "INVTYPE_CHEST"},
            [278272] = {"npc;drop=257638", "INVTYPE_WAIST"},
            [278448] = {"object;contained=673725", "INVTYPE_LEGS"},
            [278455] = {"npc;drop=250083", "INVTYPE_FEET"},
            [278505] = {"npc;drop=250077", "INVTYPE_WRIST"},
            [280913] = {"unknown=unknown", "INVTYPE_HAND"},
            [278498] = {"unknown=unknown", "INVTYPE_FINGER"},
            [275983] = {"unknown=unknown", "INVTYPE_FINGER"},
            [19288] = {"quest;reward=7907", "INVTYPE_TRINKET"},
            [11832] = {"npc;drop=9156", "INVTYPE_TRINKET"},
            [278317] = {"npc;drop=253861", "INVTYPE_CLOAK"},
            [278223] = {"unknown=unknown", "INVTYPE_WEAPONMAINHAND"},
            [15805] = {"quest;reward=5384", "INVTYPE_HOLDABLE"},
            [279246] = {"spell;created=1306520", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["PRIEST"][3] = {
        ["BIS,PVE,P1"] = {
            [280924] = {"quest;reward=98974", "INVTYPE_HEAD"},
            [278495] = {"unknown=unknown", "INVTYPE_NECK"},
            [278441] = {"object;contained=673725", "INVTYPE_SHOULDER"},
            [280919] = {"unknown=unknown", "INVTYPE_CHEST"},
            [18405] = {"spell;created=22866", "INVTYPE_WAIST"},
            [279495] = {"npc;drop=259866", "INVTYPE_LEGS"},
            [278463] = {"npc;drop=250077", "INVTYPE_FEET"},
            [13409] = {"npc;drop=10516", "INVTYPE_WRIST"},
            [14146] = {"spell;created=18454", "INVTYPE_HAND"},
            [275982] = {"unknown=unknown", "INVTYPE_FINGER"},
            [21563] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [13968] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [278539] = {"npc;drop=250081", "INVTYPE_CLOAK"},
            [228166] = {"npc;drop=10184", "INVTYPE_2HWEAPON"},
            [278226] = {"npc;drop=250070", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["ROGUE"] = {}
    BIS["CLASSIC"]["ROGUE"][1] = {
        ["BIS,PVE,P1"] = {
            [226829] = {"npc;sold=230319", "INVTYPE_HEAD"},
            [15411] = {"quest;reward=5944", "INVTYPE_NECK"},
            [15058] = {"spell;created=19090", "INVTYPE_SHOULDER"},
            [15056] = {"spell;created=19079", "INVTYPE_CHEST"},
            [272395] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [226827] = {"npc;sold=230319", "INVTYPE_LEGS"},
            [226831] = {"npc;sold=230319", "INVTYPE_FEET"},
            [226830] = {"quest;reward=84152", "INVTYPE_WRIST"},
            [21278] = {"spell;created=26279", "INVTYPE_HAND"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [272408] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [11815] = {"npc;drop=9019", "INVTYPE_TRINKET"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [272414] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [12590] = {"npc;drop=10429", "INVTYPE_WEAPON"},
            [18392] = {"npc;drop=11486", "INVTYPE_WEAPONOFFHAND"},
            [18323] = {"npc;drop=11490", "INVTYPE_RANGED"},
        },
    }

    BIS["CLASSIC"]["ROGUE"][2] = {
        ["BIS,PVE,P1"] = {
            [22005] = {"quest;reward=9004", "INVTYPE_HEAD"},
            [15411] = {"quest;reward=5944", "INVTYPE_NECK"},
            [22008] = {"quest;reward=8956", "INVTYPE_SHOULDER"},
            [252483] = {"spell;created=1255015", "INVTYPE_CHEST"},
            [272395] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [15062] = {"spell;created=19097", "INVTYPE_LEGS"},
            [22003] = {"quest;reward=8956", "INVTYPE_FEET"},
            [226830] = {"quest;reward=84152", "INVTYPE_WRIST"},
            [15063] = {"spell;created=19084", "INVTYPE_HAND"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [272408] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [272414] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [1728] = {"npc;drop=15742", "INVTYPE_WEAPONMAINHAND"},
            [871] = {"npc;drop=8762", "INVTYPE_WEAPON"},
            [2100] = {"npc;drop=203138", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["ROGUE"][3] = {
        ["BIS,PVE,P1"] = {
            [226829] = {"npc;sold=230319", "INVTYPE_HEAD"},
            [15411] = {"quest;reward=5944", "INVTYPE_NECK"},
            [226826] = {"npc;sold=230319", "INVTYPE_SHOULDER"},
            [252483] = {"spell;created=1255015", "INVTYPE_CHEST"},
            [272395] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [15062] = {"spell;created=19097", "INVTYPE_LEGS"},
            [226831] = {"npc;sold=230319", "INVTYPE_FEET"},
            [226830] = {"quest;reward=84152", "INVTYPE_WRIST"},
            [15063] = {"spell;created=19084", "INVTYPE_HAND"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [272408] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [260205] = {"quest;reward=89053", "INVTYPE_TRINKET"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [272414] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [12590] = {"npc;drop=10429", "INVTYPE_WEAPON"},
            [18392] = {"npc;drop=11486", "INVTYPE_WEAPONOFFHAND"},
            [2100] = {"npc;drop=203138", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["SHAMAN"] = {}
    BIS["CLASSIC"]["SHAMAN"][1] = {
        ["BIS,PVE,P1"] = {
            [278457] = {"npc;drop=250083", "INVTYPE_HEAD"},
            [278495] = {"unknown=unknown", "INVTYPE_NECK"},
            [278959] = {"npc;drop=259904", "INVTYPE_SHOULDER"},
            [278236] = {"npc;drop=250076", "INVTYPE_CHEST"},
            [279489] = {"npc;drop=250081", "INVTYPE_WAIST"},
            [278414] = {"npc;drop=250070", "INVTYPE_LEGS"},
            [278301] = {"npc;drop=249787", "INVTYPE_FEET"},
            [279494] = {"npc;drop=259907", "INVTYPE_WRIST"},
            [278552] = {"npc;drop=10184", "INVTYPE_HAND"},
            [275982] = {"unknown=unknown", "INVTYPE_FINGER"},
            [278395] = {"unknown=unknown", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [278304] = {"npc;drop=249787", "INVTYPE_TRINKET"},
            [278270] = {"npc;drop=250076", "INVTYPE_CLOAK"},
            [278209] = {"npc;drop=249790", "INVTYPE_WEAPON"},
            [278658] = {"npc;drop=259907", "INVTYPE_SHIELD"},
            [23199] = {"npc;drop=15817", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["SHAMAN"][2] = {
        ["BIS,PVE,P1"] = {
            [252605] = {"spell;created=1254968", "INVTYPE_HEAD"},
            [22403] = {"npc;drop=10997", "INVTYPE_NECK"},
            [227019] = {"npc;sold=230317", "INVTYPE_SHOULDER"},
            [227024] = {"npc;sold=230317", "INVTYPE_CHEST"},
            [227018] = {"npc;sold=230317", "INVTYPE_WAIST"},
            [252486] = {"unknown=unknown", "INVTYPE_LEGS"},
            [227023] = {"npc;sold=230317", "INVTYPE_FEET"},
            [227017] = {"quest;reward=84160", "INVTYPE_WRIST"},
            [227006] = {"npc;sold=230319", "INVTYPE_HAND"},
            [272406] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [272411] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [19323] = {"npc;sold=13217", "INVTYPE_2HWEAPON"},
            [272432] = {"npc;sold=227853", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["SHAMAN"][3] = {
        ["BIS,PVE,P1"] = {
            [252561] = {"unknown=unknown", "INVTYPE_HEAD"},
            [18723] = {"npc;drop=10439", "INVTYPE_NECK"},
            [274222] = {"npc;sold=12777", "INVTYPE_SHOULDER"},
            [13346] = {"npc;drop=10440", "INVTYPE_CHEST"},
            [14553] = {"npc;drop=15742", "INVTYPE_WAIST"},
            [18386] = {"npc;drop=11488", "INVTYPE_LEGS"},
            [274217] = {"npc;sold=12777", "INVTYPE_FEET"},
            [13969] = {"npc;drop=10506", "INVTYPE_WRIST"},
            [12554] = {"npc;drop=8929", "INVTYPE_HAND"},
            [22334] = {"npc;drop=10812", "INVTYPE_FINGER"},
            [16058] = {"quest;reward=5944", "INVTYPE_FINGER"},
            [272439] = {"unknown=unknown", "INVTYPE_TRINKET"},
            [11819] = {"npc;drop=8983", "INVTYPE_TRINKET"},
            [18510] = {"spell;created=22927", "INVTYPE_CLOAK"},
            [13360] = {"npc;drop=10812", "INVTYPE_WEAPONMAINHAND"},
            [19312] = {"npc;sold=13217", "INVTYPE_HOLDABLE"},
            [249398] = {"spell;created=1248755", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["WARLOCK"] = {}
    BIS["CLASSIC"]["WARLOCK"][1] = {
        ["BIS,PVE,P1"] = {
            [278280] = {"npc;drop=257638", "INVTYPE_HEAD"},
            [278495] = {"unknown=unknown", "INVTYPE_NECK"},
            [278946] = {"unknown=unknown", "INVTYPE_SHOULDER"},
            [14153] = {"spell;created=18458", "INVTYPE_CHEST"},
            [18405] = {"spell;created=22866", "INVTYPE_WAIST"},
            [279495] = {"npc;drop=259866", "INVTYPE_LEGS"},
            [278463] = {"npc;drop=250077", "INVTYPE_FEET"},
            [19595] = {"npc;sold=14753", "INVTYPE_WRIST"},
            [278971] = {"unknown=unknown", "INVTYPE_HAND"},
            [278981] = {"unknown=unknown", "INVTYPE_FINGER"},
            [275982] = {"unknown=unknown", "INVTYPE_FINGER"},
            [18467] = {"quest;reward=7502", "INVTYPE_TRINKET"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [278539] = {"npc;drop=250081", "INVTYPE_CLOAK"},
            [278229] = {"npc;drop=250077", "INVTYPE_2HWEAPON"},
            [278226] = {"npc;drop=250070", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["WARLOCK"][2] = {
        ["BIS,PVE,P1"] = {
            [22267] = {"npc;drop=10363", "INVTYPE_HEAD"},
            [22403] = {"npc;drop=10997", "INVTYPE_NECK"},
            [18681] = {"npc;drop=11261", "INVTYPE_SHOULDER"},
            [280057] = {"npc;drop=247206", "INVTYPE_CHEST"},
            [11662] = {"npc;drop=9030", "INVTYPE_WAIST"},
            [13170] = {"npc;drop=9196", "INVTYPE_LEGS"},
            [11822] = {"npc;drop=8983", "INVTYPE_FEET"},
            [18497] = {"npc;drop=14326", "INVTYPE_WRIST"},
            [18408] = {"spell;created=22868", "INVTYPE_HAND"},
            [22339] = {"npc;drop=16042", "INVTYPE_FINGER"},
            [272406] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [18467] = {"quest;reward=7502", "INVTYPE_TRINKET"},
            [272411] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [280082] = {"npc;drop=247412", "INVTYPE_2HWEAPON"},
            [13938] = {"npc;drop=1853", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["WARLOCK"][3] = {
        ["BIS,PVE,P1"] = {
            [22267] = {"npc;drop=10363", "INVTYPE_HEAD"},
            [22403] = {"npc;drop=10997", "INVTYPE_NECK"},
            [18681] = {"npc;drop=11261", "INVTYPE_SHOULDER"},
            [280057] = {"npc;drop=247206", "INVTYPE_CHEST"},
            [272393] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [13170] = {"npc;drop=9196", "INVTYPE_LEGS"},
            [11822] = {"npc;drop=8983", "INVTYPE_FEET"},
            [18497] = {"npc;drop=14326", "INVTYPE_WRIST"},
            [13253] = {"npc;drop=9736", "INVTYPE_HAND"},
            [22339] = {"npc;drop=16042", "INVTYPE_FINGER"},
            [272406] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [18467] = {"quest;reward=7502", "INVTYPE_TRINKET"},
            [272411] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [280082] = {"npc;drop=247412", "INVTYPE_2HWEAPON"},
            [13938] = {"npc;drop=1853", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["WARRIOR"] = {}
    BIS["CLASSIC"]["WARRIOR"][1] = {
        ["BIS,PVE,P1"] = {
            [278488] = {"unknown=unknown", "INVTYPE_HEAD"},
            [279498] = {"unknown=unknown", "INVTYPE_NECK"},
            [273946] = {"spell;created=1292983", "INVTYPE_SHOULDER"},
            [278452] = {"unknown=unknown", "INVTYPE_CHEST"},
            [278308] = {"npc;drop=249787", "INVTYPE_WAIST"},
            [278486] = {"unknown=unknown", "INVTYPE_LEGS"},
            [280900] = {"unknown=unknown", "INVTYPE_FEET"},
            [278977] = {"unknown=unknown", "INVTYPE_WRIST"},
            [278537] = {"npc;drop=257638", "INVTYPE_HAND"},
            [280212] = {"unknown=unknown", "INVTYPE_FINGER"},
            [278311] = {"npc;drop=249787", "INVTYPE_FINGER"},
            [11815] = {"npc;drop=9019", "INVTYPE_TRINKET"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [18204] = {"npc;drop=12397", "INVTYPE_CLOAK"},
            [272851] = {"npc;sold=12782", "INVTYPE_2HWEAPON"},
            [278666] = {"npc;drop=259867", "INVTYPE_RANGED"},
        },
    }

    BIS["CLASSIC"]["WARRIOR"][2] = {
        ["BIS,PVE,P1"] = {
            [278488] = {"unknown=unknown", "INVTYPE_HEAD"},
            [279498] = {"unknown=unknown", "INVTYPE_NECK"},
            [280903] = {"quest;reward=98981", "INVTYPE_SHOULDER"},
            [278452] = {"unknown=unknown", "INVTYPE_CHEST"},
            [278308] = {"npc;drop=249787", "INVTYPE_WAIST"},
            [278486] = {"unknown=unknown", "INVTYPE_LEGS"},
            [280900] = {"unknown=unknown", "INVTYPE_FEET"},
            [278977] = {"unknown=unknown", "INVTYPE_WRIST"},
            [278537] = {"npc;drop=257638", "INVTYPE_HAND"},
            [280212] = {"unknown=unknown", "INVTYPE_FINGER"},
            [278311] = {"npc;drop=249787", "INVTYPE_FINGER"},
            [19289] = {"quest;reward=7929", "INVTYPE_TRINKET"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [18204] = {"npc;drop=12397", "INVTYPE_CLOAK"},
            [17068] = {"npc;drop=10184", "INVTYPE_WEAPON"},
            [278224] = {"npc;drop=250074", "INVTYPE_WEAPON"},
            [278666] = {"npc;drop=259867", "INVTYPE_RANGED"},
        },
    }

    BIS["CLASSIC"]["WARRIOR"][3] = {
        ["BIS,PVE,P1"] = {
            [280910] = {"quest;reward=98969", "INVTYPE_HEAD"},
            [278475] = {"object;contained=673725", "INVTYPE_NECK"},
            [280909] = {"quest;reward=98981", "INVTYPE_SHOULDER"},
            [280902] = {"unknown=unknown", "INVTYPE_CHEST"},
            [278303] = {"npc;drop=249787", "INVTYPE_WAIST"},
            [280907] = {"unknown=unknown", "INVTYPE_LEGS"},
            [280906] = {"unknown=unknown", "INVTYPE_FEET"},
            [278549] = {"npc;drop=10184", "INVTYPE_WRIST"},
            [280899] = {"unknown=unknown", "INVTYPE_HAND"},
            [278426] = {"npc;drop=250070", "INVTYPE_FINGER"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [272437] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [18466] = {"quest;reward=7499", "INVTYPE_TRINKET"},
            [278412] = {"npc;drop=250074", "INVTYPE_CLOAK"},
            [280207] = {"npc;drop=250079", "INVTYPE_WEAPON"},
            [278216] = {"npc;drop=250076", "INVTYPE_SHIELD"},
            [278666] = {"npc;drop=259867", "INVTYPE_RANGED"},
        },
    }
end
