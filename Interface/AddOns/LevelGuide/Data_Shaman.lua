-- LevelGuide: Schamane (Verstärkung), Horde
-- Quelle: timesaver.gg, Enhancement Shaman Leveling Gear (WoW Forever 1.60.1, Stand 13.11.2026)
-- Talente: Elementar 18 / Verstärkung 25 / Wiederherstellung 8 (timesaver.gg Shaman Leveling Guide)

local _, ns = ...

local X = ns.CLASSES.SHAMAN
X.title = "Verstärkungs-Schamane"
X.target = { 18, 25, 8 }
X.hasData = true
X.emptyText = "Für diese Stufe gibt es keine Liste. Nimm alles mit Stärke, Beweglichkeit und Ausdauer mit."

X.bands = ns.BuildBands({
    titles = { "Einstieg", "Feuertotem", "Wassertotem", "Windzorn", "Kettenheilung", "Endspurt" },
    tips = {
        { "Ab 4 Quest für das Erdtotem", "Blitzschlag zum Pullen, dann Nahkampf" },
        { "Ab 10 Feuertotem bei Searn Firewarder (Orgrimmar)", "Erdschock zum Unterbrechen" },
        { "Ab 20 Wassertotem-Quest", "Ab 25 Sturmschlag" },
        { "Ab 30 Lufttotem und Windzorn-Waffe", "Langsame Zweihandwaffe wählen" },
        { "Ab 40 Kettenheilung", "Kettenrüstung ab 40 tragen" },
        { "Talente auf 18 / 25 / 8 bringen", "Schwarzfelstiefen, Düsterbruch und Stratholme" },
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
10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
10|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
10|263338|W|Quest: Tower Defense (Zephras Isle)
10|4940|G|Quest: Zalazane (Durotar)
10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
10|263330|L|Quest: Unfortunate News (Zephras Isle)
10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
10|281268|R|Quest: Forgotten Loa Idols (Durotar)
10|257345|M|Quest: Return to Valanaar (Zephras Isle)
15|14149|B|Ragefire Chasm: Taragaman the Hungerer
15|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
15|271202|W|Ruins of Lordaeron: Witherfang
15|263306|G|Quest: Mercy Falls on Deaf Ears (Zephras Isle)
15|263405|T|Quest: Confront Lorthuna (Zephras Isle)
15|2818|L|Quest: Pyrewood Ambush (Silverpine Forest)
15|273007|F|Ragefire Chasm: Bazzalan
15|281268|R|Quest: Forgotten Loa Idols (Durotar)
15|271203|M|Ruins of Lordaeron: Witherfang
20|252447|H|Crafted: Leatherworking
20|273088|N|Wailing Caverns: Lady Anacondra
20|5404|S|Wailing Caverns: Lady Anacondra
20|6449|B|Wailing Caverns: Skum
20|271212|C|Ruins of Lordaeron: Viktor the Vile
20|271202|W|Ruins of Lordaeron: Witherfang
20|10413|G|Wailing Caverns: Druid of the Fang
20|263405|T|Quest: Confront Lorthuna (Zephras Isle)
20|10410|L|Wailing Caverns: Lord Cobrahn
20|10411|F|Wailing Caverns: Lord Serpentis
20|5351|R|Quest: Hezrul Bloodmark (The Barrens)
20|279867|R|Quest: Unending Torment (Undercity)
20|270018|M|Quest: Leaders of the Fang (Wailing Caverns)
25|274155|H|Razorfen Kraul: Roogug
25|273088|N|Wailing Caverns: Lady Anacondra
25|270023|S|Quest: Deathstalkers in Shadowfang (Shadowfang Keep)
25|6314|B|Shadowfang Keep: Wolf Master Nandos
25|6473|C|Wailing Caverns: Lord Pythas
25|6902|W|Blackfathom Deeps: Old Serra'kis
25|10413|G|Wailing Caverns: Druid of the Fang
25|16987|T|Quest: Bloodfury Bloodline (Stonetalon Mountains)
25|273647|L|Shadowfang Keep: Wolf Master Nandos
25|3741|F|Quest: Elixir of Pain (Hillsbrad Foothills)
25|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
25|281673|R|Quest: The Offering of Blood (Silverpine Forest)
25|273643|K|Shadowfang Keep: Commander Springvale
25|274152|K|Razorfen Kraul: Roogug
25|6905|M|Blackfathom Deeps: Gelihast
30|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
30|273088|N|Wailing Caverns: Lady Anacondra
30|273047|S|City of Dalaran: Unstable Sentinel
30|271719|B|Quest: Earthen Echo (Excavation Site: Wetlands)
30|273026|C|Excavation Site: Wetlands: Shadetooth
30|270042|W|Quest: A Fine Mess (Gnomeregan)
30|274159|G|Razorfen Kraul: Aggem Thorncurse
30|16987|T|Quest: Bloodfury Bloodline (Stonetalon Mountains)
30|6690|L|Razorfen Kraul: Agathelos the Raging
30|3741|F|Quest: Elixir of Pain (Hillsbrad Foothills)
30|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
30|281673|R|Quest: The Offering of Blood (Silverpine Forest)
30|273643|K|Shadowfang Keep: Commander Springvale
30|274152|K|Razorfen Kraul: Roogug
30|6687|M|Razorfen Kraul: Overlord Ramtusk
35|6720|H|Quest: Frostmaw (Thunder Bluff)
35|273049|N|City of Dalaran: Shade of the Archmage
35|273047|S|City of Dalaran: Unstable Sentinel
35|274612|B|The Drowned City: Primeval Elemental
35|273026|C|Excavation Site: Wetlands: Shadetooth
35|274599|W|The Drowned City: Zul'Alai
35|4107|G|Quest: Tiger Mastery (Stranglethorn Vale)
35|16987|T|Quest: Bloodfury Bloodline (Stonetalon Mountains)
35|6690|L|Razorfen Kraul: Agathelos the Raging
35|3741|F|Quest: Elixir of Pain (Hillsbrad Foothills)
35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
35|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
35|274615|K|The Drowned City: Primeval Elemental
35|273643|K|Shadowfang Keep: Commander Springvale
35|6687|M|Razorfen Kraul: Overlord Ramtusk
40|7719|H|Scarlet Monastery: Herod
40|273049|N|City of Dalaran: Shade of the Archmage
40|274607|S|The Drowned City: Deathless Marrow
40|274612|B|The Drowned City: Primeval Elemental
40|6773|C|Quest: Khan Hratha (Desolace)
40|270073|W|Quest: Foul Magics (Arathi Highlands)
40|10331|G|Scarlet Monastery: Scarlet Centurion
40|10768|T|Razorfen Downs: Ragglesnout
40|274943|L|Quest: Snargl's Snout (Riverglades)
40|273042|F|City of Dalaran: Mana Devourer
40|18585|R|Quest: Service to the Horde (Dustwallow Marsh)
40|270081|R|Quest: Bring the End (Razorfen Downs)
40|274615|K|The Drowned City: Primeval Elemental
40|273643|K|Shadowfang Keep: Commander Springvale
40|7723|M|Scarlet Monastery: Scarlet Commander Mograine
45|7719|H|Scarlet Monastery: Herod
45|273049|N|City of Dalaran: Shade of the Archmage
45|9411|S|Uldaman: Ancient Stone Keeper
45|274612|B|The Drowned City: Primeval Elemental
45|274639|C|Zul'Farrak: Theka the Martyr
45|270073|W|Quest: Foul Magics (Arathi Highlands)
45|10331|G|Scarlet Monastery: Scarlet Centurion
45|10768|T|Razorfen Downs: Ragglesnout
45|17754|L|Maraudon: Lord Vyletongue
45|273042|F|City of Dalaran: Mana Devourer
45|275044|R|Quest: Bloodmaster's Ring (Riverglades)
45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
45|275009|K|Krol'dok Stronghold: Overlord Mugg
45|274641|K|Zul'Farrak: Theka the Martyr
45|9413|M|Uldaman: Archaedas
50|7719|H|Scarlet Monastery: Herod
50|276740|N|Alcaz Prison: Katerina the Cleaner
50|9411|S|Uldaman: Ancient Stone Keeper
50|11626|B|Blackrock Depths: High Interrogator Gerstahn
50|276739|C|Alcaz Prison: Katerina the Cleaner
50|17714|W|Maraudon: Princess Theradras
50|17736|G|Maraudon: Landslide
50|10768|T|Razorfen Downs: Ragglesnout
50|17754|L|Maraudon: Lord Vyletongue
50|22240|F|Blackrock Depths: High Interrogator Gerstahn
50|17713|R|Maraudon: Princess Theradras
50|11862|R|Quest: Bone-Bladed Weapons (Orgrimmar)
50|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
50|275009|K|Krol'dok Stronghold: Overlord Mugg
50|9413|M|Uldaman: Archaedas
55|7719|H|Scarlet Monastery: Herod
55|276740|N|Alcaz Prison: Katerina the Cleaner
55|277117|S|Blackrock Depths: Grizzle
55|11626|B|Blackrock Depths: High Interrogator Gerstahn
55|11726|C|Blackrock Depths: Gorosh the Dervish
55|17714|W|Maraudon: Princess Theradras
55|16672|G|Blackrock Spire: Pyroguard Emberseer
55|22242|T|Blackrock Depths: Verek
55|11728|L|Blackrock Depths: Ok'thor the Breaker
55|22240|F|Blackrock Depths: High Interrogator Gerstahn
55|17713|R|Maraudon: Princess Theradras
55|18314|R|Dire Maul: Alzzin the Wildshaper
55|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
55|280060|K|Blackmaw Hold: Bonesnout the Unbroken
55|280056|M|Blackmaw Hold: Impaan the Imprisoner
60|13404|H|Stratholme: The Unforgiven
60|22150|N|Quest: Falrin's Vendetta (Dire Maul)
60|12927|S|Blackrock Spire: Pyroguard Emberseer
60|13340|B|Stratholme: Baron Rivendare
60|252483|C|Crafted: Leatherworking
60|13211|W|Blackrock Spire: Halycon
60|20133|G|Quest: The Darkreaver Menace
60|19044|T|Crafted: Leatherworking
60|252606|L|Crafted: Leatherworking
60|13967|F|Scholomance: Kirtonos the Herald
60|17713|R|Maraudon: Princess Theradras
60|18314|R|Dire Maul: Alzzin the Wildshaper
60|13213|K|Blackrock Spire: Mother Smolderweb
60|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
60|279260|M|Crafted: Blacksmithing
]])
