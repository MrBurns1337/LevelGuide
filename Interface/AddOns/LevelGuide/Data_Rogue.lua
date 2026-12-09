-- LevelGuide: Schurke (Kampf), Horde
-- Quelle: timesaver.gg, Combat Rogue Leveling Gear (WoW Forever 1.60.1, Stand 13.11.2026)
-- Talente: Meucheln 16 / Kampf 35 / Täuschung 0 (timesaver.gg Rogue Leveling Guide)

local _, ns = ...

local X = ns.CLASSES.ROGUE
X.title = "Kampf-Schurke"
X.target = { 16, 35, 0 }
X.hasData = true
X.emptyText = "Für diese Stufe gibt es keine Liste. Nimm alles mit Beweglichkeit mit."

X.bands = ns.BuildBands({
    titles = { "Einstieg", "Beidhändigkeit", "Gifte", "Auge von Bhossca", "Klingenwirbel", "Endspurt" },
    tips = {
        { "Finsterer Stoß und Ausweiden", "Erste Hilfe früh mitleveln" },
        { "Ab 10 Beidhändigkeit (Klinge der List)", "Schnelle Nebenhand, langsame Haupthand" },
        { "Ab 20 Gift-Quest „Mission: Possible But Not Probable“", "Sofortgift auf beide Waffen" },
        { "Ab 30 Auge von Bhossca holen", "Riposte nach jedem Parieren" },
        { "Klingenwirbel bei mehreren Gegnern", "Erste Hilfe auf Maximum" },
        { "Talente auf 16 / 35 / 0 bringen", "Schwarzfelstiefen, Düsterbruch und Stratholme" },
    },
}, [[
5|4958|B|Quest: Rite of Vision (Mulgore)
5|263421|C|Quest: The Criminal Element (Zephras Isle)
5|3435|W|Quest: Proof of Demise (Tirisfal Glades)
5|4914|G|Quest: Cutting Teeth (Durotar)
5|281266|T|Quest: Chakuyak (Mulgore)
5|4921|L|Quest: Burning Blade Medallion (Durotar)
5|4906|F|Quest: Rite of Vision (Mulgore)
5|4924|M|Quest: Vile Familiars (Durotar)
5|4925|O|Quest: Vile Familiars (Durotar)
5|4362|D|Crafted: Engineering
10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
10|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
10|263338|W|Quest: Tower Defense (Zephras Isle)
10|4940|G|Quest: Zalazane (Durotar)
10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
10|263330|L|Quest: Unfortunate News (Zephras Isle)
10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
10|281268|R|Quest: Forgotten Loa Idols (Durotar)
10|4971|M|Quest: The Demon Scarred Cloak (Mulgore)
10|257346|O|Quest: Return to Valanaar (Zephras Isle)
10|3079|D|Quest: The Demon Scarred Cloak (Mulgore)
15|279899|B|Quest: An Ancient Grudge (The Hall of Thanes)
15|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
15|271202|W|Ruins of Lordaeron: Witherfang
15|263306|G|Quest: Mercy Falls on Deaf Ears (Zephras Isle)
15|263405|T|Quest: Confront Lorthuna (Zephras Isle)
15|6480|L|Quest: Deviate Hides (Wailing Caverns)
15|273007|F|Ragefire Chasm: Bazzalan
15|281268|R|Quest: Forgotten Loa Idols (Durotar)
15|272998|M|Ragefire Chasm: Oggleflint
15|271204|O|Ruins of Lordaeron: The Baron
15|3079|D|Quest: The Demon Scarred Cloak (Mulgore)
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
20|6504|M|Quest: Leaders of the Fang (Wailing Caverns)
20|6633|O|Shadowfang Keep: Razorclaw the Butcher
20|5309|D|Quest: The Guns of Northwatch (The Barrens)
25|274155|H|Razorfen Kraul: Roogug
25|277204|N|Quest: Friend of the Library
25|5404|S|Wailing Caverns: Lady Anacondra
25|6449|B|Wailing Caverns: Skum
25|17005|C|Quest: King of the Foulweald (Ashenvale)
25|270032|W|Quest: Blackfathom Villainy (Blackfathom Deeps)
25|10413|G|Wailing Caverns: Druid of the Fang
25|16659|T|Quest: Je'neu of the Earthen Ring (Ashenvale)
25|273647|L|Shadowfang Keep: Wolf Master Nandos
25|16977|F|Quest: Warsong Supplies (Ashenvale)
25|277210|R|Quest: The Horn of Xelthos
25|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
25|11121|M|Blackfathom Deeps: Lady Sarevess
25|6220|O|Shadowfang Keep: Archmage Arugal
25|217315|D|Quest: Scramble (Stonetalon Mountains)
30|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
30|277204|N|Quest: Friend of the Library
30|273047|S|City of Dalaran: Unstable Sentinel
30|273045|B|City of Dalaran: Arcanic Enigma
30|6670|C|Quest: The Den (Stonetalon Mountains)
30|270032|W|Quest: Blackfathom Villainy (Blackfathom Deeps)
30|274159|G|Razorfen Kraul: Aggem Thorncurse
30|16659|T|Quest: Je'neu of the Earthen Ring (Ashenvale)
30|6690|L|Razorfen Kraul: Agathelos the Raging
30|16977|F|Quest: Warsong Supplies (Ashenvale)
30|277210|R|Quest: The Horn of Xelthos
30|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
30|7683|M|Scarlet Monastery: Interrogator Vishas
30|16886|O|Quest: Baron Aquanis (Ashenvale)
30|273029|D|Excavation Site: Wetlands: Relic Guardian
35|6720|H|Quest: Frostmaw (Thunder Bluff)
35|273049|N|City of Dalaran: Shade of the Archmage
35|273047|S|City of Dalaran: Unstable Sentinel
35|274612|B|The Drowned City: Primeval Elemental
35|6670|C|Quest: The Den (Stonetalon Mountains)
35|274599|W|The Drowned City: Zul'Alai
35|7756|G|Scarlet Monastery: Houndmaster Loksey
35|16659|T|Quest: Je'neu of the Earthen Ring (Ashenvale)
35|9624|L|Quest: Rig Wars (Gnomeregan)
35|16977|F|Quest: Warsong Supplies (Ashenvale)
35|277210|R|Quest: The Horn of Xelthos
35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
35|274603|M|The Drowned City: Captain Dreadrise
35|277246|O|Quest: The Eye of Bhossca
35|273029|D|Excavation Site: Wetlands: Relic Guardian
40|275002|H|Krol'dok Stronghold: War Handler Ashka
40|17772|N|Quest: Shadowshard Fragments (Maraudon)
40|10774|S|Razorfen Downs: Glutton
40|274612|B|The Drowned City: Primeval Elemental
40|6670|C|Quest: The Den (Stonetalon Mountains)
40|274599|W|The Drowned City: Zul'Alai
40|287010|G|Krol'dok Stronghold: Twilight Outrider
40|16659|T|Quest: Je'neu of the Earthen Ring (Ashenvale)
40|9624|L|Quest: Rig Wars (Gnomeregan)
40|9398|F|Uldaman: Eric "The Swift"
40|277210|R|Quest: The Horn of Xelthos
40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
40|10823|M|Quest: Bring the End (Razorfen Downs)
40|6802|O|Quest: Into The Scarlet Monastery (Scarlet Monastery)
40|273029|D|Excavation Site: Wetlands: Relic Guardian
45|20643|H|Quest: Oran's Gratitude (The Hinterlands)
45|4430|N|Quest: The Crown of Will (Hillsbrad Foothills)
45|9647|S|Quest: Rescue OOX-22/FE! (Feralas)
45|9512|B|Zul'Farrak: Sergeant Bly
45|277221|C|Quest: Lost for Words (Feralas)
45|274599|W|The Drowned City: Zul'Alai
45|287010|G|Krol'dok Stronghold: Twilight Outrider
45|17778|T|Quest: Vyletongue Corruption (Maraudon)
45|9624|L|Quest: Rig Wars (Gnomeregan)
45|9398|F|Uldaman: Eric "The Swift"
45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
45|275044|R|Quest: Bloodmaster's Ring (Riverglades)
45|275009|K|Krol'dok Stronghold: Overlord Mugg
45|11086|M|Zul'Farrak: Chief Ukorz Sandscalp
45|17752|O|Maraudon: Lord Vyletongue
45|277254|D|Quest: Greater Friend of the Library
50|19984|H|Quest: The Azure Key
50|276740|N|Alcaz Prison: Katerina the Cleaner
50|276741|S|Alcaz Prison: The Questioner
50|11626|B|Blackrock Depths: High Interrogator Gerstahn
50|11193|C|Quest: Broken Alliances (Badlands)
50|274599|W|The Drowned City: Zul'Alai
50|287010|G|Krol'dok Stronghold: Twilight Outrider
50|17778|T|Quest: Vyletongue Corruption (Maraudon)
50|276746|L|Alcaz Prison: Blazeroar
50|17728|F|Maraudon: Rotgrip
50|17713|R|Maraudon: Princess Theradras
50|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
50|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
50|275009|K|Krol'dok Stronghold: Overlord Mugg
50|10804|M|The Temple of Atal'Hakkar: Ogom the Wretched
50|276738|O|Alcaz Prison: Katerina the Cleaner
50|11629|D|Blackrock Depths: Houndmaster Grebmar
55|13404|H|Stratholme: The Unforgiven
55|276740|N|Alcaz Prison: Katerina the Cleaner
55|22241|S|Blackrock Depths: Warder Stilgiss
55|11626|B|Blackrock Depths: High Interrogator Gerstahn
55|11193|C|Quest: Broken Alliances (Badlands)
55|274599|W|The Drowned City: Zul'Alai
55|260211|G|Quest: Deadliest Catch (Azshara)
55|11686|T|Blackrock Depths: Eviscerator
55|276746|L|Alcaz Prison: Blazeroar
55|17728|F|Maraudon: Rotgrip
55|17713|R|Maraudon: Princess Theradras
55|18314|R|Dire Maul: Alzzin the Wildshaper
55|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
55|275009|K|Krol'dok Stronghold: Overlord Mugg
55|10847|M|The Temple of Atal'Hakkar: Shade of Eranikus
55|18310|O|Dire Maul: Alzzin the Wildshaper
55|18323|D|Dire Maul: Zevrim Thornhoof
60|13404|H|Stratholme: The Unforgiven
60|22150|N|Quest: Falrin's Vendetta (Dire Maul)
60|12927|S|Blackrock Spire: Pyroguard Emberseer
60|13340|B|Stratholme: Baron Rivendare
60|252483|C|Crafted: Leatherworking
60|12966|W|Blackrock Spire: The Beast
60|21278|G|Crafted: Leatherworking
60|19044|T|Crafted: Leatherworking
60|273928|L|Crafted: Leatherworking
60|273931|F|Crafted: Leatherworking
60|17713|R|Maraudon: Princess Theradras
60|280015|R|The Shaper's Terrace: Venomridge
60|18465|K|Quest: Garona: A Study on Stealth and Treachery (Dire Maul)
60|13213|K|Blackrock Spire: Mother Smolderweb
60|279261|M|Crafted: Blacksmithing
60|22384|O|Crafted: Blacksmithing
60|18323|D|Dire Maul: Zevrim Thornhoof
]])
