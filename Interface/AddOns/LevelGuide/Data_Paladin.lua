-- LevelGuide: Paladin (Vergeltung), Horde
-- Quelle: timesaver.gg, Retribution Paladin Leveling Gear (WoW Forever 1.60.1, Stand 13.11.2026)
-- Talente: Heilig 12 / Schutz 8 / Vergeltung 31 (timesaver.gg Paladin Leveling Guide)

local _, ns = ...

local X = ns.CLASSES.PALADIN
X.title = "Vergeltungs-Paladin"
X.target = { 12, 8, 31 }
X.hasData = true
X.emptyText = "Für diese Stufe gibt es keine Liste. Nimm alles mit Stärke und Ausdauer mit."

X.bands = ns.BuildBands({
    titles = { "Einstieg", "Wiederbelebung", "Siegel des Befehls", "Erste Dungeons", "Schlachtross", "Endspurt" },
    tips = {
        { "Ab 8 Hammer der Gerechtigkeit", "Siegel auffrischen, bevor es ausläuft" },
        { "Ab 12 Erlösung: Quest „A Second Home“ (Tirisfal)", "Handauflegung als Notfall" },
        { "Ab 20 Siegel des Befehls mit langsamer Zweihandwaffe", "Gottesschild bei Gefahr, dann heilen" },
        { "Zweihandwaffe so langsam wie möglich wählen", "Segen der Macht dauerhaft aktiv" },
        { "Ab 40 Schlachtross-Quest bei Danitha Mor", "Plattenrüstung ab 40 tragen" },
        { "Talente auf 12 / 8 / 31 bringen", "Ab 60 Streitross-Quest" },
    },
}, [[
5|4958|B|Quest: Rite of Vision (Mulgore)
5|4922|C|Quest: Burning Blade Medallion (Durotar)
5|11849|W|Quest: Scavenging Deathknell (Tirisfal Glades)
5|4910|G|Quest: The Hunt Begins (Mulgore)
5|3437|T|Quest: Proof of Demise (Tirisfal Glades)
5|263423|L|Quest: The Criminal Element (Zephras Isle)
5|257257|F|Quest: Aggressive Encroachment (Zephras Isle)
5|5777|M|Quest: Rite of Strength (Mulgore)
10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
10|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
10|263338|W|Quest: Tower Defense (Zephras Isle)
10|263337|G|Quest: Breaking the Breaker (Zephras Isle)
10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
10|257342|L|Quest: Desperate Times (Zephras Isle)
10|281285|F|Quest: Hides for the Forsaken (Tirisfal Glades)
10|281268|R|Quest: Forgotten Loa Idols (Durotar)
10|263407|M|Quest: Confront Lorthuna (Zephras Isle)
15|14149|B|Ragefire Chasm: Taragaman the Hungerer
15|271205|C|Ruins of Lordaeron: The Baron
15|271202|W|Ruins of Lordaeron: Witherfang
15|263337|G|Quest: Breaking the Breaker (Zephras Isle)
15|271201|T|Ruins of Lordaeron: Witherfang
15|15451|L|Quest: The Power to Destroy... (Ragefire Chasm)
15|5320|F|Quest: Stolen Booty (The Barrens)
15|281268|R|Quest: Forgotten Loa Idols (Durotar)
15|15424|M|Quest: Hidden Enemies (Orgrimmar)
20|250528|H|Crafted: Blacksmithing
20|273088|N|Wailing Caverns: Lady Anacondra
20|5404|S|Wailing Caverns: Lady Anacondra
20|6449|B|Wailing Caverns: Skum
20|6627|C|Wailing Caverns: Mutanus the Devourer
20|271202|W|Ruins of Lordaeron: Witherfang
20|10413|G|Wailing Caverns: Druid of the Fang
20|6460|T|Wailing Caverns: Lord Cobrahn
20|10410|L|Wailing Caverns: Lord Cobrahn
20|271211|F|Ruins of Lordaeron: Viktor the Vile
20|5351|R|Quest: Hezrul Bloodmark (The Barrens)
20|3235|R|Quest: A Husband's Revenge (Silverpine Forest)
20|270018|M|Quest: Leaders of the Fang (Wailing Caverns)
25|274155|H|Razorfen Kraul: Roogug
25|273088|N|Wailing Caverns: Lady Anacondra
25|270023|S|Quest: Deathstalkers in Shadowfang (Shadowfang Keep)
25|6314|B|Shadowfang Keep: Wolf Master Nandos
25|6627|C|Wailing Caverns: Mutanus the Devourer
25|271202|W|Ruins of Lordaeron: Witherfang
25|16978|G|Quest: Warsong Supplies (Ashenvale)
25|6911|T|Blackfathom Deeps: Aku'mai
25|273647|L|Shadowfang Keep: Wolf Master Nandos
25|273646|F|Shadowfang Keep: Fenrus the Devourer
25|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
25|6321|R|Shadowfang Keep: Baron Silverlaine
25|267369|M|Quest: Old Fire-Eye
30|6686|H|Razorfen Kraul: Overlord Ramtusk
30|273088|N|Wailing Caverns: Lady Anacondra
30|273047|S|City of Dalaran: Unstable Sentinel
30|273045|B|City of Dalaran: Arcanic Enigma
30|273035|C|City of Dalaran: Arcane Anomaly
30|271202|W|Ruins of Lordaeron: Witherfang
30|286992|G|City of Dalaran: Fragmented Sentry
30|273023|T|Excavation Site: Wetlands: Saltspine
30|6690|L|Razorfen Kraul: Agathelos the Raging
30|273042|F|City of Dalaran: Mana Devourer
30|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
30|6321|R|Shadowfang Keep: Baron Silverlaine
30|6687|M|Razorfen Kraul: Overlord Ramtusk
35|6686|H|Razorfen Kraul: Overlord Ramtusk
35|273049|N|City of Dalaran: Shade of the Archmage
35|15698|S|Quest: Kodo Roundup (Desolace)
35|274612|B|The Drowned City: Primeval Elemental
35|273026|C|Excavation Site: Wetlands: Shadetooth
35|274599|W|The Drowned City: Zul'Alai
35|286992|G|City of Dalaran: Fragmented Sentry
35|273023|T|Excavation Site: Wetlands: Saltspine
35|6690|L|Razorfen Kraul: Agathelos the Raging
35|273042|F|City of Dalaran: Mana Devourer
35|281635|R|Quest: Greater Friend of the Library
35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
35|274615|K|The Drowned City: Primeval Elemental
35|274601|M|The Drowned City: Var'Taka
40|10763|H|Razorfen Downs: Amnennar the Coldbringer
40|273049|N|City of Dalaran: Shade of the Archmage
40|250541|S|Crafted: Blacksmithing
40|274612|B|The Drowned City: Primeval Elemental
40|10775|C|Razorfen Downs: Tuten'kash
40|7938|G|Crafted: Blacksmithing
40|7926|L|Crafted: Blacksmithing
40|275003|F|Krol'dok Stronghold: War Handler Ashka
40|281635|R|Quest: Greater Friend of the Library
40|270081|R|Quest: Bring the End (Razorfen Downs)
40|274615|K|The Drowned City: Primeval Elemental
40|275001|M|Krol'dok Stronghold: War Handler Ashka
45|275006|H|Krol'dok Stronghold: Nar'gurk
45|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
45|9476|S|Zul'Farrak: Chief Ukorz Sandscalp
45|274612|B|The Drowned City: Primeval Elemental
45|10775|C|Razorfen Downs: Tuten'kash
45|250581|W|Crafted: Blacksmithing
45|17770|G|Quest: Vyletongue Corruption (Maraudon)
45|12406|T|Crafted: Blacksmithing
45|250544|L|Crafted: Blacksmithing
45|275003|F|Krol'dok Stronghold: War Handler Ashka
45|6440|R|Zul'Farrak: Sergeant Bly
45|275044|R|Quest: Bloodmaster's Ring (Riverglades)
45|274615|K|The Drowned City: Primeval Elemental
45|275009|K|Krol'dok Stronghold: Overlord Mugg
45|9413|M|Uldaman: Archaedas
50|275006|H|Krol'dok Stronghold: Nar'gurk
50|276740|N|Alcaz Prison: Katerina the Cleaner
50|11632|S|Blackrock Depths: Lord Roccor
50|11626|B|Blackrock Depths: High Interrogator Gerstahn
50|11633|C|Blackrock Depths: Hedrum the Creeper
50|270105|W|Quest: Dark Heart (Feralas)
50|19126|G|Quest: Curse These Fat Fingers (Searing Gorge)
50|17711|L|Maraudon: Princess Theradras
50|275003|F|Krol'dok Stronghold: War Handler Ashka
50|17713|R|Maraudon: Princess Theradras
50|11824|R|Blackrock Depths: Ok'thor the Breaker
50|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
50|274615|K|The Drowned City: Primeval Elemental
50|276732|M|Alcaz Prison: Overseer Wrex
55|22223|H|Blackrock Depths: Fineous Darkvire
55|276740|N|Alcaz Prison: Katerina the Cleaner
55|16729|S|Blackrock Spire: The Beast
55|11626|B|Blackrock Depths: High Interrogator Gerstahn
55|18312|C|Dire Maul: Alzzin the Wildshaper
55|280061|W|Blackmaw Hold: Bonesnout the Unbroken
55|11745|G|Blackrock Depths: Phalanx
55|260184|T|Quest: Blackmaw Counter-Offensive (Azshara)
55|21316|L|Quest: Deadwood of the North (Blackmaw Hold)
55|18692|F|Scholomance: Marduk Blackpool
55|17713|R|Maraudon: Princess Theradras
55|18314|R|Dire Maul: Alzzin the Wildshaper
55|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
55|274615|K|The Drowned City: Primeval Elemental
55|280056|M|Blackmaw Hold: Impaan the Imprisoner
60|12640|H|Crafted: Blacksmithing
60|22150|N|Quest: Falrin's Vendetta (Dire Maul)
60|273910|S|Crafted: Blacksmithing
60|13340|B|Stratholme: Baron Rivendare
60|252483|C|Crafted: Leatherworking
60|12936|W|Blackrock Spire: Warchief Rend Blackhand
60|273909|G|Crafted: Blacksmithing
60|13142|T|Blackrock Spire: General Drakkisath
60|22385|L|Crafted: Blacksmithing
60|273911|F|Crafted: Blacksmithing
60|17713|R|Maraudon: Princess Theradras
60|22339|R|Blackrock Spire: Lord Valthalak
60|13213|K|Blackrock Spire: Mother Smolderweb
60|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
60|279260|M|Crafted: Blacksmithing
]])
