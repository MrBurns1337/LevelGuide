-- LevelGuide: wählbare Builds pro Klasse (Auswahl beim ersten Einloggen eines neuen Charakters)
-- Der Build mit default = true nutzt die bisherigen Klassendaten (target, talentOrder, Tipps).
-- Andere Builds überschreiben target, talentOrder, short (Titelleiste) und optional tips[Abschnitt].
-- Ausrüstung bleibt die Liste der Klasse (Quelle zeigt für Feuer/Frost fast dieselben Stoffteile).
-- Quelle: timesaver.gg/guides/wow-forever/<klasse>/leveling

local _, ns = ...
local P = ns.ParseOrder

-- ===================== MAGIER =====================
ns.CLASSES.MAGE.builds = {
    {
        key = "arcane", name = "Arkan", short = "Arkan", default = true,
        desc = "35 / 13 / 3 - Arkane Geschosse, viel Mana, ruhiges Leveln",
    },
    {
        key = "fire", name = "Feuer", short = "Feuer",
        desc = "18 / 31 / 2 - Feuerball und Pyroschlag, hohe Krits, schnell ab Stufe 26",
        target = { 18, 31, 2 },
        -- Reihenfolge laut Guide
        talentOrder = P([[
10|2|Accelerant
11|2|Accelerant
12|2|Accelerant
13|2|Accelerant
14|2|Accelerant
15|3|Precision
16|2|Incineration
17|2|Incineration
18|2|Incineration
19|2|Incineration
20|2|Incineration
21|2|Pyroblast
22|2|Improved Fire Blast
23|2|Improved Fire Blast
24|2|Ignite
25|2|Ignite
26|2|Heating Up
27|2|Ignite
28|2|Ignite
29|2|Ignite
30|1|Improved Channeling
31|1|Improved Channeling
32|1|Improved Channeling
33|1|Improved Channeling
34|1|Improved Channeling
35|1|Missile Barrage
36|1|Missile Barrage
37|1|Arcane Subtlety
38|1|Arcane Subtlety
39|2|Flame Throwing
40|2|Flame Throwing
41|2|Critical Mass
42|2|Critical Mass
43|2|Critical Mass
44|2|Burning Soul
45|2|Fire Power
46|2|Fire Power
47|2|Fire Power
48|2|Burning Soul
49|2|Burning Soul
50|2|Combustion
51|3|Precision
52|1|Arcane Concentration
53|1|Arcane Concentration
54|1|Arcane Concentration
55|1|Arcane Concentration
56|1|Arcane Concentration
57|1|Arcane Blast
58|1|Arcane Meditation
59|1|Arcane Meditation
60|1|Arcane Meditation
]]),
        tips = {
            [1] = { "Noch keine Talentpunkte", "Feuerball als Hauptzauber, Feuerschlag zum Abschluss", "Zauberstab für Gegner mit wenig Leben nutzen" },
            [2] = { "Ab Stufe 10: Accelerant, dann Incineration (Feuer)", "Feuerball als Hauptzauber", "Frostnova, wenn ein Gegner zu nah kommt" },
            [3] = { "Pyroschlag als Eröffnung, dann Feuerball", "Ab Stufe 26 Heating Up: ab da deutlich schneller", "Ignite füllen, damit Krits nachbrennen" },
            [4] = { "Arkan-Grundlage für Mana: Improved Channeling, Missile Barrage", "Feuerschlag für schnelle Abschlüsse", "Magier-Klassenquest auf Stufe 30" },
            [5] = { "Stufe-40-Reittier kaufen", "Critical Mass und Fire Power füllen, mit 50 Combustion", "Flammenstoß gegen Gruppen, danach Abstand halten" },
            [6] = { "Restliche Punkte in Arkan (Arcane Concentration, Meditation)", "Schwarzfelstiefen, Düsterbruch und Stratholme", "Ab 55: Pre-Raid-Ausrüstung sammeln" },
        },
    },
    {
        key = "frost", name = "Frost", short = "Frost",
        desc = "18 / 0 / 33 - Frostblitz und Verlangsamung, sicherstes Leveln",
        target = { 18, 0, 33 },
        -- Der Guide nennt für Frost keine Reihenfolge: aus dem Build abgeleitet, Stufen-Voraussetzungen geprüft
        talentOrder = P([[
10|3|Improved Frostbolt
11|3|Improved Frostbolt
12|3|Improved Frostbolt
13|3|Improved Frostbolt
14|3|Improved Frostbolt
15|3|Ice Shards
16|3|Ice Shards
17|3|Ice Shards
18|3|Ice Shards
19|3|Ice Shards
20|3|Ice Lance
21|3|Frost Channeling
22|3|Frost Channeling
23|3|Frost Channeling
24|3|Precision
25|3|Precision
26|3|Precision
27|3|Shatter
28|3|Shatter
29|3|Shatter
30|3|Cold Snap
31|3|Ice Block
32|3|Fingers of Frost
33|3|Fingers of Frost
34|3|Permafrost
35|3|Permafrost
36|3|Permafrost
37|3|Frostbite
38|3|Frostbite
39|3|Frostbite
40|3|Ice Barrier
41|3|Arctic Reach
42|3|Arctic Reach
43|1|Improved Channeling
44|1|Improved Channeling
45|1|Improved Channeling
46|1|Improved Channeling
47|1|Improved Channeling
48|1|Missile Barrage
49|1|Missile Barrage
50|1|Arcane Subtlety
51|1|Arcane Subtlety
52|1|Arcane Concentration
53|1|Arcane Concentration
54|1|Arcane Concentration
55|1|Arcane Concentration
56|1|Arcane Concentration
57|1|Arcane Blast
58|1|Arcane Meditation
59|1|Arcane Meditation
60|1|Arcane Meditation
]]),
        tips = {
            [1] = { "Noch keine Talentpunkte", "Frostblitz als Hauptzauber", "Zauberstab für Gegner mit wenig Leben nutzen" },
            [2] = { "Ab Stufe 10: Improved Frostbolt, dann Ice Shards", "Frostblitz verlangsamt: Gegner erreichen dich kaum", "Frostnova und Abstand nehmen, wenn es eng wird" },
            [3] = { "Ice Lance gegen eingefrorene Gegner (Frostnova, Shatter)", "Blizzard gegen Gruppen, sobald du ihn hast", "Ab 30 Cold Snap, ab 31 Ice Block als Notfallknopf" },
            [4] = { "Fingers of Frost und Shatter: Ice Lance nach Frostnova", "Kältekegel für Gruppen auf kurze Distanz", "Magier-Klassenquest auf Stufe 30" },
            [5] = { "Stufe-40-Reittier kaufen", "Mit 40 Ice Barrier: deutlich weniger Pausen", "Danach Arkan-Grundlage für mehr Mana" },
            [6] = { "Restliche Punkte in Arkan (Arcane Concentration, Meditation)", "Schwarzfelstiefen, Düsterbruch und Stratholme", "Ab 55: Pre-Raid-Ausrüstung sammeln" },
        },
    },
}

