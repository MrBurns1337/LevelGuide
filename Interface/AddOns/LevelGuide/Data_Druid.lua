-- LevelGuide: Druide (Wilder Kampf), Horde
-- Quelle: timesaver.gg, Feral Druid Leveling Gear (WoW Forever 1.60.1, Stand 13.11.2026)
-- Talente: Gleichgewicht 7 / Wilder Kampf 34 / Wiederherstellung 10 (timesaver.gg Druid Leveling Guide)

local _, ns = ...

local X = ns.CLASSES.DRUID
X.title = "Wilder-Kampf-Druide"
X.target = { 7, 34, 10 }
X.hasData = true
X.emptyText = "Für diese Stufe gibt es keine Liste. Nimm alles mit Stärke und Beweglichkeit mit."

X.bands = ns.BuildBands({
    titles = { "Einstieg", "Bärengestalt", "Katzengestalt", "Reisegestalt", "Terrorbär", "Endspurt" },
    tips = {
        { "Zorn und Mondfeuer zum Pullen", "Heilen zwischen den Kämpfen" },
        { "Ab 10 Quest für die Bärengestalt", "Waffenwerte zählen in Gestalten nicht" },
        { "Ab 20 Katzengestalt: Quest „The Great Cat Spirit“", "Krallenhieb, dann Zerfetzen" },
        { "Ab 30 Reisegestalt", "Lederverarbeitung lohnt sich für BiS-Teile" },
        { "Ab 40 Terrorbärengestalt", "Wilder Biss mit vollen Combopunkten" },
        { "Talente auf 7 / 34 / 10 bringen", "Schwarzfelstiefen, Düsterbruch und Stratholme" },
    },
}, [[
5|4958|B|Quest: Rite of Vision (Mulgore)
5|263421|C|Quest: The Criminal Element (Zephras Isle)
5|3435|W|Quest: Proof of Demise (Tirisfal Glades)
5|4914|G|Quest: Cutting Teeth (Durotar)
5|281266|T|Quest: Chakuyak (Mulgore)
5|4921|L|Quest: Burning Blade Medallion (Durotar)
5|4906|F|Quest: Rite of Vision (Mulgore)
5|257282|M|Quest: Foul Matriarch (Zephras Isle)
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
15|6480|L|Quest: Deviate Hides (Wailing Caverns)
15|273007|F|Ragefire Chasm: Bazzalan
15|281268|R|Quest: Forgotten Loa Idols (Durotar)
15|271203|M|Ruins of Lordaeron: Witherfang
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
20|270018|M|Quest: Leaders of the Fang (Wailing Caverns)
25|274155|H|Razorfen Kraul: Roogug
25|277204|N|Quest: Friend of the Library
25|5404|S|Wailing Caverns: Lady Anacondra
25|6449|B|Wailing Caverns: Skum
25|17005|C|Quest: King of the Foulweald (Ashenvale)
25|6902|W|Blackfathom Deeps: Old Serra'kis
25|10413|G|Wailing Caverns: Druid of the Fang
25|16659|T|Quest: Je'neu of the Earthen Ring (Ashenvale)
25|273647|L|Shadowfang Keep: Wolf Master Nandos
25|16977|F|Quest: Warsong Supplies (Ashenvale)
25|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
25|6321|R|Shadowfang Keep: Baron Silverlaine
25|273841|M|Blackfathom Deeps: Lorgus Jett
30|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
30|277204|N|Quest: Friend of the Library
30|273047|S|City of Dalaran: Unstable Sentinel
30|6449|B|Wailing Caverns: Skum
30|6670|C|Quest: The Den (Stonetalon Mountains)
30|6902|W|Blackfathom Deeps: Old Serra'kis
30|10413|G|Wailing Caverns: Druid of the Fang
30|273041|T|City of Dalaran: Mana Devourer
30|273647|L|Shadowfang Keep: Wolf Master Nandos
30|16977|F|Quest: Warsong Supplies (Ashenvale)
30|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
30|6748|R|Quest: Willix the Importer (Razorfen Kraul)
30|271766|M|Quest: Earthen Echo (Excavation Site: Wetlands)
35|6720|H|Quest: Frostmaw (Thunder Bluff)
35|273049|N|City of Dalaran: Shade of the Archmage
35|273047|S|City of Dalaran: Unstable Sentinel
35|274612|B|The Drowned City: Primeval Elemental
35|6670|C|Quest: The Den (Stonetalon Mountains)
35|274599|W|The Drowned City: Zul'Alai
35|4107|G|Quest: Tiger Mastery (Stranglethorn Vale)
35|273041|T|City of Dalaran: Mana Devourer
35|9624|L|Quest: Rig Wars (Gnomeregan)
35|16977|F|Quest: Warsong Supplies (Ashenvale)
35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
35|281634|R|Quest: Greater Friend of the Library
35|274601|M|The Drowned City: Var'Taka
40|275002|H|Krol'dok Stronghold: War Handler Ashka
40|274955|N|Quest: Jom-jom's Escape (Riverglades)
40|10774|S|Razorfen Downs: Glutton
40|274612|B|The Drowned City: Primeval Elemental
40|6670|C|Quest: The Den (Stonetalon Mountains)
40|274599|W|The Drowned City: Zul'Alai
40|287010|G|Krol'dok Stronghold: Twilight Outrider
40|273041|T|City of Dalaran: Mana Devourer
40|9624|L|Quest: Rig Wars (Gnomeregan)
40|4109|F|Quest: Excelsior (Stranglethorn Vale)
40|18585|R|Quest: Service to the Horde (Dustwallow Marsh)
40|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
40|7723|M|Scarlet Monastery: Scarlet Commander Mograine
45|20643|H|Quest: Oran's Gratitude (The Hinterlands)
45|4430|N|Quest: The Crown of Will (Hillsbrad Foothills)
45|9647|S|Quest: Rescue OOX-22/FE! (Feralas)
45|9512|B|Zul'Farrak: Sergeant Bly
45|277221|C|Quest: Lost for Words (Feralas)
45|274599|W|The Drowned City: Zul'Alai
45|287010|G|Krol'dok Stronghold: Twilight Outrider
45|17778|T|Quest: Vyletongue Corruption (Maraudon)
45|9624|L|Quest: Rig Wars (Gnomeregan)
45|4109|F|Quest: Excelsior (Stranglethorn Vale)
45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
45|275044|R|Quest: Bloodmaster's Ring (Riverglades)
45|275009|K|Krol'dok Stronghold: Overlord Mugg
45|9480|M|Zul'Farrak: Sergeant Bly
50|20643|H|Quest: Oran's Gratitude (The Hinterlands)
50|276740|N|Alcaz Prison: Katerina the Cleaner
50|276741|S|Alcaz Prison: The Questioner
50|11626|B|Blackrock Depths: High Interrogator Gerstahn
50|22274|C|Quest: A Better Ingredient
50|274599|W|The Drowned City: Zul'Alai
50|287010|G|Krol'dok Stronghold: Twilight Outrider
50|17778|T|Quest: Vyletongue Corruption (Maraudon)
50|276746|L|Alcaz Prison: Blazeroar
50|17728|F|Maraudon: Rotgrip
50|17713|R|Maraudon: Princess Theradras
50|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
50|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
50|275009|K|Krol'dok Stronghold: Overlord Mugg
50|276732|M|Alcaz Prison: Overseer Wrex
55|13404|H|Stratholme: The Unforgiven
55|276740|N|Alcaz Prison: Katerina the Cleaner
55|22241|S|Blackrock Depths: Warder Stilgiss
55|11626|B|Blackrock Depths: High Interrogator Gerstahn
55|22274|C|Quest: A Better Ingredient
55|270124|W|Quest: Lethtendris's Web (Dire Maul)
55|260211|G|Quest: Deadliest Catch (Azshara)
55|260196|T|Quest: Vek'zol (Blasted Lands)
55|276746|L|Alcaz Prison: Blazeroar
55|11675|F|Blackrock Depths: Anub'shiah
55|17713|R|Maraudon: Princess Theradras
55|18302|R|Dire Maul: Lethtendris
55|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
55|280060|K|Blackmaw Hold: Bonesnout the Unbroken
55|18725|M|Stratholme: Magistrate Barthilas
60|279253|H|Crafted: Leatherworking
60|19491|N|Quest: 1200 Tickets - Amulet of the Darkmoon
60|12927|S|Blackrock Spire: Pyroguard Emberseer
60|13340|B|Stratholme: Baron Rivendare
60|252483|C|Crafted: Leatherworking
60|18375|W|Dire Maul: Prince Tortheldrin
60|19049|G|Crafted: Leatherworking
60|19044|T|Crafted: Leatherworking
60|15065|L|Crafted: Leatherworking
60|273891|F|Crafted: Leatherworking
60|17713|R|Maraudon: Princess Theradras
60|13098|R|Blackrock Spire: General Drakkisath
60|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
60|13213|K|Blackrock Spire: Mother Smolderweb
60|19167|M|Crafted: Blacksmithing
]])
