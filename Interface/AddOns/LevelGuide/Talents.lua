-- LevelGuide: Talent-Reihenfolge pro Stufe (Quelle: timesaver.gg Leveling-Guides, WoW Forever 1.60.1)
-- Paladin: der Guide nennt pro Stufe nur Ränge; Namen aus der Punkteverteilung abgeleitet.
-- Magier 35/13/3 und Jäger 32/14/5: eigene Reihenfolge (siehe Kommentare unten).

local _, ns = ...
local P = ns.ParseOrder

-- Magier (Arkan 35/13/3): Build vom Spieler vorgegeben (Talentrechner-Bild).
-- Reihenfolge selbst festgelegt (Guide nennt für Arkan keine), Stufen-Voraussetzungen geprüft.
ns.CLASSES.MAGE.talentOrder = P([[
10|3|Precision
11|3|Precision
12|3|Precision
13|1|Improved Channeling
14|1|Improved Channeling
15|1|Improved Channeling
16|1|Improved Channeling
17|1|Improved Channeling
18|1|Arcane Concentration
19|1|Arcane Concentration
20|1|Arcane Concentration
21|1|Arcane Concentration
22|1|Arcane Concentration
23|1|Missile Barrage
24|1|Missile Barrage
25|1|Arcane Blast
26|1|Arcane Impact
27|1|Arcane Impact
28|1|Arcane Impact
29|1|Arcane Wrath
30|1|Arcane Meditation
31|1|Arcane Meditation
32|1|Arcane Meditation
33|1|Presence of Mind
34|1|Arcane Mind
35|1|Arcane Mind
36|1|Arcane Mind
37|1|Arcane Mind
38|1|Arcane Mind
39|1|Arcane Instability
40|1|Arcane Instability
41|1|Arcane Instability
42|1|Arcane Geometry
43|1|Arcane Power
44|1|Arcane Geometry
45|1|Arcane Subtlety
46|1|Arcane Subtlety
47|1|Arcane Shielding
48|2|Incineration
49|2|Incineration
50|2|Incineration
51|2|Incineration
52|2|Incineration
53|2|Accelerant
54|2|Accelerant
55|2|Accelerant
56|2|Accelerant
57|2|Accelerant
58|2|Improved Flamestrike
59|2|Improved Flamestrike
60|2|Improved Flamestrike
]])

-- Jäger (Tierherrschaft 32/14/5): Stufe 10-40 wie im Guide; ab 41 auf den 32/14/5-Build angepasst
-- (die Guide-Liste ab 41 gehört zur 33/17/0-Alternative).
ns.CLASSES.HUNTER.talentOrder = P([[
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
41|2|Lethal Attacks
42|2|Lethal Attacks
43|2|Lethal Attacks
44|2|Lethal Attacks
45|2|Lethal Attacks
46|2|Careful Aim
47|2|Careful Aim
48|2|Careful Aim
49|2|Careful Aim
50|2|Careful Aim
51|2|Rapid Killing
52|2|Rapid Killing
53|2|Improved Stings
54|2|Improved Stings
55|1|Frenzy
56|3|Improved Tracking
57|3|Improved Tracking
58|3|Improved Tracking
59|3|Improved Tracking
60|3|Improved Tracking
]])

ns.CLASSES.WARLOCK.talentOrder = P([[
10|1|Improved Corruption
11|1|Improved Corruption
12|1|Improved Corruption
13|1|Improved Corruption
14|1|Improved Corruption
15|1|Suppression
16|1|Suppression
17|1|Suppression
18|1|Suppression
19|2|Unholy Power
20|2|Unholy Power
21|2|Unholy Power
22|2|Unholy Power
23|2|Unholy Power
24|2|Demonic Energies
25|2|Demonic Energies
26|1|Improved Life Tap
27|1|Improved Life Tap
28|1|Improved Drains
29|1|Improved Drains
30|1|Improved Drains
31|1|Fel Concentration
32|1|Fel Concentration
33|1|Fel Concentration
34|1|Pandemic
35|1|Pandemic
36|1|Pandemic
37|1|Soul Siphon
38|1|Soul Siphon
39|1|Soul Siphon
40|1|Siphon Life
41|1|Malevolence
42|1|Malevolence
43|1|Malevolence
44|1|Malevolence
45|1|Malevolence
46|1|Improved Bane of Agony
47|1|Improved Bane of Agony
48|1|Nightfall
49|1|Nightfall
50|1|Suppression
51|2|Fel Vitality
52|2|Fel Vitality
53|2|Fel Vitality
54|1|Shadow Mastery
55|1|Shadow Mastery
56|1|Shadow Mastery
57|1|Shadow Mastery
58|1|Shadow Mastery
59|2|Master Summoner
60|2|Master Summoner
]])