-- ===================== JÄGER =====================
ns.CLASSES.HUNTER.builds = {
    {
        key = "bm", name = "Tierherrschaft", short = "Tierherrschaft", default = true,
        desc = "32 / 14 / 5 - starkes Tier, Bestial Wrath, Standard-Build des Guides",
    },
    {
        key = "bm_alt", name = "Tierherrschaft (Alternative)", short = "Tierherrschaft (Alt.)",
        desc = "33 / 17 / 0 - mehr Treffsicherheit, Trueshot Aura, 1 freier Punkt",
        target = { 33, 17, 0 },
        -- Reihenfolge laut Guide (Stufe 60 ist dort ein freier Punkt)
        talentOrder = P([[
10|1|Deadly Aspects
11|1|Deadly Aspects
12|1|Deadly Aspects
13|1|Deadly Aspects
14|1|Deadly Aspects
15|1|Improved Revive Pet
16|1|Improved Revive Pet
17|1|Focused Fire
18|1|Focused Fire
19|1|Endurance Training
20|1|Bestial Swiftness
21|1|Pathfinding
22|1|Pathfinding
23|1|Unleashed Fury
24|1|Unleashed Fury
25|1|Summon Hawk
26|1|Unleashed Fury
27|1|Unleashed Fury
28|1|Unleashed Fury
29|1|Ferocity
30|1|Intimidation
31|1|Bestial Discipline
32|1|Bestial Discipline
33|1|Ferocity
34|1|Ferocity
35|1|Ferocity
36|1|Ferocity
37|1|Frenzy
38|1|Frenzy
39|1|Frenzy
40|1|Bestial Wrath
41|2|Hawk Eye
42|2|Hawk Eye
43|2|Hawk Eye
44|2|Lethal Attacks
45|2|Lethal Attacks
46|2|Careful Aim
47|2|Careful Aim
48|2|Careful Aim
49|2|Careful Aim
50|2|Careful Aim
51|2|Rapid Killing
52|2|Rapid Killing
53|2|Efficiency
54|2|Efficiency
55|2|Efficiency
56|2|Trueshot Aura
57|1|Frenzy
58|1|Frenzy
59|2|Lethal Attacks
60|2|Freier Punkt nach Wahl
]]),
    },
}

