-- By D4KiR
local _, SpecBisTooltip = ...
local BIS = {}
if SpecBisTooltip:GetBisPool() == "CLASSIC" and SpecBisTooltip:IsForever() then
    function SpecBisTooltip:GetBisTable()
        return BIS
    end
    SpecBisTooltip.LivePhase = 1
end

-- DATA FROM BIS,PVE,P1: 11.12.2026
if SpecBisTooltip:GetBisPool() == "CLASSIC" and SpecBisTooltip:IsForever() then
    BIS["CLASSIC"] = {}
    BIS["CLASSIC"]["DRUID"] = {}
    BIS["CLASSIC"]["DRUID"][1] = {
        ["BIS,PVE,P1"] = {
            [226773] = {"npc;sold=230319", "INVTYPE_HEAD"},
            [19426] = {"quest;reward=7940", "INVTYPE_NECK"},
            [226778] = {"npc;sold=230319", "INVTYPE_SHOULDER"},
            [226776] = {"npc;sold=230319", "INVTYPE_CHEST"},
            [18405] = {"spell;created=22866", "INVTYPE_WAIST"},
            [252486] = {"unknown=unknown", "INVTYPE_LEGS"},
            [226774] = {"npc;sold=230319", "INVTYPE_FEET"},
            [226775] = {"quest;reward=84147", "INVTYPE_WRIST"},
            [226777] = {"npc;sold=230319", "INVTYPE_HAND"},
            [22339] = {"npc;drop=16042", "INVTYPE_FINGER"},
            [12543] = {"quest;reward=4363", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [13968] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [272411] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [20069] = {"npc;sold=15127", "INVTYPE_2HWEAPON"},
            [272430] = {"npc;sold=227853", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["DRUID"][2] = {
        ["BIS,PVE,P1"] = {
            [12587] = {"npc;drop=10429", "INVTYPE_HEAD"},
            [19491] = {"quest;reward=7981", "INVTYPE_NECK"},
            [22241] = {"npc;drop=9041", "INVTYPE_SHOULDER"},
            [252484] = {"spell;created=1255014", "INVTYPE_CHEST"},
            [272396] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [15065] = {"spell;created=19080", "INVTYPE_LEGS"},
            [12553] = {"npc;drop=8929", "INVTYPE_FEET"},
            [270124] = {"quest;reward=7488", "INVTYPE_WRIST"},
            [19049] = {"spell;created=23704", "INVTYPE_HAND"},
            [272408] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [280065] = {"npc;drop=247207", "INVTYPE_TRINKET"},
            [13340] = {"npc;drop=10440", "INVTYPE_CLOAK"},
            [19323] = {"npc;sold=13217", "INVTYPE_2HWEAPON"},
            [220606] = {"npc;drop=221943", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["DRUID"][3] = {
        ["BIS,PVE,P1"] = {
            [226801] = {"npc;sold=230317", "INVTYPE_HEAD"},
            [275736] = {"unknown=unknown", "INVTYPE_NECK"},
            [226798] = {"npc;sold=230317", "INVTYPE_SHOULDER"},
            [226804] = {"npc;sold=230317", "INVTYPE_CHEST"},
            [287040] = {"npc;drop=262299", "INVTYPE_WAIST"},
            [226799] = {"npc;sold=230317", "INVTYPE_LEGS"},
            [226803] = {"npc;sold=230317", "INVTYPE_FEET"},
            [226796] = {"quest;reward=84147", "INVTYPE_WRIST"},
            [13258] = {"npc;drop=10584", "INVTYPE_HAND"},
            [260216] = {"quest;reward=92065", "INVTYPE_FINGER"},
            [15855] = {"quest;reward=5942", "INVTYPE_FINGER"},
            [272437] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [20071] = {"npc;sold=15127", "INVTYPE_TRINKET"},
            [272415] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [18531] = {"npc;drop=14353", "INVTYPE_2HWEAPON"},
            [23198] = {"npc;drop=10435", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["DRUID"][4] = {
        ["BIS,PVE,P1"] = {
            [280977] = {"unknown=unknown", "INVTYPE_HEAD"},
            [18723] = {"npc;drop=10439", "INVTYPE_NECK"},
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
            [278223] = {"unknown=unknown", "INVTYPE_WEAPONMAINHAND"},
            [278157] = {"npc;sold=12782", "INVTYPE_HOLDABLE"},
            [279250] = {"unknown=unknown", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["HUNTER"] = {}
    BIS["CLASSIC"]["HUNTER"][1] = {
        ["BIS,PVE,P1"] = {
            [252605] = {"spell;created=1254968", "INVTYPE_HEAD"},
            [15411] = {"quest;reward=5944", "INVTYPE_NECK"},
            [272106] = {"npc;sold=263570", "INVTYPE_SHOULDER"},
            [252483] = {"spell;created=1255015", "INVTYPE_CHEST"},
            [22232] = {"npc;drop=10584", "INVTYPE_WAIST"},
            [15062] = {"spell;created=19097", "INVTYPE_LEGS"},
            [226881] = {"npc;sold=230319", "INVTYPE_FEET"},
            [18296] = {"npc;drop=11457", "INVTYPE_WRIST"},
            [15063] = {"spell;created=19084", "INVTYPE_HAND"},
            [272408] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [13340] = {"npc;drop=10440", "INVTYPE_CLOAK"},
            [250619] = {"spell;created=1252368", "INVTYPE_2HWEAPON"},
            [19107] = {"quest;reward=8272", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["HUNTER"][2] = {
        ["BIS,PVE,P1"] = {
            [252605] = {"spell;created=1254968", "INVTYPE_HEAD"},
            [22340] = {"npc;drop=16042", "INVTYPE_NECK"},
            [272106] = {"npc;sold=263570", "INVTYPE_SHOULDER"},
            [252483] = {"spell;created=1255015", "INVTYPE_CHEST"},
            [272397] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [15062] = {"spell;created=19097", "INVTYPE_LEGS"},
            [13967] = {"npc;drop=10506", "INVTYPE_FEET"},
            [22011] = {"quest;reward=8906", "INVTYPE_WRIST"},
            [15063] = {"spell;created=19084", "INVTYPE_HAND"},
            [272408] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [13340] = {"npc;drop=10440", "INVTYPE_CLOAK"},
            [250619] = {"spell;created=1252368", "INVTYPE_2HWEAPON"},
            [19107] = {"quest;reward=8272", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["HUNTER"][3] = {
        ["BIS,PVE,P1"] = {
            [252605] = {"spell;created=1254968", "INVTYPE_HEAD"},
            [15411] = {"quest;reward=5944", "INVTYPE_NECK"},
            [271956] = {"npc;sold=263569", "INVTYPE_SHOULDER"},
            [252483] = {"spell;created=1255015", "INVTYPE_CHEST"},
            [272397] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [15062] = {"spell;created=19097", "INVTYPE_LEGS"},
            [22061] = {"quest;reward=8952", "INVTYPE_FEET"},
            [18375] = {"npc;drop=11486", "INVTYPE_WRIST"},
            [15063] = {"spell;created=19084", "INVTYPE_HAND"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [13098] = {"npc;drop=10363", "INVTYPE_FINGER"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [13340] = {"npc;drop=10440", "INVTYPE_CLOAK"},
            [1728] = {"npc;drop=15742", "INVTYPE_WEAPONMAINHAND"},
            [18392] = {"npc;drop=11486", "INVTYPE_WEAPONOFFHAND"},
            [18323] = {"npc;drop=11490", "INVTYPE_RANGED"},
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
            [278389] = {"npc;drop=250074", "INVTYPE_LEGS"},
            [280452] = {"unknown=unknown", "INVTYPE_FEET"},
            [278210] = {"npc;drop=249790", "INVTYPE_WRIST"},
            [280451] = {"unknown=unknown", "INVTYPE_HAND"},
            [272406] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [278395] = {"unknown=unknown", "INVTYPE_FINGER"},
            [22268] = {"npc;drop=10363", "INVTYPE_TRINKET"},
            [278304] = {"npc;drop=249787", "INVTYPE_TRINKET"},
            [278539] = {"npc;drop=250081", "INVTYPE_CLOAK"},
            [22383] = {"spell;created=27832", "INVTYPE_WEAPONMAINHAND"},
            [17067] = {"npc;drop=10184", "INVTYPE_HOLDABLE"},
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
            [226935] = {"quest;reward=84197", "INVTYPE_HEAD"},
            [22403] = {"npc;drop=10997", "INVTYPE_NECK"},
            [226936] = {"quest;reward=84181", "INVTYPE_SHOULDER"},
            [14152] = {"spell;created=18457", "INVTYPE_CHEST"},
            [18405] = {"spell;created=22866", "INVTYPE_WAIST"},
            [226933] = {"quest;reward=84181", "INVTYPE_LEGS"},
            [226931] = {"quest;reward=84181", "INVTYPE_FEET"},
            [226929] = {"quest;reward=84157", "INVTYPE_WRIST"},
            [226930] = {"quest;reward=84165", "INVTYPE_HAND"},
            [272406] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [12543] = {"quest;reward=4363", "INVTYPE_FINGER"},
            [13968] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [272411] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [944] = {"npc;drop=15742", "INVTYPE_2HWEAPON"},
            [19108] = {"quest;reward=8272", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["PALADIN"] = {}
    BIS["CLASSIC"]["PALADIN"][1] = {
        ["BIS,PVE,P1"] = {
            [252561] = {"unknown=unknown", "INVTYPE_HEAD"},
            [18723] = {"npc;drop=10439", "INVTYPE_NECK"},
            [274247] = {"npc;sold=12792", "INVTYPE_SHOULDER"},
            [250601] = {"spell;created=1252350", "INVTYPE_CHEST"},
            [14553] = {"npc;drop=15742", "INVTYPE_WAIST"},
            [250600] = {"spell;created=1252349", "INVTYPE_LEGS"},
            [13954] = {"npc;drop=10809", "INVTYPE_FEET"},
            [13969] = {"npc;drop=10506", "INVTYPE_WRIST"},
            [274256] = {"npc;sold=12792", "INVTYPE_HAND"},
            [22334] = {"npc;drop=10812", "INVTYPE_FINGER"},
            [16058] = {"quest;reward=5944", "INVTYPE_FINGER"},
            [272439] = {"unknown=unknown", "INVTYPE_TRINKET"},
            [18472] = {"quest;reward=7501", "INVTYPE_TRINKET"},
            [18510] = {"spell;created=22927", "INVTYPE_CLOAK"},
            [18717] = {"npc;drop=10812", "INVTYPE_2HWEAPON"},
            [272436] = {"npc;sold=227853", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["PALADIN"][2] = {
        ["BIS,PVE,P1"] = {
            [250597] = {"spell;created=1252346", "INVTYPE_HEAD"},
            [275736] = {"unknown=unknown", "INVTYPE_NECK"},
            [14552] = {"npc;drop=7524", "INVTYPE_SHOULDER"},
            [226992] = {"npc;sold=230319", "INVTYPE_CHEST"},
            [14620] = {"npc;drop=10504", "INVTYPE_WAIST"},
            [226988] = {"npc;sold=230319", "INVTYPE_LEGS"},
            [14621] = {"npc;drop=10901", "INVTYPE_FEET"},
            [226985] = {"quest;reward=84150", "INVTYPE_WRIST"},
            [226990] = {"npc;sold=230319", "INVTYPE_HAND"},
            [272409] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [10795] = {"npc;drop=5722", "INVTYPE_FINGER"},
            [14557] = {"npc;drop=10429", "INVTYPE_TRINKET"},
            [272440] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [18495] = {"npc;drop=14353", "INVTYPE_CLOAK"},
            [22383] = {"spell;created=27832", "INVTYPE_WEAPONMAINHAND"},
            [19321] = {"npc;sold=13217", "INVTYPE_SHIELD"},
            [23203] = {"npc;drop=11447", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["PALADIN"][3] = {
        ["BIS,PVE,P1"] = {
            [12640] = {"spell;created=16729", "INVTYPE_HEAD"},
            [15411] = {"quest;reward=5944", "INVTYPE_NECK"},
            [226969] = {"npc;sold=230319", "INVTYPE_SHOULDER"},
            [226973] = {"npc;sold=230319", "INVTYPE_CHEST"},
            [226971] = {"npc;sold=230319", "INVTYPE_WAIST"},
            [252606] = {"spell;created=1254967", "INVTYPE_LEGS"},
            [226974] = {"npc;sold=230319", "INVTYPE_FEET"},
            [226970] = {"quest;reward=84150", "INVTYPE_WRIST"},
            [226975] = {"npc;sold=230319", "INVTYPE_HAND"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [272406] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [272411] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [647] = {"npc;drop=15742", "INVTYPE_2HWEAPON"},
            [23203] = {"npc;drop=11447", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["PRIEST"] = {}
    BIS["CLASSIC"]["PRIEST"][1] = {
        ["BIS,PVE,P1"] = {
            [226947] = {"npc;sold=230319", "INVTYPE_HEAD"},
            [18723] = {"npc;drop=10439", "INVTYPE_NECK"},
            [226951] = {"npc;sold=230319", "INVTYPE_SHOULDER"},
            [14154] = {"spell;created=18456", "INVTYPE_CHEST"},
            [272394] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [226946] = {"npc;sold=230319", "INVTYPE_LEGS"},
            [226952] = {"npc;sold=230319", "INVTYPE_FEET"},
            [226949] = {"quest;reward=84151", "INVTYPE_WRIST"},
            [226950] = {"npc;sold=230319", "INVTYPE_HAND"},
            [272407] = {"unknown=unknown", "INVTYPE_FINGER"},
            [16058] = {"quest;reward=5944", "INVTYPE_FINGER"},
            [18469] = {"quest;reward=7504", "INVTYPE_TRINKET"},
            [272439] = {"unknown=unknown", "INVTYPE_TRINKET"},
            [18510] = {"spell;created=22927", "INVTYPE_CLOAK"},
            [13360] = {"npc;drop=10812", "INVTYPE_WEAPONMAINHAND"},
            [15805] = {"quest;reward=5384", "INVTYPE_HOLDABLE"},
            [22254] = {"object;contained=161495", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["PRIEST"][2] = {
        ["BIS,PVE,P1"] = {
            [226947] = {"npc;sold=230319", "INVTYPE_HEAD"},
            [1443] = {"npc;drop=15742", "INVTYPE_NECK"},
            [226951] = {"npc;sold=230319", "INVTYPE_SHOULDER"},
            [14154] = {"spell;created=18456", "INVTYPE_CHEST"},
            [272394] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [226946] = {"npc;sold=230319", "INVTYPE_LEGS"},
            [226952] = {"npc;sold=230319", "INVTYPE_FEET"},
            [226949] = {"quest;reward=84151", "INVTYPE_WRIST"},
            [226950] = {"npc;sold=230319", "INVTYPE_HAND"},
            [16058] = {"quest;reward=5944", "INVTYPE_FINGER"},
            [272407] = {"unknown=unknown", "INVTYPE_FINGER"},
            [272439] = {"unknown=unknown", "INVTYPE_TRINKET"},
            [18469] = {"quest;reward=7504", "INVTYPE_TRINKET"},
            [18510] = {"spell;created=22927", "INVTYPE_CLOAK"},
            [13360] = {"npc;drop=10812", "INVTYPE_WEAPONMAINHAND"},
            [15805] = {"quest;reward=5384", "INVTYPE_HOLDABLE"},
            [22254] = {"object;contained=161495", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["PRIEST"][3] = {
        ["BIS,PVE,P1"] = {
            [22267] = {"npc;drop=10363", "INVTYPE_HEAD"},
            [22403] = {"npc;drop=10997", "INVTYPE_NECK"},
            [226955] = {"npc;sold=230319", "INVTYPE_SHOULDER"},
            [14136] = {"spell;created=18436", "INVTYPE_CHEST"},
            [18405] = {"spell;created=22866", "INVTYPE_WAIST"},
            [10252] = {"item:contained=21528", "INVTYPE_LEGS"},
            [10247] = {"npc;drop=15114", "INVTYPE_FEET"},
            [13409] = {"npc;drop=10516", "INVTYPE_WRIST"},
            [14146] = {"spell;created=18454", "INVTYPE_HAND"},
            [21563] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [12545] = {"quest;reward=4004", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [13968] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [272411] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [13937] = {"npc;drop=1853", "INVTYPE_2HWEAPON"},
            [13396] = {"npc;drop=10393", "INVTYPE_RANGEDRIGHT"},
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
            [280963] = {"unknown=unknown", "INVTYPE_HEAD"},
            [278495] = {"unknown=unknown", "INVTYPE_NECK"},
            [278959] = {"npc;drop=259904", "INVTYPE_SHOULDER"},
            [280057] = {"npc;drop=247206", "INVTYPE_CHEST"},
            [278320] = {"npc;drop=253861", "INVTYPE_WAIST"},
            [252486] = {"unknown=unknown", "INVTYPE_LEGS"},
            [278301] = {"npc;drop=249787", "INVTYPE_FEET"},
            [278542] = {"npc;drop=253861", "INVTYPE_WRIST"},
            [280958] = {"unknown=unknown", "INVTYPE_HAND"},
            [278395] = {"unknown=unknown", "INVTYPE_FINGER"},
            [275982] = {"unknown=unknown", "INVTYPE_FINGER"},
            [278304] = {"npc;drop=249787", "INVTYPE_TRINKET"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [278539] = {"npc;drop=250081", "INVTYPE_CLOAK"},
            [272683] = {"npc;sold=14581", "INVTYPE_WEAPONMAINHAND"},
            [278658] = {"npc;drop=259907", "INVTYPE_SHIELD"},
            [23199] = {"npc;drop=15817", "INVTYPE_RELIC"},
        },
    }

    BIS["CLASSIC"]["SHAMAN"][2] = {
        ["BIS,PVE,P1"] = {
            [227021] = {"npc;sold=230317", "INVTYPE_HEAD"},
            [22403] = {"npc;drop=10997", "INVTYPE_NECK"},
            [227003] = {"npc;sold=230319", "INVTYPE_SHOULDER"},
            [227024] = {"npc;sold=230317", "INVTYPE_CHEST"},
            [227018] = {"npc;sold=230317", "INVTYPE_WAIST"},
            [252486] = {"unknown=unknown", "INVTYPE_LEGS"},
            [14616] = {"npc;drop=10502", "INVTYPE_FEET"},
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
            [22267] = {"npc;drop=10363", "INVTYPE_HEAD"},
            [18691] = {"npc;drop=10432", "INVTYPE_NECK"},
            [14112] = {"spell;created=18453", "INVTYPE_SHOULDER"},
            [14136] = {"spell;created=18436", "INVTYPE_CHEST"},
            [272393] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [22342] = {"npc;drop=16042", "INVTYPE_LEGS"},
            [11822] = {"npc;drop=8983", "INVTYPE_FEET"},
            [18497] = {"npc;drop=14326", "INVTYPE_WRIST"},
            [18407] = {"spell;created=22867", "INVTYPE_HAND"},
            [22339] = {"npc;drop=16042", "INVTYPE_FINGER"},
            [12545] = {"quest;reward=4004", "INVTYPE_FINGER"},
            [272438] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [18467] = {"quest;reward=7502", "INVTYPE_TRINKET"},
            [272411] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [18534] = {"npc;drop=14353", "INVTYPE_2HWEAPON"},
            [13396] = {"npc;drop=10393", "INVTYPE_RANGEDRIGHT"},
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
            [12640] = {"spell;created=16729", "INVTYPE_HEAD"},
            [15411] = {"quest;reward=5944", "INVTYPE_NECK"},
            [22241] = {"npc;drop=9041", "INVTYPE_SHOULDER"},
            [252484] = {"spell;created=1255014", "INVTYPE_CHEST"},
            [272403] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [15062] = {"spell;created=19097", "INVTYPE_LEGS"},
            [21995] = {"quest;reward=9022", "INVTYPE_FEET"},
            [13400] = {"npc;drop=10808", "INVTYPE_WRIST"},
            [15063] = {"spell;created=19084", "INVTYPE_HAND"},
            [272408] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [272414] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [647] = {"npc;drop=15742", "INVTYPE_2HWEAPON"},
            [19107] = {"quest;reward=8272", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["WARRIOR"][2] = {
        ["BIS,PVE,P1"] = {
            [12640] = {"spell;created=16729", "INVTYPE_HEAD"},
            [15411] = {"quest;reward=5944", "INVTYPE_NECK"},
            [22241] = {"npc;drop=9041", "INVTYPE_SHOULDER"},
            [252484] = {"spell;created=1255014", "INVTYPE_CHEST"},
            [272403] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [15062] = {"spell;created=19097", "INVTYPE_LEGS"},
            [226857] = {"npc;sold=230319", "INVTYPE_FEET"},
            [12936] = {"npc;drop=10429", "INVTYPE_WRIST"},
            [15063] = {"spell;created=19084", "INVTYPE_HAND"},
            [272408] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [22321] = {"npc;drop=9568", "INVTYPE_TRINKET"},
            [13965] = {"quest;reward=5102", "INVTYPE_TRINKET"},
            [272414] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [22384] = {"spell;created=27830", "INVTYPE_WEAPON"},
            [871] = {"npc;drop=8762", "INVTYPE_WEAPON"},
            [12651] = {"npc;drop=9236", "INVTYPE_RANGEDRIGHT"},
        },
    }

    BIS["CLASSIC"]["WARRIOR"][3] = {
        ["BIS,PVE,P1"] = {
            [12640] = {"spell;created=16729", "INVTYPE_HEAD"},
            [22150] = {"quest;reward=8949", "INVTYPE_NECK"},
            [226867] = {"npc;sold=230317", "INVTYPE_SHOULDER"},
            [12895] = {"quest;reward=5166", "INVTYPE_CHEST"},
            [272403] = {"npc;sold=227853", "INVTYPE_WAIST"},
            [13498] = {"npc;drop=10899", "INVTYPE_LEGS"},
            [287033] = {"npc;drop=258152", "INVTYPE_FEET"},
            [12936] = {"npc;drop=10429", "INVTYPE_WRIST"},
            [226870] = {"npc;sold=230317", "INVTYPE_HAND"},
            [272408] = {"npc;sold=227853", "INVTYPE_FINGER"},
            [19325] = {"npc;sold=13217", "INVTYPE_FINGER"},
            [272437] = {"npc;sold=227853", "INVTYPE_TRINKET"},
            [18466] = {"quest;reward=7499", "INVTYPE_TRINKET"},
            [272415] = {"npc;sold=227853", "INVTYPE_CLOAK"},
            [11684] = {"npc;drop=9019", "INVTYPE_WEAPONMAINHAND"},
            [19321] = {"npc;sold=13217", "INVTYPE_SHIELD"},
            [18323] = {"npc;drop=11490", "INVTYPE_RANGED"},
        },
    }
end