-- Priester: bis 39 Disziplin-Build, mit 40 Talente zurücksetzen und Schatten verteilen
ns.CLASSES.PRIEST.talentOrder = P([[
10|1|Wand Specialization
11|1|Wand Specialization
12|3|Spirit Tap
13|3|Spirit Tap
14|3|Spirit Tap
15|3|Spirit Tap
16|3|Spirit Tap
17|1|Twin Disciplines
18|1|Twin Disciplines
19|1|Twin Disciplines
20|1|Holy Precision
21|1|Twin Disciplines
22|1|Twin Disciplines
23|1|Mental Strength
24|1|Mental Strength
25|1|Inner Focus
26|1|Meditation
27|1|Meditation
28|1|Meditation
29|1|Mental Agility
30|1|Mental Agility
31|1|Mental Agility
32|1|Improved Power Word: Shield
33|1|Improved Power Word: Shield
34|1|Improved Power Word: Shield
35|1|Penance
36|3|Improved Shadow Word: Pain
37|3|Improved Shadow Word: Pain
38|1|Soul Warding
39|1|Renewed Hope
40|3|Shadowform (vorher Talente zurücksetzen, Schatten-Build verteilen)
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
]])

ns.CLASSES.WARRIOR.talentOrder = P([[
10|3|Shield Specialization
11|3|Shield Specialization
12|3|Shield Specialization
13|3|Shield Specialization
14|3|Shield Specialization
15|3|Improved Revenge
16|3|Improved Revenge
17|3|Improved Revenge
18|3|Improved Thunder Clap
19|3|Improved Thunder Clap
20|3|Master of Defense
21|3|Master of Defense
22|3|Improved Thunder Clap
23|3|Last Stand
24|3|Improved Bloodrage
25|3|Vanguard
26|3|Improved Bloodrage
27|3|Anticipation
28|3|Anticipation
29|3|Anticipation
30|3|Concussion Blow
31|3|Focused Rage
32|3|Focused Rage
33|3|Focused Rage
34|3|Anticipation
35|3|Bastion
36|3|Bastion
37|3|Bastion
38|3|Bastion
39|3|Bastion
40|3|Shield Slam
41|1|Improved Rend
42|1|Improved Rend
43|1|Improved Rend
44|1|Deflection
45|1|Deflection
46|1|Deflection
47|1|Deflection
48|1|Deflection
49|2|Cruelty
50|2|Cruelty
51|2|Cruelty
52|2|Cruelty
53|2|Cruelty
54|1|Improved Charge
55|1|Improved Charge
56|2|Unbridled Wrath
57|2|Unbridled Wrath
58|2|Unbridled Wrath
59|2|Unbridled Wrath
60|2|Unbridled Wrath
]])

ns.CLASSES.PALADIN.talentOrder = P([[
10|3|Benediction
11|3|Benediction
12|3|Benediction
13|3|Benediction
14|3|Benediction
15|3|Conviction
16|3|Conviction
17|3|Conviction
18|3|Sanctified Judgement
19|3|Sanctified Judgement
20|3|Seal of Command
21|3|Pursuit of Justice
22|3|Pursuit of Justice
23|3|Sanctified Judgement
24|3|Improved Judgement
25|3|Two-Handed Weapon Specialization
26|3|Two-Handed Weapon Specialization
27|3|Two-Handed Weapon Specialization
28|3|Sacred Arbiter
29|3|Improved Judgement
30|3|Vengeance
31|3|Vengeance
32|3|Vengeance
33|3|Repentance
34|3|Deflection
35|3|Champion of the Light
36|3|Champion of the Light
37|3|Champion of the Light
38|3|Champion of the Light
39|3|Champion of the Light
40|3|Unsealed Wrath
41|1|Divine Strength
42|1|Divine Strength
43|1|Divine Strength
44|1|Divine Strength
45|1|Divine Strength
46|1|Reverence
47|1|Reverence
48|1|Improved Seals
49|1|Improved Seals
50|1|Improved Seals
51|1|Improved Seals
52|1|Improved Seals
53|2|Divine Intellect
54|2|Divine Intellect
55|2|Divine Intellect
56|2|Divine Intellect
57|2|Divine Intellect
58|2|Precision
59|2|Precision
60|2|Precision
]])