-- ===================== HEXENMEISTER =====================
ns.CLASSES.WARLOCK.builds = {
    {
        key = "affli", name = "Gebrechen", short = "Gebrechen", default = true,
        desc = "39 / 12 / 0 - DoTs, Dämon tankt, Aderlass und Blutsauger, Empfehlung des Guides",
    },
    {
        key = "demo", name = "Dämonologie", short = "Dämonologie",
        desc = "15 / 36 / 0 - am robustesten dank Seelenverbindung ab Stufe 30",
        target = { 15, 36, 0 },
        talentOrder = P([[
10|2|Unholy Power
11|2|Unholy Power
12|2|Unholy Power
13|2|Unholy Power
14|2|Unholy Power
15|2|Demonic Energies
16|2|Demonic Energies
17|2|Fel Vitality
18|2|Fel Vitality
19|2|Fel Vitality
20|2|Improved Sayaad
21|2|Improved Sayaad
22|2|Improved Sayaad
23|2|Master Summoner
24|2|Master Summoner
25|2|Demonic Brand
26|2|Demonic Brand
27|2|Demonic Brand
28|2|Fel Domination
29|2|Demonic Sacrifice
30|2|Soul Link
31|2|Demonic Knowledge
32|2|Demonic Knowledge
33|2|Demonic Knowledge
34|2|Improved Health Funnel
35|2|Master Demonologist
36|2|Master Demonologist
37|2|Master Demonologist
38|2|Master Demonologist
39|2|Master Demonologist
40|2|Demonic Pact
41|1|Improved Corruption
42|1|Improved Corruption
43|1|Improved Corruption
44|1|Improved Corruption
45|1|Improved Corruption
46|1|Suppression
47|1|Suppression
48|1|Suppression
49|1|Suppression
50|2|Demonic Embrace
51|2|Demonic Embrace
52|2|Demonic Embrace
53|2|Demonic Embrace
54|2|Demonic Embrace
55|1|Improved Life Tap
56|1|Improved Life Tap
57|1|Pandemic
58|1|Pandemic
59|1|Pandemic
60|1|Suppression
]]),
    },
    {
        key = "destro", name = "Zerstörung", short = "Zerstörung",
        desc = "10 / 7 / 34 - meisten Sofortschaden, aber weniger ausdauernd",
        target = { 10, 7, 34 },
        talentOrder = P([[
10|3|Bane
11|3|Bane
12|3|Bane
13|3|Bane
14|3|Bane
15|3|Aftermath
16|3|Aftermath
17|3|Aftermath
18|3|Aftermath
19|3|Aftermath
20|3|Shadowburn
21|3|Cataclysm
22|3|Cataclysm
23|3|Cataclysm
24|3|Ruin
25|3|Conflagrate
26|2|Unholy Power
27|2|Unholy Power
28|2|Unholy Power
29|2|Unholy Power
30|2|Unholy Power
31|2|Demonic Energies
32|2|Demonic Energies
33|1|Suppression
34|1|Suppression
35|1|Suppression
36|1|Improved Life Tap
37|1|Improved Life Tap
38|1|Improved Drains
39|1|Improved Drains
40|1|Improved Drains
41|3|Agonizing Flames
42|3|Agonizing Flames
43|3|Agonizing Flames
44|3|Ruin
45|3|Bane of Havoc
46|3|Fire and Brimstone
47|3|Fire and Brimstone
48|3|Fire and Brimstone
49|3|Ruin
50|3|Shadow and Flame
51|3|Shadow and Flame
52|3|Shadow and Flame
53|3|Shadow and Flame
54|3|Shadow and Flame
55|3|Incinerate
56|3|Ruin
57|3|Ruin
58|1|Suppression
59|1|Suppression
60|3|Molten Skin
]]),
    },
}

