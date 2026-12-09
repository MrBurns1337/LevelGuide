-- LevelGuide: Krieger (Schutz), Horde
-- Quelle: timesaver.gg, Protection Warrior Leveling Gear (WoW Forever 1.60.1, Stand 13.11.2026)
-- Talente: Waffen 10 / Furor 10 / Schutz 31 (timesaver.gg Warrior Leveling Guide)

local _, ns = ...

local X = ns.CLASSES.WARRIOR
X.title = "Schutz-Krieger"
X.target = { 10, 10, 31 }
X.hasData = true
X.emptyText = "Für diese Stufe gibt es keine Liste. Nimm alles mit Stärke und Ausdauer mit."

X.bands = ns.BuildBands({
    titles = { "Einstieg", "Verteidigung", "Erste Dungeons", "Berserker", "Schildschlag", "Endspurt" },
    tips = {
        { "Siegesrausch nach jedem Kill nutzen", "Erste Hilfe früh mitleveln" },
        { "Ab 10 Quest für Verteidigungshaltung", "Wut sparen für Heldenhaften Stoß" },
        { "Schild plus Einhandwaffe für Dungeons", "Erste Hilfe weiter hochziehen" },
        { "Ab 30 Quest für Berserkerhaltung (Fray Island)", "Ab Schurkenstufe in Schutz investieren" },
        { "Ab 40 Schildschlag", "Plattenrüstung ab 40 tragen" },
        { "Talente auf 10 / 10 / 31 bringen", "Schwarzfelstiefen, Düsterbruch und Stratholme" },
    },
}, [[
5|4958|B|Quest: Rite of Vision (Mulgore)
5|4922|C|Quest: Burning Blade Medallion (Durotar)
5|11849|W|Quest: Scavenging Deathknell (Tirisfal Glades)
5|4910|G|Quest: The Hunt Begins (Mulgore)
5|3437|T|Quest: Proof of Demise (Tirisfal Glades)
5|263423|L|Quest: The Criminal Element (Zephras Isle)
5|257257|F|Quest: Aggressive Encroachment (Zephras Isle)
5|1383|M|Quest: Rite of Strength (Mulgore)
5|4911|O|Quest: Attack on Camp Narache (Mulgore)
5|4362|D|Crafted: Engineering
10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
10|263333|C|Quest: Unfortunate News (Zephras Isle)
10|263338|W|Quest: Tower Defense (Zephras Isle)
10|263337|G|Quest: Breaking the Breaker (Zephras Isle)
10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
10|263340|L|Quest: Tower Defense (Zephras Isle)
10|281285|F|Quest: Hides for the Forsaken (Tirisfal Glades)
10|281268|R|Quest: Forgotten Loa Idols (Durotar)
10|7326|M|Quest: Forged Steel
10|275290|O|Quest: The Skybreaker Bulwark
10|277255|D|Quest: Leonid's Letter (Tirisfal Glades)
15|279899|B|Quest: An Ancient Grudge (The Hall of Thanes)
15|271205|C|Ruins of Lordaeron: The Baron
15|271202|W|Ruins of Lordaeron: Witherfang
15|263337|G|Quest: Breaking the Breaker (Zephras Isle)
15|271201|T|Ruins of Lordaeron: Witherfang
15|6480|L|Quest: Deviate Hides (Wailing Caverns)
15|5320|F|Quest: Stolen Booty (The Barrens)
15|281268|R|Quest: Forgotten Loa Idols (Durotar)
15|271204|M|Ruins of Lordaeron: The Baron
15|5325|O|Quest: Samophlange (The Barrens)
15|277255|D|Quest: Leonid's Letter (Tirisfal Glades)
20|250529|H|Crafted: Blacksmithing
20|277204|N|Quest: Friend of the Library
20|5404|S|Wailing Caverns: Lady Anacondra
20|6449|B|Wailing Caverns: Skum
20|6627|C|Wailing Caverns: Mutanus the Devourer
20|279875|W|Quest: Light's Justice (Ruins of Lordaeron)
20|10413|G|Wailing Caverns: Druid of the Fang
20|271201|T|Ruins of Lordaeron: Witherfang
20|10410|L|Wailing Caverns: Lord Cobrahn
20|271211|F|Ruins of Lordaeron: Viktor the Vile
20|5351|R|Quest: Hezrul Bloodmark (The Barrens)
20|3235|R|Quest: A Husband's Revenge (Silverpine Forest)
20|1292|M|Shadowfang Keep: Razorclaw the Butcher
20|271213|O|Ruins of Lordaeron: Rath'mael
20|5309|D|Quest: The Guns of Northwatch (The Barrens)
25|274155|H|Razorfen Kraul: Roogug
25|277204|N|Quest: Friend of the Library
25|270024|S|Quest: Deathstalkers in Shadowfang (Shadowfang Keep)
25|6340|B|Shadowfang Keep: Fenrus the Devourer
25|6627|C|Wailing Caverns: Mutanus the Devourer
25|270032|W|Quest: Blackfathom Villainy (Blackfathom Deeps)
25|6906|G|Blackfathom Deeps: Gelihast
25|16659|T|Quest: Je'neu of the Earthen Ring (Ashenvale)
25|10410|L|Wailing Caverns: Lord Cobrahn
25|16977|F|Quest: Warsong Supplies (Ashenvale)
25|6414|R|Quest: Arugal Must Die (Shadowfang Keep)
25|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
25|1292|M|Shadowfang Keep: Razorclaw the Butcher
25|7002|O|Quest: Blackfathom Villainy (Blackfathom Deeps)
25|273843|D|Blackfathom Deeps: Lorgus Jett
30|7130|H|Quest: Brutal Helm
30|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
30|273028|S|Excavation Site: Wetlands: Relic Guardian
30|6340|B|Shadowfang Keep: Fenrus the Devourer
30|7133|C|Quest: Brutal Hauberk
30|270032|W|Quest: Blackfathom Villainy (Blackfathom Deeps)
30|286992|G|City of Dalaran: Fragmented Sentry
30|273041|T|City of Dalaran: Mana Devourer
30|273022|L|Excavation Site: Wetlands: Saltspine
30|273025|F|Excavation Site: Wetlands: Shadetooth
30|6414|R|Quest: Arugal Must Die (Shadowfang Keep)
30|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
30|6692|M|Razorfen Kraul: Charlga Razorflank
30|6694|O|Razorfen Kraul: Charlga Razorflank
30|273029|D|Excavation Site: Wetlands: Relic Guardian
35|7130|H|Quest: Brutal Helm
35|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
35|273028|S|Excavation Site: Wetlands: Relic Guardian
35|274612|B|The Drowned City: Primeval Elemental
35|7133|C|Quest: Brutal Hauberk
35|274599|W|The Drowned City: Zul'Alai
35|286992|G|City of Dalaran: Fragmented Sentry
35|15588|T|Quest: Clam Bait (Desolace)
35|287002|L|The Drowned City: Risen Sentry
35|273025|F|Excavation Site: Wetlands: Shadetooth
35|9588|R|Quest: Nogg's Ring Redo (Orgrimmar)
35|281634|R|Quest: Greater Friend of the Library
35|274603|M|The Drowned City: Captain Dreadrise
35|6725|O|Quest: A Vengeful Fate (Razorfen Kraul)
35|274604|D|The Drowned City: Captain Dreadrise
40|9394|H|Uldaman: Eric "The Swift"
40|274385|N|Razorfen Downs: Glutton
40|7928|S|Crafted: Blacksmithing
40|274612|B|The Drowned City: Primeval Elemental
40|10775|C|Razorfen Downs: Tuten'kash
40|7938|G|Crafted: Blacksmithing
40|7926|L|Crafted: Blacksmithing
40|275003|F|Krol'dok Stronghold: War Handler Ashka
40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
40|281634|R|Quest: Greater Friend of the Library
40|6802|M|Quest: Into The Scarlet Monastery (Scarlet Monastery)
40|7726|O|Scarlet Monastery: Scarlet Commander Mograine
40|9400|D|Uldaman: Baelog
45|275006|H|Krol'dok Stronghold: Nar'gurk
45|275004|N|Krol'dok Stronghold: Nar'gurk
45|9476|S|Zul'Farrak: Chief Ukorz Sandscalp
45|271810|B|Quest: Corpsefeeder's Carapace (Shen'dralas)
45|10775|C|Razorfen Downs: Tuten'kash
45|18430|W|Vendor: Sergeant Ba'sha (Orgrimmar)
45|17770|G|Quest: Vyletongue Corruption (Maraudon)
45|12406|T|Crafted: Blacksmithing
45|7926|L|Crafted: Blacksmithing
45|9637|F|Quest: Deliver to MacKinley (Tanaris)
45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
45|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
45|275009|K|Krol'dok Stronghold: Overlord Mugg
45|275007|M|Krol'dok Stronghold: Overlord Mugg
45|275864|O|Maraudon: Lord Vyletongue
45|277254|D|Quest: Greater Friend of the Library
50|20521|H|Quest: Voodoo Feathers
50|276740|N|Alcaz Prison: Katerina the Cleaner
50|20517|S|Quest: Voodoo Feathers
50|276737|B|Alcaz Prison: Tidemistress Ca'zass
50|10775|C|Razorfen Downs: Tuten'kash
50|18430|W|Vendor: Sergeant Ba'sha (Orgrimmar)
50|19126|G|Quest: Curse These Fat Fingers (Searing Gorge)
50|276742|T|Alcaz Prison: The Questioner
50|17711|L|Maraudon: Princess Theradras
50|9637|F|Quest: Deliver to MacKinley (Tanaris)
50|17713|R|Maraudon: Princess Theradras
50|276734|R|Alcaz Prison: Overseer Wrex
50|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
50|4130|K|Quest: Facing Negolash (Stranglethorn Vale)
50|276738|M|Alcaz Prison: Katerina the Cleaner
50|11631|O|Blackrock Depths: Lord Roccor
50|277254|D|Quest: Greater Friend of the Library
55|20521|H|Quest: Voodoo Feathers
55|276740|N|Alcaz Prison: Katerina the Cleaner
55|16729|S|Blackrock Spire: The Beast
55|276737|B|Alcaz Prison: Tidemistress Ca'zass
55|11678|C|Blackrock Depths: Anub'shiah
55|280061|W|Blackmaw Hold: Bonesnout the Unbroken
55|11745|G|Blackrock Depths: Phalanx
55|260184|T|Quest: Blackmaw Counter-Offensive (Azshara)
55|11802|L|Blackrock Depths: Bael'Gar
55|22270|F|Blackrock Depths: Grizzle
55|17713|R|Maraudon: Princess Theradras
55|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
55|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
55|4130|K|Quest: Facing Negolash (Stranglethorn Vale)
55|10837|M|The Temple of Atal'Hakkar: Shade of Eranikus
55|280063|O|Blackmaw Hold: Withermaw
55|18323|D|Dire Maul: Zevrim Thornhoof
60|12640|H|Crafted: Blacksmithing
60|275736|N|Quest: Work Well Done (Mount Hyjal)
60|16729|S|Blackrock Spire: The Beast
60|18511|B|Crafted: Leatherworking
60|12895|C|Quest: Breastplate of the Chromatic Flight (Western Plaguelands)
60|280061|W|Blackmaw Hold: Bonesnout the Unbroken
60|13963|G|Quest: Warlord's Command (Blackrock Spire)
60|13142|T|Blackrock Spire: General Drakkisath
60|22385|L|Crafted: Blacksmithing
60|273947|F|Crafted: Blacksmithing
60|17713|R|Maraudon: Princess Theradras
60|280015|R|The Shaper's Terrace: Venomridge
60|13213|K|Blackrock Spire: Mother Smolderweb
60|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
60|279261|M|Crafted: Blacksmithing
60|279262|O|Crafted: Blacksmithing
60|18323|D|Dire Maul: Zevrim Thornhoof
]])