ns.CLASSES.ROGUE.talentOrder = P([[
10|1|Remorseless Attacks
11|1|Remorseless Attacks
12|2|Efficient Strikes
13|2|Efficient Strikes
14|2|Coup de Grace
15|2|Coup de Grace
16|2|Coup de Grace
17|2|Deflection
18|2|Deflection
19|2|Deflection
20|2|Precision
21|2|Precision
22|2|Riposte
23|2|Precision
24|2|Endurance
25|2|Endurance
26|2|Lightning Reflexes
27|2|Flawless Execution
28|2|Aggression
29|2|Aggression
30|2|Aggression
31|2|Weapon Expertise
32|2|Blade Flurry
33|2|Weapon Expertise
34|2|Dual Wield Specialization
35|2|Dual Wield Specialization
36|2|Hack and Slash
37|2|Hack and Slash
38|2|Hack and Slash
39|2|Hack and Slash
40|2|Hack and Slash
41|2|Flash of Steel
42|2|Adrenaline Rush
43|1|Malice
44|1|Malice
45|1|Malice
46|1|Improved Slice and Dice
47|1|Improved Slice and Dice
48|1|Improved Slice and Dice
49|1|Ruthlessness
50|1|Ruthlessness
51|1|Malice
52|1|Malice
53|1|Lethality
54|1|Lethality
55|1|Ruthlessness
56|1|Cold Blood
57|2|Flash of Steel
58|2|Flash of Steel
59|2|Flash of Steel
60|2|Flash of Steel
]])

ns.CLASSES.SHAMAN.talentOrder = P([[
10|2|Thundering Strikes
11|2|Thundering Strikes
12|2|Thundering Strikes
13|2|Thundering Strikes
14|2|Thundering Strikes
15|2|Mental Dexterity
16|2|Mental Dexterity
17|2|Mental Dexterity
18|2|Improved Lightning Shield
19|2|Improved Lightning Shield
20|2|Elemental Weapons
21|2|Elemental Weapons
22|2|Elemental Weapons
23|2|Shamanistic Focus
24|2|Anticipation
25|2|Stormstrike
26|2|Improved Ghost Wolf
27|2|Improved Ghost Wolf
28|2|Flurry
29|2|Flurry
30|2|Improved Stormstrike
31|2|Improved Stormstrike
32|2|Mental Quickness
33|2|Mental Quickness
34|2|Spirit Weapons
35|1|Concussion
36|1|Concussion
37|1|Concussion
38|1|Concussion
39|1|Concussion
40|1|Elemental Devastation
41|1|Elemental Devastation
42|1|Elemental Devastation
43|1|Call of Flame
44|1|Call of Flame
45|1|Call of Flame
46|1|Elemental Focus
47|1|Convection
48|1|Convection
49|1|Convection
50|1|Trial by Fire
51|1|Trial by Fire
52|1|Earthbound
53|3|Tidal Focus
54|3|Tidal Focus
55|3|Tidal Focus
56|3|Tidal Focus
57|3|Tidal Focus
58|3|Mindfulness
59|3|Mindfulness
60|3|Mindfulness
]])

ns.CLASSES.DRUID.talentOrder = P([[
10|2|Furor
11|2|Furor
12|2|Furor
13|2|Furor
14|2|Furor
15|2|Feral Swiftness
16|2|Feral Swiftness
17|2|Feral Instinct
18|2|Feral Instinct
19|2|Feral Instinct
20|2|Feral Charge
21|2|Sharpened Claws
22|2|Sharpened Claws
23|2|Shredding Attacks
24|2|Shredding Attacks
25|2|Predatory Discipline
26|2|Predatory Strikes
27|2|Predatory Strikes
28|2|Predatory Strikes
29|2|Blood Frenzy
30|2|Leader of the Pack
31|2|Natural Instinct
32|2|Natural Instinct
33|2|Blood Frenzy
34|2|Shredding Attacks
35|2|Rend and Tear
36|2|Rend and Tear
37|2|Rend and Tear
38|2|Rend and Tear
39|2|Rend and Tear
40|2|Shifting Power
41|3|Heart of the Wild
42|3|Heart of the Wild
43|3|Heart of the Wild
44|3|Heart of the Wild
45|3|Heart of the Wild
46|3|Naturalist
47|3|Naturalist
48|3|Naturalist
49|3|Naturalist
50|3|Naturalist
51|1|Genesis
52|1|Genesis
53|1|Genesis
54|1|Genesis
55|1|Genesis
56|1|Nature's Majesty
57|1|Nature's Majesty
58|2|Savage Fury
59|2|Savage Fury
60|2|Ferocity
]])