-- ===================== PRIESTER =====================
ns.CLASSES.PRIEST.builds = {
    {
        key = "disc_shadow", name = "Disziplin, dann Schatten", short = "Disziplin/Schatten", default = true,
        desc = "Bis 39 Disziplin mit Zauberstab, mit 40 umskillen: danach hier den Build \"Schatten\" wählen",
    },
    {
        key = "shadow", name = "Schatten", short = "Schatten",
        desc = "17 / 0 / 34 - nach dem Umskillen mit 40 wählen, Schattengestalt als 31. Punkt",
        target = { 17, 0, 34 },
        -- Reihenfolge laut Guide; nach dem Umskillen von oben verteilen
        talentOrder = P([[
10|3|Shadow Focus
11|3|Shadow Focus
12|3|Shadow Focus
13|3|Spirit Tap
14|3|Spirit Tap
15|3|Spirit Tap
16|3|Spirit Tap
17|3|Spirit Tap
18|3|Improved Shadow Word: Pain
19|3|Improved Shadow Word: Pain
20|3|Mind Flay
21|3|Improved Mind Flay
22|3|Improved Mind Flay
23|3|Shadow Reach
24|3|Shadow Reach
25|3|Vampiric Embrace
26|3|Shadow Weaving
27|3|Shadow Weaving
28|3|Shadow Weaving
29|3|Dark Inspiration
30|3|Dark Inspiration
31|3|Devouring Contagion
32|3|Devouring Contagion
33|3|Dark Inspiration
34|3|Silence
35|3|Darkness
36|3|Darkness
37|3|Darkness
38|3|Darkness
39|3|Darkness
40|3|Shadowform
41|1|Wand Specialization
42|1|Wand Specialization
43|1|Twin Disciplines
44|1|Twin Disciplines
45|1|Twin Disciplines
46|1|Twin Disciplines
47|1|Twin Disciplines
48|1|Mental Strength
49|1|Mental Strength
50|1|Mental Strength
51|1|Inner Focus
52|1|Meditation
53|1|Meditation
54|1|Meditation
55|1|Mental Agility
56|1|Mental Agility
57|1|Mental Agility
58|3|Dark Inspiration
59|3|Dark Inspiration
60|3|Shadow Focus
]]),
    },
    {
        key = "disc_heal", name = "Disziplin-Heiler", short = "Disziplin (Heiler)",
        desc = "36 / 15 / 0 - statt Schatten, wenn du vor allem Dungeons heilst",
        target = { 36, 15, 0 },
        talentOrder = P([[
10|1|Wand Specialization
11|1|Wand Specialization
12|1|Twin Disciplines
13|1|Twin Disciplines
14|1|Twin Disciplines
15|1|Holy Precision
16|1|Twin Disciplines
17|1|Twin Disciplines
18|1|Mental Strength
19|1|Mental Strength
20|1|Inner Focus
21|1|Meditation
22|1|Meditation
23|1|Meditation
24|1|Improved Power Word: Shield
25|1|Improved Power Word: Shield
26|1|Improved Power Word: Shield
27|1|Soul Warding
28|1|Mental Agility
29|1|Mental Agility
30|1|Penance
31|1|Renewed Hope
32|1|Renewed Hope
33|1|Renewed Hope
34|1|Renewed Hope
35|1|Renewed Hope
36|1|Divine Aegis
37|1|Divine Aegis
38|1|Divine Aegis
39|1|Mental Agility
40|1|Power Infusion
41|2|Holy Specialization
42|2|Holy Specialization
43|2|Holy Specialization
44|2|Holy Specialization
45|2|Holy Specialization
46|2|Divine Fury
47|2|Divine Fury
48|2|Divine Fury
49|2|Divine Fury
50|2|Divine Fury
51|2|Twilight Focus
52|2|Twilight Focus
53|2|Twilight Focus
54|1|Power in Light
55|1|Power in Light
56|1|Power in Light
57|1|Power in Light
58|1|Power in Light
59|2|Improved Renew
60|2|Improved Renew
]]),
    },
}

