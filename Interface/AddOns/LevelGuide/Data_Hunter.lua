-- LevelGuide: Jäger (Tierherrschaft), Horde
-- Quelle: timesaver.gg, Beast Mastery Hunter Leveling Gear (WoW Forever 1.60.1, Stand 13.11.2026)
-- Talente: Tierherrschaft 32 / Treffsicherheit 14 / Überleben 5 (timesaver.gg Hunter Leveling Guide)

local _, ns = ...

local X = ns.CLASSES.HUNTER
X.title = "Tierherrschafts-Jäger"
X.target = { 32, 14, 5 }
X.hasData = true
X.emptyText = "Für diese Stufe gibt es keine Liste. Nimm alles mit Beweglichkeit mit."

X.bands = ns.BuildBands({
    titles = { "Einstieg", "Begleiter", "Klippenläufer", "Aspekt des Wildtiers", "Rudel", "Endspurt" },
    tips = {
        { "Schlangenbiss plus Automatischer Schuss", "Genug Munition mitnehmen" },
        { "Ab 10 Tier zähmen", "Ab 12 Tier heilen" },
        { "Ab 20 Klippenläufer-Ziel (The Sacred Flame)", "Tier immer zuerst angreifen lassen" },
        { "Ab 30 Aspekt des Wildtiers", "Tierfutter für Zufriedenheit dabeihaben" },
        { "Ab 40 Aspekt des Rudels für Reisen", "Kettenrüstung ab 40 tragen" },
        { "Talente auf 32 / 14 / 5 bringen", "Ab 54 Sprengfalle" },
    },
}, [[
5|4958|B|Quest: Rite of Vision (Mulgore)
5|263421|C|Quest: The Criminal Element (Zephras Isle)
5|3435|W|Quest: Proof of Demise (Tirisfal Glades)
5|4914|G|Quest: Cutting Teeth (Durotar)
5|281266|T|Quest: Chakuyak (Mulgore)
5|4921|L|Quest: Burning Blade Medallion (Durotar)
5|4906|F|Quest: Rite of Vision (Mulgore)
5|5777|M|Quest: Rite of Strength (Mulgore)
5|273879|D|Quest: Foul Matriarch (Zephras Isle)
10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
10|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
10|263338|W|Quest: Tower Defense (Zephras Isle)
10|4940|G|Quest: Zalazane (Durotar)
10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
10|263330|L|Quest: Unfortunate News (Zephras Isle)
10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
10|281268|R|Quest: Forgotten Loa Idols (Durotar)
10|4939|M|Quest: Skull Rock (Durotar)
10|3079|D|Quest: The Demon Scarred Cloak (Mulgore)
15|286744|B|Quest: Rear Guard Patrol (Tirisfal Glades)
15|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
15|271202|W|Ruins of Lordaeron: Witherfang
15|263306|G|Quest: Mercy Falls on Deaf Ears (Zephras Isle)
15|263405|T|Quest: Confront Lorthuna (Zephras Isle)
15|6480|L|Quest: Deviate Hides (Wailing Caverns)
15|273007|F|Ragefire Chasm: Bazzalan
15|281268|R|Quest: Forgotten Loa Idols (Durotar)
15|271203|M|Ruins of Lordaeron: Witherfang
15|272999|D|Ragefire Chasm: Oggleflint
20|252504|H|Crafted: Leatherworking
20|277204|N|Quest: Friend of the Library
20|5404|S|Wailing Caverns: Lady Anacondra
20|6449|B|Wailing Caverns: Skum
20|271212|C|Ruins of Lordaeron: Viktor the Vile
20|271202|W|Ruins of Lordaeron: Witherfang
20|10413|G|Wailing Caverns: Druid of the Fang
20|10412|T|Wailing Caverns: Lady Anacondra
20|10410|L|Wailing Caverns: Lord Cobrahn
20|10411|F|Wailing Caverns: Lord Serpentis
20|5351|R|Quest: Hezrul Bloodmark (The Barrens)
20|3235|R|Quest: A Husband's Revenge (Silverpine Forest)
20|6505|M|Quest: Leaders of the Fang (Wailing Caverns)
20|6469|D|Wailing Caverns: Lord Serpentis
25|274155|H|Razorfen Kraul: Roogug
25|277204|N|Quest: Friend of the Library
25|5404|S|Wailing Caverns: Lady Anacondra
25|6449|B|Wailing Caverns: Skum
25|17005|C|Quest: King of the Foulweald (Ashenvale)
25|271202|W|Ruins of Lordaeron: Witherfang
25|10413|G|Wailing Caverns: Druid of the Fang
25|5355|T|Quest: Isha Awak (The Barrens)
25|273647|L|Shadowfang Keep: Wolf Master Nandos
25|16977|F|Quest: Warsong Supplies (Ashenvale)
25|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
25|5351|R|Quest: Hezrul Bloodmark (The Barrens)
25|274152|K|Razorfen Kraul: Roogug
25|6505|M|Quest: Leaders of the Fang (Wailing Caverns)
25|273843|D|Blackfathom Deeps: Lorgus Jett
30|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
30|277204|N|Quest: Friend of the Library
30|273047|S|City of Dalaran: Unstable Sentinel
30|6449|B|Wailing Caverns: Skum
30|273026|C|Excavation Site: Wetlands: Shadetooth
30|15462|W|Quest: Protect Kanati Greycloud (Thousand Needles)
30|6784|G|Quest: Centaur Bounty (Desolace)
30|273041|T|City of Dalaran: Mana Devourer
30|273647|L|Shadowfang Keep: Wolf Master Nandos
30|16977|F|Quest: Warsong Supplies (Ashenvale)
30|6748|R|Quest: Willix the Importer (Razorfen Kraul)
30|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
30|274152|K|Razorfen Kraul: Roogug
30|6679|M|Razorfen Kraul: Razorfen Spearhide
30|273029|D|Excavation Site: Wetlands: Relic Guardian
35|6720|H|Quest: Frostmaw (Thunder Bluff)
35|273049|N|City of Dalaran: Shade of the Archmage
35|273047|S|City of Dalaran: Unstable Sentinel
35|6745|B|Quest: Alliance Relations (Orgrimmar)
35|273026|C|Excavation Site: Wetlands: Shadetooth
35|274599|W|The Drowned City: Zul'Alai
35|4107|G|Quest: Tiger Mastery (Stranglethorn Vale)
35|273041|T|City of Dalaran: Mana Devourer
35|9624|L|Quest: Rig Wars (Gnomeregan)
35|16977|F|Quest: Warsong Supplies (Ashenvale)
35|281634|R|Quest: Greater Friend of the Library
35|6748|R|Quest: Willix the Importer (Razorfen Kraul)
35|274152|K|Razorfen Kraul: Roogug
35|273037|M|City of Dalaran: Fel Ancient
35|274604|D|The Drowned City: Captain Dreadrise
40|7719|H|Scarlet Monastery: Herod
40|10769|N|Razorfen Downs: Mordresh Fire Eye
40|274996|S|Krol'dok Stronghold: Slavecrusher Grox
40|4114|B|Quest: Keep An Eye Out (Stranglethorn Vale)
40|6773|C|Quest: Khan Hratha (Desolace)
40|10358|W|Quest: Power Stones (Uldaman)
40|10331|G|Scarlet Monastery: Scarlet Centurion
40|15588|T|Quest: Clam Bait (Desolace)
40|271209|L|Ruins of Lordaeron: Bjork
40|273042|F|City of Dalaran: Mana Devourer
40|281634|R|Quest: Greater Friend of the Library
40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
40|274152|K|Razorfen Kraul: Roogug
40|273037|M|City of Dalaran: Fel Ancient
40|9400|D|Uldaman: Baelog
45|7719|H|Scarlet Monastery: Herod
45|277981|N|Quest: The Offense of Grom'gol (Stranglethorn Vale)
45|274996|S|Krol'dok Stronghold: Slavecrusher Grox
45|9512|B|Zul'Farrak: Sergeant Bly
45|6773|C|Quest: Khan Hratha (Desolace)
45|10358|W|Quest: Power Stones (Uldaman)
45|10331|G|Scarlet Monastery: Scarlet Centurion
45|270087|T|Quest: Overlord Mok'Morokk's Concern (Dustwallow Marsh)
45|17754|L|Maraudon: Lord Vyletongue
45|273042|F|City of Dalaran: Mana Devourer
45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
45|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
45|275009|K|Krol'dok Stronghold: Overlord Mugg
45|274152|K|Razorfen Kraul: Roogug
45|9480|M|Zul'Farrak: Sergeant Bly
45|274646|D|Zul'Farrak: Sergeant Bly
50|7719|H|Scarlet Monastery: Herod
50|276740|N|Alcaz Prison: Katerina the Cleaner
50|274996|S|Krol'dok Stronghold: Slavecrusher Grox
50|11626|B|Blackrock Depths: High Interrogator Gerstahn
50|276739|C|Alcaz Prison: Katerina the Cleaner
50|270110|W|Quest: Facing Negolash (Stranglethorn Vale)
50|10331|G|Scarlet Monastery: Scarlet Centurion
50|19125|T|Quest: Fiery Menace! (Searing Gorge)
50|17754|L|Maraudon: Lord Vyletongue
50|11627|F|Blackrock Depths: Houndmaster Grebmar
50|17713|R|Maraudon: Princess Theradras
50|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
50|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
50|19992|K|Quest: The Green Drake
50|9480|M|Zul'Farrak: Sergeant Bly
50|17717|D|Maraudon: Tinkerer Gizlock
55|11124|H|Quest: Jammal'an the Prophet (The Temple of Atal'Hakkar)
55|276740|N|Alcaz Prison: Katerina the Cleaner
55|277117|S|Blackrock Depths: Grizzle
55|11626|B|Blackrock Depths: High Interrogator Gerstahn
55|11726|C|Blackrock Depths: Gorosh the Dervish
55|270125|W|Quest: Lethtendris's Web (Dire Maul)
55|16672|G|Blackrock Spire: Pyroguard Emberseer
55|19125|T|Quest: Fiery Menace! (Searing Gorge)
55|17754|L|Maraudon: Lord Vyletongue
55|22240|F|Blackrock Depths: High Interrogator Gerstahn
55|18314|R|Dire Maul: Alzzin the Wildshaper
55|17713|R|Maraudon: Princess Theradras
55|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
55|19992|K|Quest: The Green Drake
55|280056|M|Blackmaw Hold: Impaan the Imprisoner
55|12651|D|Blackrock Spire: Shadow Hunter Vosh'gajin
60|13404|H|Stratholme: The Unforgiven
60|22340|N|Blackrock Spire: Lord Valthalak
60|12927|S|Blackrock Spire: Pyroguard Emberseer
60|18511|B|Crafted: Leatherworking
60|252483|C|Crafted: Leatherworking
60|13211|W|Blackrock Spire: Halycon
60|13963|G|Quest: Warlord's Command (Blackrock Spire)
60|18393|T|Dire Maul: Tendris Warpwood
60|18736|L|Stratholme: Crypt Beast
60|13967|F|Scholomance: Kirtonos the Herald
60|18314|R|Dire Maul: Alzzin the Wildshaper
60|280015|R|The Shaper's Terrace: Venomridge
60|13213|K|Blackrock Spire: Mother Smolderweb
60|249469|K|Crafted: Enchanting
60|279910|M|Quest: The Dark Crystal (The Shaper's Terrace)
60|18282|D|Crafted: Engineering
]])