-- ===================== KRIEGER =====================
ns.CLASSES.WARRIOR.builds = {
    {
        key = "prot", name = "Schutz", short = "Schutz", default = true,
        desc = "10 / 10 / 31 - Standard solo: Blocken erzeugt Wut, wenig Schaden einstecken",
    },
    {
        key = "fury", name = "Furor", short = "Furor",
        desc = "11 / 40 / 0 - mit Heiler, zwei Waffen ab Stufe 20 (davor schwach)",
        target = { 11, 40, 0 },
        talentOrder = P([[
10|2|Cruelty
11|2|Cruelty
12|2|Cruelty
13|2|Cruelty
14|2|Cruelty
15|2|Unbridled Wrath
16|2|Unbridled Wrath
17|2|Unbridled Wrath
18|2|Unbridled Wrath
19|2|Unbridled Wrath
20|2|Enrage
21|2|Enrage
22|2|Blood Craze
23|2|Blood Craze
24|2|Blood Craze
25|2|Reckless Swings
26|2|Dual Wield Specialization
27|2|Dual Wield Specialization
28|2|Dual Wield Specialization
29|2|Dual Wield Specialization
30|2|Death Wish
31|2|Gore Drinker
32|2|Gore Drinker
33|2|Dual Wield Specialization
34|2|Enrage
35|2|Flurry
36|2|Flurry
37|2|Flurry
38|2|Improved Whirlwind
39|2|Improved Whirlwind
40|2|Bloodthirst
41|2|Enrage
42|2|Enrage
43|2|Furious Precision
44|2|Furious Precision
45|2|Furious Precision
46|1|Deflection
47|1|Deflection
48|1|Deflection
49|1|Deflection
50|1|Deflection
51|2|Improved Execute
52|2|Improved Execute
53|2|Improved Berserker Rage
54|2|Improved Berserker Rage
55|1|Improved Overpower
56|1|Improved Overpower
57|1|Improved Tactical Mastery
58|1|Improved Tactical Mastery
59|1|Improved Tactical Mastery
60|1|Anger Management
]]),
    },
    {
        key = "arms", name = "Waffen", short = "Waffen",
        desc = "34 / 15 / 2 - Zweihänder und Mortal Strike, gut mit Heiler",
        target = { 34, 15, 2 },
        talentOrder = P([[
10|1|Improved Rend
11|1|Improved Rend
12|1|Improved Rend
13|1|Deflection
14|1|Deflection
15|1|Improved Overpower
16|1|Improved Overpower
17|1|Improved Tactical Mastery
18|1|Improved Tactical Mastery
19|1|Improved Tactical Mastery
20|1|Anger Management
21|1|Deep Wounds
22|1|Deep Wounds
23|1|Deep Wounds
24|1|Improved Charge
25|1|Two-Handed Weapon Specialization
26|1|Two-Handed Weapon Specialization
27|1|Two-Handed Weapon Specialization
28|1|Spearing Strike
29|1|Improved Charge
30|1|Sweeping Strikes
31|1|Bloodthrill
32|1|Bloodthrill
33|1|Weaponmaster
34|1|Weaponmaster
35|1|Improved Slam
36|1|Improved Slam
37|1|Weaponmaster
38|1|Weaponmaster
39|1|Weaponmaster
40|1|Mortal Strike
41|2|Cruelty
42|2|Cruelty
43|2|Cruelty
44|2|Cruelty
45|2|Cruelty
46|2|Lingering Rage
47|2|Lingering Rage
48|2|Lingering Rage
49|2|Lingering Rage
50|2|Lingering Rage
51|2|Enrage
52|2|Enrage
53|2|Enrage
54|2|Enrage
55|2|Enrage
56|1|Deflection
57|1|Deflection
58|1|Deflection
59|3|Improved Bloodrage
60|3|Improved Bloodrage
]]),
    },
}

-- ===================== PALADIN =====================
ns.CLASSES.PALADIN.builds = {
    {
        key = "ret", name = "Vergeltung", short = "Vergeltung", default = true,
        desc = "12 / 8 / 31 - schnellster Einzelziel-Schaden, Standard-Leveling",
    },
    {
        key = "prot", name = "Schutz", short = "Schutz",
        desc = "0 / 32 / 19 - mehrere Gegner auf einmal, kaum Pausen, gut für Dungeons",
        target = { 0, 32, 19 },
        talentOrder = P([[
10|3|Benediction
11|3|Benediction
12|3|Benediction
13|3|Benediction
14|3|Benediction
15|3|Sanctified Judgement
16|3|Sanctified Judgement
17|3|Sanctified Judgement
18|3|Conviction
19|3|Conviction
20|3|Pursuit of Justice
21|3|Pursuit of Justice
22|2|Redoubt
23|2|Redoubt
24|2|Redoubt
25|2|Redoubt
26|2|Redoubt
27|2|Precision
28|2|Precision
29|2|Precision
30|2|Guardian's Favor
31|2|Guardian's Favor
32|2|Templar's Bulwark
33|2|Shield Specialization
34|2|Shield Specialization
35|2|Toughness
36|2|Toughness
37|2|Swift Judgement
38|2|Improved Righteous Fury
39|2|Improved Righteous Fury
40|2|Improved Righteous Fury
41|2|Toughness
42|2|Holy Shield
43|2|Reckoning
44|2|Reckoning
45|2|Reckoning
46|2|Reckoning
47|2|Reckoning
48|2|Iron Creed
49|2|Iron Creed
50|2|Iron Creed
51|2|Sacred Duty
52|2|Shieldsworn
53|3|Improved Judgement
54|3|Improved Judgement
55|3|Vindication
56|3|Sacred Arbiter
57|3|Vindication
58|3|Vindication
59|3|Conviction
60|2|Sacred Duty
]]),
    },
}

-- ===================== SCHURKE =====================
ns.CLASSES.ROGUE.builds = {
    {
        key = "combat", name = "Kampf", short = "Kampf", default = true,
        desc = "16 / 35 / 0 - Standard-Leveling des Guides",
    },
    {
        key = "sub", name = "Täuschung", short = "Täuschung",
        desc = "9 / 21 / 21 - für Gruppen oder ab Stufe 30 mit starkem Dolch",
        target = { 9, 21, 21 },
        talentOrder = P([[
10|1|Remorseless Attacks
11|1|Remorseless Attacks
12|2|Efficient Strikes
13|2|Efficient Strikes
14|3|Opportunity
15|3|Opportunity
16|3|Opportunity
17|3|Opportunity
18|3|Opportunity
19|3|Improved Ambush
20|3|Improved Ambush
21|3|Improved Ambush
22|3|Camouflage
23|3|Camouflage
24|3|Initiative
25|3|Initiative
26|3|Initiative
27|3|Premeditation
28|3|Serrated Blades
29|3|Ghostly Strike
30|3|Serrated Blades
31|3|Serrated Blades
32|3|Elusiveness
33|3|Elusiveness
34|3|Hemorrhage
35|2|Coup de Grace
36|2|Coup de Grace
37|2|Coup de Grace
38|2|Precision
39|2|Precision
40|2|Precision
41|2|Deflection
42|2|Deflection
43|2|Deflection
44|2|Riposte
45|2|Composure
46|2|Composure
47|2|Endurance
48|2|Flawless Execution
49|2|Weapon Expertise
50|2|Weapon Expertise
51|2|Aggression
52|2|Aggression
53|2|Blade Flurry
54|1|Malice
55|1|Malice
56|1|Malice
57|1|Malice
58|1|Malice
59|1|Ruthlessness
60|1|Ruthlessness
]]),
    },
}

-- ===================== SCHAMANE =====================
ns.CLASSES.SHAMAN.builds = {
    {
        key = "enh", name = "Verstärkung", short = "Verstärkung", default = true,
        desc = "18 / 25 / 8 - Standard-Leveling des Guides",
    },
    {
        key = "enh_mana", name = "Verstärkung (Mana)", short = "Verstärkung (Mana)",
        desc = "16 / 24 / 11 - Alternative mit mehr Mana: zuerst Wiederherstellung bis Wasserschild",
        target = { 16, 24, 11 },
        talentOrder = P([[
10|3|Tidal Focus
11|3|Tidal Focus
12|3|Tidal Focus
13|3|Tidal Focus
14|3|Tidal Focus
15|3|Mindfulness
16|3|Mindfulness
17|3|Mindfulness
18|3|Improved Healing Wave
19|3|Improved Healing Wave
20|3|Water Shield
21|2|Thundering Strikes
22|2|Thundering Strikes
23|2|Thundering Strikes
24|2|Thundering Strikes
25|2|Thundering Strikes
26|2|Mental Dexterity
27|2|Mental Dexterity
28|2|Mental Dexterity
29|2|Improved Lightning Shield
30|2|Improved Lightning Shield
31|2|Elemental Weapons
32|2|Elemental Weapons
33|2|Elemental Weapons
34|2|Shamanistic Focus
35|2|Anticipation
36|2|Stormstrike
37|2|Improved Ghost Wolf
38|2|Improved Ghost Wolf
39|2|Flurry
40|2|Flurry
41|2|Improved Stormstrike
42|2|Improved Stormstrike
43|2|Mental Quickness
44|2|Mental Quickness
45|1|Concussion
46|1|Concussion
47|1|Concussion
48|1|Concussion
49|1|Concussion
50|1|Elemental Devastation
51|1|Elemental Devastation
52|1|Elemental Devastation
53|1|Call of Flame
54|1|Call of Flame
55|1|Call of Flame
56|1|Elemental Focus
57|1|Convection
58|1|Convection
59|1|Convection
60|1|Trial by Fire
]]),
    },
}

-- ===================== DRUIDE =====================
ns.CLASSES.DRUID.builds = {
    {
        key = "feral", name = "Wilder Kampf", short = "Wildheit", default = true,
        desc = "7 / 34 / 10 - Empfehlung des Guides fürs Leveln",
    },
    {
        key = "balance", name = "Gleichgewicht", short = "Gleichgewicht",
        desc = "31 / 0 / 13 - Zauberer: einzeln pullen, Wurzeln, zwischendurch trinken (44 Punkte, Rest frei)",
        target = { 31, 0, 13 },
        -- Der Guide nennt nur einen 44-Punkte-Kern ohne Reihenfolge: selbst festgelegt, Voraussetzungen geprüft
        talentOrder = P([[
10|1|Starlight Wrath
11|1|Starlight Wrath
12|1|Starlight Wrath
13|1|Starlight Wrath
14|1|Starlight Wrath
15|1|Moonglow
16|1|Moonglow
17|1|Moonglow
18|1|Nature's Majesty
19|1|Nature's Majesty
20|1|Nature's Splendor
21|1|Moon and Stars
22|1|Moon and Stars
23|1|Nature's Reach
24|1|Nature's Reach
25|1|Insect Swarm
26|1|Vengeance
27|1|Vengeance
28|1|Vengeance
29|1|Vengeance
30|1|Vengeance
31|1|Nature's Grace
32|1|Eclipse
33|1|Eclipse
34|1|Eclipse
35|1|Genesis
36|1|Genesis
37|1|Genesis
38|1|Genesis
39|1|Genesis
40|1|Moonkin Form
41|3|Nature's Focus
42|3|Nature's Focus
43|3|Nature's Focus
44|3|Nature's Focus
45|3|Nature's Focus
46|3|Naturalist
47|3|Naturalist
48|3|Naturalist
49|3|Naturalist
50|3|Naturalist
51|3|Reflection
52|3|Reflection
53|3|Reflection
54|1|Freier Punkt nach Wahl
55|1|Freier Punkt nach Wahl
56|1|Freier Punkt nach Wahl
57|1|Freier Punkt nach Wahl
58|1|Freier Punkt nach Wahl
59|1|Freier Punkt nach Wahl
60|1|Freier Punkt nach Wahl
]]),
    },
}
