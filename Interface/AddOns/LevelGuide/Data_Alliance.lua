-- LevelGuide: Allianz-Itemlisten (Quelle: timesaver.gg/tools/wow-forever/leveling-gear, Allianz-Spalte)
-- Format wie Data_<Klasse>.lua: "Stufe|ItemID|Platz|Quelle". Abschnittstitel und Tipps kommen aus der Horde-Liste.
-- Wird automatisch genutzt, wenn der eingeloggte Charakter zur Allianz gehört (ns.BandsOf in LevelGuide.lua).

local _, ns = ...
local AB = ns.AllianceBands
local CL = ns.CLASSES

-- Gemeinsame Blöcke (Stoffträger)
local CLOTH_5 = [[
5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
5|11187|W|Quest: The Balance of Nature (Teldrassil)
5|5606|G|Quest: Timberling Sprouts (Teldrassil)
5|277037|T|Crafted: Tailoring
5|263422|L|Quest: The Criminal Element (Zephras Isle)
5|2959|F|Vendor: Sheddle Glossgleam (City of Dalaran)
5|248008|M|Quest: Rare Books (Elwynn Forest)
5|263428|D|Quest: A Magical Affront (Zephras Isle)
]]
local CLOTH_10 = [[
10|281250|B|Quest: Teldrassil (Teldrassil)
10|270000|C|Quest: WANTED: "Hogger" (Elwynn Forest)
10|263336|W|Quest: Breaking the Breaker (Zephras Isle)
10|273876|G|Quest: Desperate Times (Zephras Isle)
10|263402|T|Quest: Avenged Tenfold (Zephras Isle)
10|10549|L|Quest: Protecting the Herd (Dun Morogh)
10|263406|F|Quest: Confront Lorthuna (Zephras Isle)
]]
local CLOTH_15 = [[
15|270227|N|The Hall of Thanes: Faldrim Anvilmar
15|286427|B|Quest: Exploring the Alliance (Stormwind City)
15|270261|C|The Hall of Thanes: Durgen Dirgehammer
15|271096|W|The Hall of Thanes: Faldrim Anvilmar
15|280096|G|Quest: Important Heirlooms (The Hall of Thanes)
15|3344|T|Quest: Captain Sander's Hidden Treasure (Westfall)
15|12295|L|Quest: Red Leather Bandanas (Westfall)
15|263406|F|Quest: Confront Lorthuna (Zephras Isle)
15|271095|M|The Hall of Thanes: Magmatus
15|279898|O|Quest: Important Heirlooms (The Hall of Thanes)
15|279896|D|Quest: Old Ironforge Incursion (The Hall of Thanes)
]]
local CLOTH_25_BASE = [[
25|273645|H|Shadowfang Keep: Odo the Blindwatcher
25|3748|S|Shadowfang Keep: Wolf Master Nandos
25|274149|B|Razorfen Kraul: Roogug
25|270261|C|The Hall of Thanes: Durgen Dirgehammer
25|271096|W|The Hall of Thanes: Faldrim Anvilmar
25|5970|G|Wailing Caverns: Lord Serpentis
25|6392|T|Shadowfang Keep: Archmage Arugal
25|6903|L|Blackfathom Deeps: Twilight Lord Kelris
25|277218|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
25|273806|R|The Stockade: Targorr the Dread
25|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
25|273643|K|Shadowfang Keep: Commander Springvale
25|274152|K|Razorfen Kraul: Roogug
25|7001|D|Quest: Blackfathom Villainy (Blackfathom Deeps)
]]
local CLOTH_30_BASE = [[
30|18442|N|Vendor: Officer Areyn (Stormwind City)
30|6685|S|Razorfen Kraul: Death Speaker Jargba
30|274149|B|Razorfen Kraul: Roogug
30|273044|C|City of Dalaran: Arcanic Enigma
30|9448|W|Gnomeregan: Electrocutioner 6000
30|273034|G|City of Dalaran: Arcane Anomaly
30|6392|T|Shadowfang Keep: Archmage Arugal
30|6903|L|Blackfathom Deeps: Twilight Lord Kelris
30|273024|F|Excavation Site: Wetlands: Saltspine
30|273030|R|Excavation Site: Wetlands: Relic Guardian
30|6750|R|Quest: Willix the Importer (Razorfen Kraul)
30|273643|K|Shadowfang Keep: Commander Springvale
30|274152|K|Razorfen Kraul: Roogug
30|6691|M|Razorfen Kraul: Agathelos the Raging
30|273027|O|Excavation Site: Wetlands: Shadetooth
30|273043|D|City of Dalaran: Arcanic Enigma
]]
local CLOTH_35_BASE = [[
35|9492|H|Gnomeregan: Mekgineer Thermaplugg
35|7684|S|Scarlet Monastery: Bloodmage Thalnos
35|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
35|9448|W|Gnomeregan: Electrocutioner 6000
35|273034|G|City of Dalaran: Arcane Anomaly
35|273024|F|Excavation Site: Wetlands: Saltspine
35|281635|R|Quest: Greater Friend of the Library
35|273030|R|Excavation Site: Wetlands: Relic Guardian
35|274615|K|The Drowned City: Primeval Elemental
35|273643|K|Shadowfang Keep: Commander Springvale
35|7714|M|Scarlet Monastery: Arcanist Doan
35|7685|O|Scarlet Monastery: Bloodmage Thalnos
35|273043|D|City of Dalaran: Arcanic Enigma
]]

-- ===================== MAGIER =====================
CL.MAGE.bandsAlliance = AB(ns.BANDS, CLOTH_5 .. [[
5|11189|C|Quest: Webwood Egg (Teldrassil)
]] .. CLOTH_10 .. [[
10|248008|M|Quest: Rare Books (Elwynn Forest)
10|263430|D|Quest: Boughs in the Wind
]] .. CLOTH_15 .. [[
20|253957|H|Crafted: Tailoring
20|273457|N|Shadowfang Keep: Rethilgore
20|6461|S|Wailing Caverns: Mutanus the Devourer
20|6629|B|Wailing Caverns: Verdan the Everliving
20|270261|C|The Hall of Thanes: Durgen Dirgehammer
20|271096|W|The Hall of Thanes: Faldrim Anvilmar
20|5970|G|Wailing Caverns: Lord Serpentis
20|273089|T|Wailing Caverns: Lord Pythas
20|6659|L|Quest: Escape Through Stealth (Darkshore)
20|6191|F|Quest: WANTED: Chok'sul (Loch Modan)
20|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
20|1156|R|The Deadmines: Gilnid
20|273298|K|The Deadmines: Cookie
20|5201|M|The Deadmines: Captain Greenskin
20|5198|D|The Deadmines: Cookie
]] .. CLOTH_25_BASE .. [[
25|273457|N|Shadowfang Keep: Rethilgore
25|1155|M|Blackfathom Deeps: Twilight Lord Kelris
30|273645|H|Shadowfang Keep: Odo the Blindwatcher
]] .. CLOTH_30_BASE .. CLOTH_35_BASE .. [[
35|273049|N|City of Dalaran: Shade of the Archmage
35|273044|C|City of Dalaran: Arcanic Enigma
35|273039|T|City of Dalaran: Fel Ancient
35|270056|L|Quest: Stromgarde Badges (Arathi Highlands)
40|9492|H|Gnomeregan: Mekgineer Thermaplugg
40|279850|N|Quest: Curios of Curiosity (Krol'dok Stronghold)
40|7684|S|Scarlet Monastery: Bloodmage Thalnos
40|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
40|274941|C|Quest: Snargl's Snout (Riverglades)
40|9448|W|Gnomeregan: Electrocutioner 6000
40|273034|G|City of Dalaran: Arcane Anomaly
40|10771|T|Razorfen Downs: Mordresh Fire Eye
40|279878|L|Quest: The Web of Magic (Alterac Mountains)
40|273024|F|Excavation Site: Wetlands: Saltspine
40|281635|R|Quest: Greater Friend of the Library
40|270081|R|Quest: Bring the Light (Razorfen Downs)
40|274615|K|The Drowned City: Primeval Elemental
40|273643|K|Shadowfang Keep: Commander Springvale
40|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
40|7515|O|Quest: Celestial Power
40|274425|D|Uldaman: Obsidian Sentinel
45|270099|H|Quest: Divino-matic Rod (Zul'Farrak)
45|7673|N|Quest: Restoring the Necklace (Uldaman)
45|7684|S|Scarlet Monastery: Bloodmage Thalnos
45|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
45|17775|C|Quest: Twisted Evils (Maraudon)
45|9448|W|Gnomeregan: Electrocutioner 6000
45|275021|G|Quest: Dunston Checks Out (Riverglades)
45|17755|T|Maraudon: Lord Vyletongue
45|279878|L|Quest: The Web of Magic (Alterac Mountains)
45|20641|F|Quest: Southsea Shakedown (Tanaris)
45|6440|R|Zul'Farrak: Sergeant Bly
45|281635|R|Quest: Greater Friend of the Library
45|274615|K|The Drowned City: Primeval Elemental
45|274641|K|Zul'Farrak: Theka the Martyr
45|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
45|221344|O|Quest: A Lesson in Literacy
45|274655|D|Zul'Farrak: Ruuzlu
50|270099|H|Quest: Divino-matic Rod (Zul'Farrak)
50|20037|N|Quest: Destroy Morphaz
50|11624|S|Blackrock Depths: High Interrogator Gerstahn
50|11623|B|Blackrock Depths: Houndmaster Grebmar
50|270113|C|Quest: WANTED: Overseer Maltorius (Searing Gorge)
50|9448|W|Gnomeregan: Electrocutioner 6000
50|275021|G|Quest: Dunston Checks Out (Riverglades)
50|11662|T|Blackrock Depths: Ok'thor the Breaker
50|279878|L|Quest: The Web of Magic (Alterac Mountains)
50|20641|F|Quest: Southsea Shakedown (Tanaris)
50|11824|R|Blackrock Depths: Ok'thor the Breaker
50|6440|R|Zul'Farrak: Sergeant Bly
50|274615|K|The Drowned City: Primeval Elemental
50|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
50|17719|M|Maraudon: Tinkerer Gizlock
50|221344|O|Quest: A Lesson in Literacy
50|276735|D|Alcaz Prison: Tidemistress Ca'zass
55|18727|H|Stratholme: Magistrate Barthilas
55|20037|N|Quest: Destroy Morphaz
55|11624|S|Blackrock Depths: High Interrogator Gerstahn
55|11623|B|Blackrock Depths: Houndmaster Grebmar
55|280057|C|Blackmaw Hold: Impaan the Imprisoner
55|11962|W|Quest: The Love Potion (Blackrock Depths)
55|275021|G|Quest: Dunston Checks Out (Riverglades)
55|11662|T|Blackrock Depths: Ok'thor the Breaker
55|279826|L|Quest: A Bit of Wet Work (Alcaz Prison)
55|11822|F|Blackrock Depths: Golem Lord Argelmach
55|18314|R|Dire Maul: Alzzin the Wildshaper
55|11824|R|Blackrock Depths: Ok'thor the Breaker
55|274615|K|The Drowned City: Primeval Elemental
55|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
55|11784|M|Blackrock Depths: Warder Stilgiss
55|18316|O|Dire Maul: Pusillin
55|18301|D|Dire Maul: Lethtendris
60|22267|H|Blackrock Spire: General Drakkisath
60|22403|N|Stratholme: Cannon Master Willey
60|19050|S|Crafted: Tailoring
60|15421|B|Quest: In Dreams (Western Plaguelands)
60|14152|C|Crafted: Tailoring
60|254069|W|Crafted: Tailoring
60|273905|G|Crafted: Tailoring
60|18405|T|Crafted: Tailoring
60|13170|L|Blackrock Spire: Highlord Omokk
60|273907|F|Crafted: Tailoring
60|22339|R|Blackrock Spire: Lord Valthalak
60|22433|R|Scholomance: Darkmaster Gandling
60|18468|K|Quest: The Arcanist's Cookbook (Dire Maul)
60|274615|K|The Drowned City: Primeval Elemental
60|22383|M|Crafted: Blacksmithing
60|18316|O|Dire Maul: Pusillin
60|279246|D|Crafted: Enchanting
]])

-- ===================== HEXENMEISTER =====================
CL.WARLOCK.bandsAlliance = AB(CL.WARLOCK.bands, CLOTH_5 .. [[
5|11189|C|Quest: Webwood Egg (Teldrassil)
]] .. CLOTH_10 .. [[
10|248008|M|Quest: Rare Books (Elwynn Forest)
10|263428|D|Quest: A Magical Affront (Zephras Isle)
]] .. CLOTH_15 .. [[
20|253955|H|Crafted: Tailoring
20|279870|N|Quest: Remember That I Love You (Duskwood)
20|6461|S|Wailing Caverns: Mutanus the Devourer
20|6629|B|Wailing Caverns: Verdan the Everliving
20|270261|C|The Hall of Thanes: Durgen Dirgehammer
20|271096|W|The Hall of Thanes: Faldrim Anvilmar
20|5970|G|Wailing Caverns: Lord Serpentis
20|273089|T|Wailing Caverns: Lord Pythas
20|6659|L|Quest: Escape Through Stealth (Darkshore)
20|263406|F|Quest: Confront Lorthuna (Zephras Isle)
20|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
20|1156|R|The Deadmines: Gilnid
20|273298|K|The Deadmines: Cookie
20|5201|M|The Deadmines: Captain Greenskin
20|5198|D|The Deadmines: Cookie
]] .. CLOTH_25_BASE .. [[
25|279870|N|Quest: Remember That I Love You (Duskwood)
25|15109|M|Quest: The Orb of Soran'ruk
30|3556|H|Quest: You Have Served Us Well (Stormwind City)
]] .. CLOTH_30_BASE .. CLOTH_35_BASE .. [[
35|18442|N|Vendor: Officer Areyn (Stormwind City)
35|15455|C|Quest: Hints of a New Plague? (Hillsbrad Foothills)
35|6392|T|Shadowfang Keep: Archmage Arugal
35|6903|L|Blackfathom Deeps: Twilight Lord Kelris
40|9492|H|Gnomeregan: Mekgineer Thermaplugg
40|7722|N|Scarlet Monastery: High Inquisitor Whitemane
40|7684|S|Scarlet Monastery: Bloodmage Thalnos
40|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
40|10762|C|Razorfen Downs: Amnennar the Coldbringer
40|9448|W|Gnomeregan: Electrocutioner 6000
40|273034|G|City of Dalaran: Arcane Anomaly
40|10771|T|Razorfen Downs: Mordresh Fire Eye
40|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
40|273024|F|Excavation Site: Wetlands: Saltspine
40|281635|R|Quest: Greater Friend of the Library
40|270081|R|Quest: Bring the Light (Razorfen Downs)
40|274615|K|The Drowned City: Primeval Elemental
40|273643|K|Shadowfang Keep: Commander Springvale
40|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
40|10770|O|Razorfen Downs: Mordresh Fire Eye
40|274425|D|Uldaman: Obsidian Sentinel
45|9470|H|Zul'Farrak: Shadowpriest Sezz'ziz
45|7673|N|Quest: Restoring the Necklace (Uldaman)
45|7684|S|Scarlet Monastery: Bloodmage Thalnos
45|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
45|17775|C|Quest: Twisted Evils (Maraudon)
45|9448|W|Gnomeregan: Electrocutioner 6000
45|275021|G|Quest: Dunston Checks Out (Riverglades)
45|17755|T|Maraudon: Lord Vyletongue
45|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
45|20641|F|Quest: Southsea Shakedown (Tanaris)
45|6440|R|Zul'Farrak: Sergeant Bly
45|281635|R|Quest: Greater Friend of the Library
45|274615|K|The Drowned City: Primeval Elemental
45|274641|K|Zul'Farrak: Theka the Martyr
45|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
45|10770|O|Razorfen Downs: Mordresh Fire Eye
45|274655|D|Zul'Farrak: Ruuzlu
50|9470|H|Zul'Farrak: Shadowpriest Sezz'ziz
50|7673|N|Quest: Restoring the Necklace (Uldaman)
50|11624|S|Blackrock Depths: High Interrogator Gerstahn
50|11623|B|Blackrock Depths: Houndmaster Grebmar
50|20530|C|Quest: Trolls of a Feather
50|9448|W|Gnomeregan: Electrocutioner 6000
50|275021|G|Quest: Dunston Checks Out (Riverglades)
50|11662|T|Blackrock Depths: Ok'thor the Breaker
50|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
50|20641|F|Quest: Southsea Shakedown (Tanaris)
50|11824|R|Blackrock Depths: Ok'thor the Breaker
50|6440|R|Zul'Farrak: Sergeant Bly
50|274615|K|The Drowned City: Primeval Elemental
50|20534|K|Quest: Trolls of a Feather
50|20536|M|Quest: Trolls of a Feather
50|276735|D|Alcaz Prison: Tidemistress Ca'zass
55|18727|H|Stratholme: Magistrate Barthilas
55|7673|N|Quest: Restoring the Necklace (Uldaman)
55|11624|S|Blackrock Depths: High Interrogator Gerstahn
55|11623|B|Blackrock Depths: Houndmaster Grebmar
55|280057|C|Blackmaw Hold: Impaan the Imprisoner
55|11962|W|Quest: The Love Potion (Blackrock Depths)
55|18306|G|Dire Maul: Zevrim Thornhoof
55|11662|T|Blackrock Depths: Ok'thor the Breaker
55|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
55|11822|F|Blackrock Depths: Golem Lord Argelmach
55|18314|R|Dire Maul: Alzzin the Wildshaper
55|11824|R|Blackrock Depths: Ok'thor the Breaker
55|274615|K|The Drowned City: Primeval Elemental
55|20534|K|Quest: Trolls of a Feather
55|20536|M|Quest: Trolls of a Feather
55|18301|D|Dire Maul: Lethtendris
60|22267|H|Blackrock Spire: General Drakkisath
60|19426|N|Quest: 1200 Tickets - Orb of the Darkmoon
60|273942|S|Crafted: Tailoring
60|279269|B|Crafted: Tailoring
60|14153|C|Crafted: Tailoring
60|254067|W|Crafted: Tailoring
60|18407|G|Crafted: Tailoring
60|18405|T|Crafted: Tailoring
60|273940|L|Crafted: Tailoring
60|273943|F|Crafted: Tailoring
60|22339|R|Blackrock Spire: Lord Valthalak
60|275738|R|Quest: Return to Jereman (Mount Hyjal)
60|274615|K|The Drowned City: Primeval Elemental
60|20534|K|Quest: Trolls of a Feather
60|22383|M|Crafted: Blacksmithing
60|13353|O|Stratholme: Grand Crusader Dathrohan
60|279246|D|Crafted: Enchanting
]])

-- ===================== PRIESTER =====================
CL.PRIEST.bandsAlliance = AB(CL.PRIEST.bands, [[
5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
5|16604|C|Quest: Garments of the Moon
5|11187|W|Quest: The Balance of Nature (Teldrassil)
5|5606|G|Quest: Timberling Sprouts (Teldrassil)
5|277037|T|Crafted: Tailoring
5|263422|L|Quest: The Criminal Element (Zephras Isle)
5|2959|F|Vendor: Sheddle Glossgleam (City of Dalaran)
5|248008|M|Quest: Rare Books (Elwynn Forest)
5|263428|D|Quest: A Magical Affront (Zephras Isle)
5|11287|D|Crafted: Enchanting
]] .. CLOTH_10 .. [[
10|5587|M|Quest: Ursal the Mauler (Teldrassil)
10|263428|D|Quest: A Magical Affront (Zephras Isle)
10|11287|D|Crafted: Enchanting
15|270227|N|The Hall of Thanes: Faldrim Anvilmar
15|271097|B|The Hall of Thanes: Faldrim Anvilmar
15|270261|C|The Hall of Thanes: Durgen Dirgehammer
15|271096|W|The Hall of Thanes: Faldrim Anvilmar
15|5337|G|Quest: Stolen Booty (The Barrens)
15|3344|T|Quest: Captain Sander's Hidden Treasure (Westfall)
15|12295|L|Quest: Red Leather Bandanas (Westfall)
15|263406|F|Quest: Confront Lorthuna (Zephras Isle)
15|271095|M|The Hall of Thanes: Magmatus
15|279898|O|Quest: Important Heirlooms (The Hall of Thanes)
15|279896|D|Quest: Old Ironforge Incursion (The Hall of Thanes)
20|253955|H|Crafted: Tailoring
20|270227|N|The Hall of Thanes: Faldrim Anvilmar
20|6461|S|Wailing Caverns: Mutanus the Devourer
20|271097|B|The Hall of Thanes: Faldrim Anvilmar
20|270261|C|The Hall of Thanes: Durgen Dirgehammer
20|271096|W|The Hall of Thanes: Faldrim Anvilmar
20|5970|G|Wailing Caverns: Lord Serpentis
20|273089|T|Wailing Caverns: Lord Pythas
20|6659|L|Quest: Escape Through Stealth (Darkshore)
20|6191|F|Quest: WANTED: Chok'sul (Loch Modan)
20|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
20|1156|R|The Deadmines: Gilnid
20|273298|K|The Deadmines: Cookie
20|5201|M|The Deadmines: Captain Greenskin
20|5198|D|The Deadmines: Cookie
]] .. CLOTH_25_BASE .. [[
25|270227|N|The Hall of Thanes: Faldrim Anvilmar
25|1155|M|Blackfathom Deeps: Twilight Lord Kelris
30|273645|H|Shadowfang Keep: Odo the Blindwatcher
30|281321|N|Quest: Gleaning Our Future (Wetlands)
30|6685|S|Razorfen Kraul: Death Speaker Jargba
30|274149|B|Razorfen Kraul: Roogug
30|273044|C|City of Dalaran: Arcanic Enigma
30|9448|W|Gnomeregan: Electrocutioner 6000
30|273034|G|City of Dalaran: Arcane Anomaly
30|6392|T|Shadowfang Keep: Archmage Arugal
30|6903|L|Blackfathom Deeps: Twilight Lord Kelris
30|273024|F|Excavation Site: Wetlands: Saltspine
30|273030|R|Excavation Site: Wetlands: Relic Guardian
30|6750|R|Quest: Willix the Importer (Razorfen Kraul)
30|274152|K|Razorfen Kraul: Roogug
30|273643|K|Shadowfang Keep: Commander Springvale
30|6691|M|Razorfen Kraul: Agathelos the Raging
30|273027|O|Excavation Site: Wetlands: Shadetooth
30|273043|D|City of Dalaran: Arcanic Enigma
35|9492|H|Gnomeregan: Mekgineer Thermaplugg
35|281321|N|Quest: Gleaning Our Future (Wetlands)
35|7684|S|Scarlet Monastery: Bloodmage Thalnos
35|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
35|273044|C|City of Dalaran: Arcanic Enigma
35|9448|W|Gnomeregan: Electrocutioner 6000
35|273034|G|City of Dalaran: Arcane Anomaly
35|6392|T|Shadowfang Keep: Archmage Arugal
35|6903|L|Blackfathom Deeps: Twilight Lord Kelris
35|273024|F|Excavation Site: Wetlands: Saltspine
35|281635|R|Quest: Greater Friend of the Library
35|273030|R|Excavation Site: Wetlands: Relic Guardian
35|274615|K|The Drowned City: Primeval Elemental
35|274152|K|Razorfen Kraul: Roogug
35|7714|M|Scarlet Monastery: Arcanist Doan
35|7685|O|Scarlet Monastery: Bloodmage Thalnos
35|273043|D|City of Dalaran: Arcanic Enigma
40|9492|H|Gnomeregan: Mekgineer Thermaplugg
40|7722|N|Scarlet Monastery: High Inquisitor Whitemane
40|7684|S|Scarlet Monastery: Bloodmage Thalnos
40|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
40|10762|C|Razorfen Downs: Amnennar the Coldbringer
40|9448|W|Gnomeregan: Electrocutioner 6000
40|273034|G|City of Dalaran: Arcane Anomaly
40|10771|T|Razorfen Downs: Mordresh Fire Eye
40|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
40|273024|F|Excavation Site: Wetlands: Saltspine
40|281635|R|Quest: Greater Friend of the Library
40|270081|R|Quest: Bring the Light (Razorfen Downs)
40|274615|K|The Drowned City: Primeval Elemental
40|274152|K|Razorfen Kraul: Roogug
40|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
40|10770|O|Razorfen Downs: Mordresh Fire Eye
40|274425|D|Uldaman: Obsidian Sentinel
45|9470|H|Zul'Farrak: Shadowpriest Sezz'ziz
45|7673|N|Quest: Restoring the Necklace (Uldaman)
45|7684|S|Scarlet Monastery: Bloodmage Thalnos
45|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
45|17775|C|Quest: Twisted Evils (Maraudon)
45|9448|W|Gnomeregan: Electrocutioner 6000
45|275021|G|Quest: Dunston Checks Out (Riverglades)
45|17755|T|Maraudon: Lord Vyletongue
45|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
45|20641|F|Quest: Southsea Shakedown (Tanaris)
45|6440|R|Zul'Farrak: Sergeant Bly
45|281635|R|Quest: Greater Friend of the Library
45|274615|K|The Drowned City: Primeval Elemental
45|274641|K|Zul'Farrak: Theka the Martyr
45|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
45|10770|O|Razorfen Downs: Mordresh Fire Eye
45|274655|D|Zul'Farrak: Ruuzlu
50|9470|H|Zul'Farrak: Shadowpriest Sezz'ziz
50|7673|N|Quest: Restoring the Necklace (Uldaman)
50|11624|S|Blackrock Depths: High Interrogator Gerstahn
50|11623|B|Blackrock Depths: Houndmaster Grebmar
50|270113|C|Quest: WANTED: Overseer Maltorius (Searing Gorge)
50|9448|W|Gnomeregan: Electrocutioner 6000
50|275021|G|Quest: Dunston Checks Out (Riverglades)
50|11662|T|Blackrock Depths: Ok'thor the Breaker
50|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
50|20641|F|Quest: Southsea Shakedown (Tanaris)
50|11824|R|Blackrock Depths: Ok'thor the Breaker
50|6440|R|Zul'Farrak: Sergeant Bly
50|274615|K|The Drowned City: Primeval Elemental
50|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
50|17780|M|Maraudon: Princess Theradras
50|10770|O|Razorfen Downs: Mordresh Fire Eye
50|20082|D|Quest: Blood of Morphaz
55|18727|H|Stratholme: Magistrate Barthilas
55|279833|N|Quest: Shaw Needs To Know (Stormwind City)
55|11624|S|Blackrock Depths: High Interrogator Gerstahn
55|11623|B|Blackrock Depths: Houndmaster Grebmar
55|280057|C|Blackmaw Hold: Impaan the Imprisoner
55|11962|W|Quest: The Love Potion (Blackrock Depths)
55|18306|G|Dire Maul: Zevrim Thornhoof
55|11662|T|Blackrock Depths: Ok'thor the Breaker
55|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
55|11822|F|Blackrock Depths: Golem Lord Argelmach
55|18314|R|Dire Maul: Alzzin the Wildshaper
55|11824|R|Blackrock Depths: Ok'thor the Breaker
55|274615|K|The Drowned City: Primeval Elemental
55|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
55|18321|M|Dire Maul: Alzzin the Wildshaper
55|18316|O|Dire Maul: Pusillin
55|18301|D|Dire Maul: Lethtendris
60|22267|H|Blackrock Spire: General Drakkisath
60|19426|N|Quest: 1200 Tickets - Orb of the Darkmoon
60|273922|S|Crafted: Tailoring
60|279269|B|Crafted: Tailoring
60|280057|C|Blackmaw Hold: Impaan the Imprisoner
60|254067|W|Crafted: Tailoring
60|18407|G|Crafted: Tailoring
60|18405|T|Crafted: Tailoring
60|22342|L|Blackrock Spire: Lord Valthalak
60|273923|F|Crafted: Tailoring
60|22339|R|Blackrock Spire: Lord Valthalak
60|22433|R|Scholomance: Darkmaster Gandling
60|274615|K|The Drowned City: Primeval Elemental
60|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
60|18372|M|Dire Maul: Immol'thar
60|13353|O|Stratholme: Grand Crusader Dathrohan
60|279246|D|Crafted: Enchanting
]])

-- ===================== KRIEGER =====================
CL.WARRIOR.bandsAlliance = AB(CL.WARRIOR.bands, [[
5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
5|263410|C|Quest: The Cirrusfly Queen (Zephras Isle)
5|6061|W|Quest: Timberling Sprouts (Teldrassil)
5|2547|G|Quest: Dwarven Outfitters (Dun Morogh)
5|2172|T|Quest: A New Threat (Dun Morogh)
5|263423|L|Quest: The Criminal Element (Zephras Isle)
5|5399|F|Quest: The Woodland Protector (Teldrassil)
5|248007|M|Quest: Rare Books (Elwynn Forest)
5|6176|O|Quest: The Stolen Journal (Dun Morogh)
5|276685|D|Quest: Rare Books (Elwynn Forest)
10|281250|B|Quest: Teldrassil (Teldrassil)
10|263333|C|Quest: Unfortunate News (Zephras Isle)
10|263338|W|Quest: Tower Defense (Zephras Isle)
10|263337|G|Quest: Breaking the Breaker (Zephras Isle)
10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
10|263340|L|Quest: Tower Defense (Zephras Isle)
10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
10|281268|R|Quest: Forgotten Loa Idols (Durotar)
10|6979|M|Quest: Dead-tooth Jack
10|275290|O|Quest: The Skybreaker Bulwark
10|276685|D|Quest: Rare Books (Elwynn Forest)
15|271097|B|The Hall of Thanes: Faldrim Anvilmar
15|271098|C|The Hall of Thanes: Plunder
15|280095|W|Quest: The Restless Dead (The Hall of Thanes)
15|270231|G|The Hall of Thanes: Magmatus
15|270230|T|The Hall of Thanes: Magmatus
15|270260|L|The Hall of Thanes: Durgen Dirgehammer
15|270229|F|The Hall of Thanes: Plunder
15|281268|R|Quest: Forgotten Loa Idols (Durotar)
15|270256|M|The Hall of Thanes: Durgen Dirgehammer
15|6187|O|Quest: In Defense of the King's Lands (Loch Modan)
15|279894|D|Quest: Old Ironforge Incursion (The Hall of Thanes)
20|250529|H|Crafted: Blacksmithing
20|277204|N|Quest: Friend of the Library
20|6189|S|Quest: WANTED: Chok'sul (Loch Modan)
20|5193|B|The Deadmines: Edwin VanCleef
20|2041|C|Quest: The Defias Brotherhood (The Deadmines)
20|273293|W|The Deadmines: Sneed
20|10413|G|Wailing Caverns: Druid of the Fang
20|6460|T|Wailing Caverns: Lord Cobrahn
20|10410|L|Wailing Caverns: Lord Cobrahn
20|10411|F|Wailing Caverns: Lord Serpentis
20|284715|R|The Deadmines: Mr. Smite
20|279867|R|Quest: Abominable Creatures (Ruins of Lordaeron)
20|1292|M|Shadowfang Keep: Razorclaw the Butcher
20|13245|O|Wailing Caverns: Kresh
20|285292|D|The Deadmines: Sneed's Shredder
25|274155|H|Razorfen Kraul: Roogug
25|277204|N|Quest: Friend of the Library
25|6189|S|Quest: WANTED: Chok'sul (Loch Modan)
25|6340|B|Shadowfang Keep: Fenrus the Devourer
25|2041|C|Quest: The Defias Brotherhood (The Deadmines)
25|270032|W|Quest: Blackfathom Villainy (Blackfathom Deeps)
25|273810|G|The Stockade: Hamhock
25|3562|T|Quest: The Fury Runs Deep (The Stockade)
25|10410|L|Wailing Caverns: Lord Cobrahn
25|273842|F|Blackfathom Deeps: Lorgus Jett
25|284715|R|The Deadmines: Mr. Smite
25|6321|R|Shadowfang Keep: Baron Silverlaine
25|273809|M|The Stockade: Hamhock
25|7002|O|Quest: Blackfathom Villainy (Blackfathom Deeps)
25|273843|D|Blackfathom Deeps: Lorgus Jett
30|6971|H|Quest: Grimand's Armor
30|274068|N|Gnomeregan: Crowd Pummeler 9-60
30|273028|S|Excavation Site: Wetlands: Relic Guardian
30|6340|B|Shadowfang Keep: Fenrus the Devourer
30|6972|C|Quest: Furen's Armor
30|270032|W|Quest: Blackfathom Villainy (Blackfathom Deeps)
30|286992|G|City of Dalaran: Fragmented Sentry
30|273041|T|City of Dalaran: Mana Devourer
30|273022|L|Excavation Site: Wetlands: Saltspine
30|273025|F|Excavation Site: Wetlands: Shadetooth
30|281320|R|Quest: Gleaning Our Future (Wetlands)
30|2933|R|Quest: An Audience with the King (Stormwind City)
30|6692|M|Razorfen Kraul: Charlga Razorflank
30|6694|O|Razorfen Kraul: Charlga Razorflank
30|273029|D|Excavation Site: Wetlands: Relic Guardian
35|6971|H|Quest: Grimand's Armor
35|274068|N|Gnomeregan: Crowd Pummeler 9-60
35|273028|S|Excavation Site: Wetlands: Relic Guardian
35|274612|B|The Drowned City: Primeval Elemental
35|6972|C|Quest: Furen's Armor
35|274599|W|The Drowned City: Zul'Alai
35|286992|G|City of Dalaran: Fragmented Sentry
35|273041|T|City of Dalaran: Mana Devourer
35|287002|L|The Drowned City: Risen Sentry
35|273025|F|Excavation Site: Wetlands: Shadetooth
35|281634|R|Quest: Greater Friend of the Library
35|9538|R|Quest: Gnome Improvement (Ironforge)
35|274603|M|The Drowned City: Captain Dreadrise
35|6725|O|Quest: The Crone of the Kraul (Razorfen Kraul)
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
40|274995|M|Krol'dok Stronghold: Slavecrusher Grox
40|7726|O|Scarlet Monastery: Scarlet Commander Mograine
40|9400|D|Uldaman: Baelog
45|275006|H|Krol'dok Stronghold: Nar'gurk
45|275004|N|Krol'dok Stronghold: Nar'gurk
45|9476|S|Zul'Farrak: Chief Ukorz Sandscalp
45|271810|B|Quest: Corpsefeeder's Carapace (Shen'dralas)
45|10775|C|Razorfen Downs: Tuten'kash
45|18447|W|Vendor: Officer Areyn (Stormwind City)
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
50|18447|W|Vendor: Officer Areyn (Stormwind City)
50|19126|G|Quest: Curse These Fat Fingers (Searing Gorge)
50|276742|T|Alcaz Prison: The Questioner
50|17711|L|Maraudon: Princess Theradras
50|10707|F|Quest: Return to Tymor (Ironforge)
50|17713|R|Maraudon: Princess Theradras
50|276734|R|Alcaz Prison: Overseer Wrex
50|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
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
55|12021|F|Quest: Abandoned Hope (Blackrock Depths)
55|17713|R|Maraudon: Princess Theradras
55|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
55|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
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
60|13963|G|Quest: Maxwell's Mission (Blackrock Spire)
60|13142|T|Blackrock Spire: General Drakkisath
60|22385|L|Crafted: Blacksmithing
60|273947|F|Crafted: Blacksmithing
60|17713|R|Maraudon: Princess Theradras
60|280015|R|The Shaper's Terrace: Venomridge
60|13213|K|Blackrock Spire: Mother Smolderweb
60|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
60|279261|M|Crafted: Blacksmithing
60|279262|O|Crafted: Blacksmithing
60|18323|D|Dire Maul: Zevrim Thornhoof
]])

-- ===================== PALADIN =====================
CL.PALADIN.bandsAlliance = AB(CL.PALADIN.bands, [[
5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
5|263410|C|Quest: The Cirrusfly Queen (Zephras Isle)
5|6061|W|Quest: Timberling Sprouts (Teldrassil)
5|2547|G|Quest: Dwarven Outfitters (Dun Morogh)
5|2172|T|Quest: A New Threat (Dun Morogh)
5|263423|L|Quest: The Criminal Element (Zephras Isle)
5|5399|F|Quest: The Woodland Protector (Teldrassil)
5|248005|M|Quest: Rare Books (Elwynn Forest)
10|281250|B|Quest: Teldrassil (Teldrassil)
10|263401|C|Quest: Avenged Tenfold (Zephras Isle)
10|263338|W|Quest: Tower Defense (Zephras Isle)
10|263337|G|Quest: Breaking the Breaker (Zephras Isle)
10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
10|6084|L|Quest: WANTED: "Hogger" (Elwynn Forest)
10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
10|263407|M|Quest: Confront Lorthuna (Zephras Isle)
15|271097|B|The Hall of Thanes: Faldrim Anvilmar
15|271098|C|The Hall of Thanes: Plunder
15|280095|W|Quest: The Restless Dead (The Hall of Thanes)
15|270231|G|The Hall of Thanes: Magmatus
15|263405|T|Quest: Confront Lorthuna (Zephras Isle)
15|1436|L|Quest: In Defense of the King's Lands (Loch Modan)
15|270229|F|The Hall of Thanes: Plunder
15|279895|M|Quest: Old Ironforge Incursion (The Hall of Thanes)
20|250528|H|Crafted: Blacksmithing
20|273088|N|Wailing Caverns: Lady Anacondra
20|5404|S|Wailing Caverns: Lady Anacondra
20|6449|B|Wailing Caverns: Skum
20|6627|C|Wailing Caverns: Mutanus the Devourer
20|270015|W|Quest: Underground Assault (The Deadmines)
20|10413|G|Wailing Caverns: Druid of the Fang
20|6460|T|Wailing Caverns: Lord Cobrahn
20|6087|L|Quest: The Defias Brotherhood (The Deadmines)
20|270229|F|The Hall of Thanes: Plunder
20|284715|R|The Deadmines: Mr. Smite
20|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
20|6953|M|Quest: The Test of Righteousness
25|274155|H|Razorfen Kraul: Roogug
25|281290|N|Quest: Gleaming Crescent Necklace (Ashenvale)
25|273804|S|The Stockade: Targorr the Dread
25|6314|B|Shadowfang Keep: Wolf Master Nandos
25|6627|C|Wailing Caverns: Mutanus the Devourer
25|6902|W|Blackfathom Deeps: Old Serra'kis
25|6906|G|Blackfathom Deeps: Gelihast
25|273807|T|The Stockade: Kam Deepfury
25|6087|L|Quest: The Defias Brotherhood (The Deadmines)
25|277226|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
25|6321|R|Shadowfang Keep: Baron Silverlaine
25|273806|R|The Stockade: Targorr the Dread
25|6953|M|Quest: The Test of Righteousness
30|6686|H|Razorfen Kraul: Overlord Ramtusk
30|274068|N|Gnomeregan: Crowd Pummeler 9-60
30|273047|S|City of Dalaran: Unstable Sentinel
30|281319|B|Quest: Gleaning Our Future (Wetlands)
30|273035|C|City of Dalaran: Arcane Anomaly
30|6902|W|Blackfathom Deeps: Old Serra'kis
30|286992|G|City of Dalaran: Fragmented Sentry
30|273807|T|The Stockade: Kam Deepfury
30|6690|L|Razorfen Kraul: Agathelos the Raging
30|273042|F|City of Dalaran: Mana Devourer
30|2933|R|Quest: An Audience with the King (Stormwind City)
30|6321|R|Shadowfang Keep: Baron Silverlaine
30|6687|M|Razorfen Kraul: Overlord Ramtusk
35|6686|H|Razorfen Kraul: Overlord Ramtusk
35|273049|N|City of Dalaran: Shade of the Archmage
35|15698|S|Quest: Kodo Roundup (Desolace)
35|274612|B|The Drowned City: Primeval Elemental
35|273026|C|Excavation Site: Wetlands: Shadetooth
35|274599|W|The Drowned City: Zul'Alai
35|286992|G|City of Dalaran: Fragmented Sentry
35|273807|T|The Stockade: Kam Deepfury
35|6690|L|Razorfen Kraul: Agathelos the Raging
35|273042|F|City of Dalaran: Mana Devourer
35|281635|R|Quest: Greater Friend of the Library
35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
35|274615|K|The Drowned City: Primeval Elemental
35|274601|M|The Drowned City: Var'Taka
40|10763|H|Razorfen Downs: Amnennar the Coldbringer
40|273049|N|City of Dalaran: Shade of the Archmage
40|277236|S|Quest: Aeonas the Vindicated
40|274612|B|The Drowned City: Primeval Elemental
40|10775|C|Razorfen Downs: Tuten'kash
40|7938|G|Crafted: Blacksmithing
40|7926|L|Crafted: Blacksmithing
40|275003|F|Krol'dok Stronghold: War Handler Ashka
40|281635|R|Quest: Greater Friend of the Library
40|270081|R|Quest: Bring the Light (Razorfen Downs)
40|274615|K|The Drowned City: Primeval Elemental
40|275001|M|Krol'dok Stronghold: War Handler Ashka
45|275006|H|Krol'dok Stronghold: Nar'gurk
45|7673|N|Quest: Restoring the Necklace (Uldaman)
45|277236|S|Quest: Aeonas the Vindicated
45|274612|B|The Drowned City: Primeval Elemental
45|10775|C|Razorfen Downs: Tuten'kash
45|18447|W|Vendor: Officer Areyn (Stormwind City)
45|17770|G|Quest: Vyletongue Corruption (Maraudon)
45|12406|T|Crafted: Blacksmithing
45|250544|L|Crafted: Blacksmithing
45|275003|F|Krol'dok Stronghold: War Handler Ashka
45|6440|R|Zul'Farrak: Sergeant Bly
45|281635|R|Quest: Greater Friend of the Library
45|274615|K|The Drowned City: Primeval Elemental
45|275009|K|Krol'dok Stronghold: Overlord Mugg
45|9413|M|Uldaman: Archaedas
50|275006|H|Krol'dok Stronghold: Nar'gurk
50|276740|N|Alcaz Prison: Katerina the Cleaner
50|11632|S|Blackrock Depths: Lord Roccor
50|11626|B|Blackrock Depths: High Interrogator Gerstahn
50|11633|C|Blackrock Depths: Hedrum the Creeper
50|18447|W|Vendor: Officer Areyn (Stormwind City)
50|9656|G|Quest: Wandering Shay (Feralas)
50|10740|L|Quest: Rise, Obsidion! (Searing Gorge)
50|275003|F|Krol'dok Stronghold: War Handler Ashka
50|17713|R|Maraudon: Princess Theradras
50|11824|R|Blackrock Depths: Ok'thor the Breaker
50|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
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
55|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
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
60|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
60|279260|M|Crafted: Blacksmithing
]])

-- Gemeinsame Blöcke (Leder/Kette Stufe 5-15)
local AGI_5 = [[
5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
5|263421|C|Quest: The Criminal Element (Zephras Isle)
5|6070|W|Quest: Wolves Across the Border (Elwynn Forest)
5|6171|G|Quest: Dwarven Outfitters (Dun Morogh)
5|6058|T|Quest: The Balance of Nature (Teldrassil)
5|61|L|Quest: The Boar Hunter (Dun Morogh)
5|2302|F|Crafted: Leatherworking
]]
local AGI_10 = [[
10|281250|B|Quest: Teldrassil (Teldrassil)
10|263401|C|Quest: Avenged Tenfold (Zephras Isle)
10|263338|W|Quest: Tower Defense (Zephras Isle)
10|3152|G|Quest: Operation Recombobulation (Dun Morogh)
10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
10|263330|L|Quest: Unfortunate News (Zephras Isle)
10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
]]
local NATURE_15 = [[
15|270227|N|The Hall of Thanes: Faldrim Anvilmar
15|271097|B|The Hall of Thanes: Faldrim Anvilmar
15|263401|C|Quest: Avenged Tenfold (Zephras Isle)
15|263338|W|Quest: Tower Defense (Zephras Isle)
15|270231|G|The Hall of Thanes: Magmatus
15|263405|T|Quest: Confront Lorthuna (Zephras Isle)
15|1436|L|Quest: In Defense of the King's Lands (Loch Modan)
15|263309|F|Quest: Free the Hollows (Zephras Isle)
15|279895|M|Quest: Old Ironforge Incursion (The Hall of Thanes)
]]

-- ===================== JÄGER =====================
CL.HUNTER.bandsAlliance = AB(CL.HUNTER.bands, AGI_5 .. [[
5|248008|M|Quest: Rare Books (Elwynn Forest)
5|276685|D|Quest: Rare Books (Elwynn Forest)
]] .. AGI_10 .. [[
10|6215|M|Quest: WANTED: Hogger (Elwynn Forest)
10|276685|D|Quest: Rare Books (Elwynn Forest)
15|270227|N|The Hall of Thanes: Faldrim Anvilmar
15|271097|B|The Hall of Thanes: Faldrim Anvilmar
15|263401|C|Quest: Avenged Tenfold (Zephras Isle)
15|263338|W|Quest: Tower Defense (Zephras Isle)
15|270231|G|The Hall of Thanes: Magmatus
15|263405|T|Quest: Confront Lorthuna (Zephras Isle)
15|270260|L|The Hall of Thanes: Durgen Dirgehammer
15|273875|F|Quest: Confront Lorthuna (Zephras Isle)
15|6094|M|Quest: Red Silk Bandanas (The Deadmines)
15|279894|D|Quest: Old Ironforge Incursion (The Hall of Thanes)
20|252504|H|Crafted: Leatherworking
20|277204|N|Quest: Friend of the Library
20|5404|S|Wailing Caverns: Lady Anacondra
20|6449|B|Wailing Caverns: Skum
20|2041|C|Quest: The Defias Brotherhood (The Deadmines)
20|270015|W|Quest: Underground Assault (The Deadmines)
20|10413|G|Wailing Caverns: Druid of the Fang
20|10412|T|Wailing Caverns: Lady Anacondra
20|10410|L|Wailing Caverns: Lord Cobrahn
20|10411|F|Wailing Caverns: Lord Serpentis
20|1156|R|The Deadmines: Gilnid
20|284715|R|The Deadmines: Mr. Smite
20|273298|K|The Deadmines: Cookie
20|5200|M|The Deadmines: Captain Greenskin
20|6469|D|Wailing Caverns: Lord Serpentis
25|274155|H|Razorfen Kraul: Roogug
25|281290|N|Quest: Gleaming Crescent Necklace (Ashenvale)
25|5404|S|Wailing Caverns: Lady Anacondra
25|6449|B|Wailing Caverns: Skum
25|2041|C|Quest: The Defias Brotherhood (The Deadmines)
25|270033|W|Quest: Morganth (Redridge Mountains)
25|10413|G|Wailing Caverns: Druid of the Fang
25|3562|T|Quest: The Fury Runs Deep (The Stockade)
25|273647|L|Shadowfang Keep: Wolf Master Nandos
25|10411|F|Wailing Caverns: Lord Serpentis
25|1156|R|The Deadmines: Gilnid
25|284715|R|The Deadmines: Mr. Smite
25|274152|K|Razorfen Kraul: Roogug
25|273298|K|The Deadmines: Cookie
25|5200|M|The Deadmines: Captain Greenskin
25|273843|D|Blackfathom Deeps: Lorgus Jett
30|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
30|281290|N|Quest: Gleaming Crescent Necklace (Ashenvale)
30|273047|S|City of Dalaran: Unstable Sentinel
30|271716|B|Quest: Prehistoric Prism (Excavation Site: Wetlands)
30|273026|C|Excavation Site: Wetlands: Shadetooth
30|270033|W|Quest: Morganth (Redridge Mountains)
30|273824|G|The Stockade: Bazil Thredd
30|273041|T|City of Dalaran: Mana Devourer
30|273647|L|Shadowfang Keep: Wolf Master Nandos
30|10411|F|Wailing Caverns: Lord Serpentis
30|2933|R|Quest: An Audience with the King (Stormwind City)
30|6748|R|Quest: Willix the Importer (Razorfen Kraul)
30|274152|K|Razorfen Kraul: Roogug
30|273298|K|The Deadmines: Cookie
30|5200|M|The Deadmines: Captain Greenskin
30|273029|D|Excavation Site: Wetlands: Relic Guardian
35|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
35|281290|N|Quest: Gleaming Crescent Necklace (Ashenvale)
35|273047|S|City of Dalaran: Unstable Sentinel
35|271716|B|Quest: Prehistoric Prism (Excavation Site: Wetlands)
35|273026|C|Excavation Site: Wetlands: Shadetooth
35|274599|W|The Drowned City: Zul'Alai
35|4107|G|Quest: Tiger Mastery (Stranglethorn Vale)
35|273041|T|City of Dalaran: Mana Devourer
35|9624|L|Quest: The Grand Betrayal (Gnomeregan)
35|10411|F|Wailing Caverns: Lord Serpentis
35|281634|R|Quest: Greater Friend of the Library
35|270053|R|Quest: The Legend of Stalvan (Duskwood)
35|274152|K|Razorfen Kraul: Roogug
35|273298|K|The Deadmines: Cookie
35|273037|M|City of Dalaran: Fel Ancient
35|274604|D|The Drowned City: Captain Dreadrise
40|7719|H|Scarlet Monastery: Herod
40|279850|N|Quest: Curios of Curiosity (Krol'dok Stronghold)
40|274996|S|Krol'dok Stronghold: Slavecrusher Grox
40|271716|B|Quest: Prehistoric Prism (Excavation Site: Wetlands)
40|279881|C|Quest: Findings for the Explorer's League (Ironforge)
40|10358|W|Quest: Power Stones (Uldaman)
40|10331|G|Scarlet Monastery: Scarlet Centurion
40|279882|T|Quest: Shady Saltseers (The Drowned City)
40|270077|L|Quest: The Curse of the Tides (Stranglethorn Vale)
40|273042|F|City of Dalaran: Mana Devourer
40|281634|R|Quest: Greater Friend of the Library
40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
40|274152|K|Razorfen Kraul: Roogug
40|273298|K|The Deadmines: Cookie
40|273037|M|City of Dalaran: Fel Ancient
40|9400|D|Uldaman: Baelog
45|7719|H|Scarlet Monastery: Herod
45|277981|N|Quest: Noise Complaints (Stranglethorn Vale)
45|274996|S|Krol'dok Stronghold: Slavecrusher Grox
45|9512|B|Zul'Farrak: Sergeant Bly
45|9663|C|Quest: Delivering the Relic (Feralas)
45|10358|W|Quest: Power Stones (Uldaman)
45|10331|G|Scarlet Monastery: Scarlet Centurion
45|279882|T|Quest: Shady Saltseers (The Drowned City)
45|17754|L|Maraudon: Lord Vyletongue
45|273042|F|City of Dalaran: Mana Devourer
45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
45|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
45|275009|K|Krol'dok Stronghold: Overlord Mugg
45|744|K|Quest: Sweet Amber (Westfall)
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
50|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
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
55|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
55|19992|K|Quest: The Green Drake
55|280056|M|Blackmaw Hold: Impaan the Imprisoner
55|12651|D|Blackrock Spire: Shadow Hunter Vosh'gajin
60|13404|H|Stratholme: The Unforgiven
60|22340|N|Blackrock Spire: Lord Valthalak
60|12927|S|Blackrock Spire: Pyroguard Emberseer
60|18511|B|Crafted: Leatherworking
60|252483|C|Crafted: Leatherworking
60|13211|W|Blackrock Spire: Halycon
60|13963|G|Quest: Maxwell's Mission (Blackrock Spire)
60|18393|T|Dire Maul: Tendris Warpwood
60|18736|L|Stratholme: Crypt Beast
60|13967|F|Scholomance: Kirtonos the Herald
60|18314|R|Dire Maul: Alzzin the Wildshaper
60|280015|R|The Shaper's Terrace: Venomridge
60|13213|K|Blackrock Spire: Mother Smolderweb
60|249469|K|Crafted: Enchanting
60|279910|M|Quest: Mapping the Way Forward (The Shaper's Terrace)
60|18282|D|Crafted: Engineering
]])

-- ===================== SCHURKE =====================
CL.ROGUE.bandsAlliance = AB(CL.ROGUE.bands, AGI_5 .. [[
5|248006|M|Quest: Rare Books (Elwynn Forest)
5|248007|O|Quest: Rare Books (Elwynn Forest)
5|276685|D|Quest: Rare Books (Elwynn Forest)
]] .. AGI_10 .. [[
10|1009|M|Quest: A Pilot's Revenge (Dun Morogh)
10|7298|O|Quest: Destiny Calls
10|276685|D|Quest: Rare Books (Elwynn Forest)
15|271097|B|The Hall of Thanes: Faldrim Anvilmar
15|263401|C|Quest: Avenged Tenfold (Zephras Isle)
15|263338|W|Quest: Tower Defense (Zephras Isle)
15|270231|G|The Hall of Thanes: Magmatus
15|263405|T|Quest: Confront Lorthuna (Zephras Isle)
15|270260|L|The Hall of Thanes: Durgen Dirgehammer
15|263309|F|Quest: Free the Hollows (Zephras Isle)
15|2074|M|Quest: Red Silk Bandanas (The Deadmines)
15|2089|O|Quest: Red Silk Bandanas (The Deadmines)
15|276695|D|Quest: The Killing Fields (Westfall)
20|252504|H|Crafted: Leatherworking
20|277204|N|Quest: Friend of the Library
20|5404|S|Wailing Caverns: Lady Anacondra
20|6449|B|Wailing Caverns: Skum
20|2041|C|Quest: The Defias Brotherhood (The Deadmines)
20|270015|W|Quest: Underground Assault (The Deadmines)
20|10413|G|Wailing Caverns: Druid of the Fang
20|10403|T|The Deadmines: Captain Greenskin
20|10410|L|Wailing Caverns: Lord Cobrahn
20|10411|F|Wailing Caverns: Lord Serpentis
20|284715|R|The Deadmines: Mr. Smite
20|1156|R|The Deadmines: Gilnid
20|5191|M|The Deadmines: Edwin VanCleef
20|1937|O|The Deadmines: Sneed's Shredder
20|285292|D|The Deadmines: Sneed's Shredder
25|274155|H|Razorfen Kraul: Roogug
25|281290|N|Quest: Gleaming Crescent Necklace (Ashenvale)
25|273804|S|The Stockade: Targorr the Dread
25|6449|B|Wailing Caverns: Skum
25|2041|C|Quest: The Defias Brotherhood (The Deadmines)
25|270032|W|Quest: Blackfathom Villainy (Blackfathom Deeps)
25|10413|G|Wailing Caverns: Druid of the Fang
25|10403|T|The Deadmines: Captain Greenskin
25|273647|L|Shadowfang Keep: Wolf Master Nandos
25|10411|F|Wailing Caverns: Lord Serpentis
25|277210|R|Quest: The Horn of Xelthos
25|6321|R|Shadowfang Keep: Baron Silverlaine
25|11121|M|Blackfathom Deeps: Lady Sarevess
25|6220|O|Shadowfang Keep: Archmage Arugal
25|285292|D|The Deadmines: Sneed's Shredder
30|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
30|274068|N|Gnomeregan: Crowd Pummeler 9-60
30|273047|S|City of Dalaran: Unstable Sentinel
30|273045|B|City of Dalaran: Arcanic Enigma
30|2041|C|Quest: The Defias Brotherhood (The Deadmines)
30|270032|W|Quest: Blackfathom Villainy (Blackfathom Deeps)
30|274159|G|Razorfen Kraul: Aggem Thorncurse
30|273041|T|City of Dalaran: Mana Devourer
30|6690|L|Razorfen Kraul: Agathelos the Raging
30|10411|F|Wailing Caverns: Lord Serpentis
30|277210|R|Quest: The Horn of Xelthos
30|2933|R|Quest: An Audience with the King (Stormwind City)
30|7683|M|Scarlet Monastery: Interrogator Vishas
30|6681|O|Razorfen Kraul: Aggem Thorncurse
30|273029|D|Excavation Site: Wetlands: Relic Guardian
35|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
35|273049|N|City of Dalaran: Shade of the Archmage
35|273047|S|City of Dalaran: Unstable Sentinel
35|274612|B|The Drowned City: Primeval Elemental
35|2041|C|Quest: The Defias Brotherhood (The Deadmines)
35|274599|W|The Drowned City: Zul'Alai
35|7756|G|Scarlet Monastery: Houndmaster Loksey
35|273041|T|City of Dalaran: Mana Devourer
35|9624|L|Quest: The Grand Betrayal (Gnomeregan)
35|10411|F|Wailing Caverns: Lord Serpentis
35|277210|R|Quest: The Horn of Xelthos
35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
35|274603|M|The Drowned City: Captain Dreadrise
35|277246|O|Quest: The Eye of Bhossca
35|273029|D|Excavation Site: Wetlands: Relic Guardian
40|275002|H|Krol'dok Stronghold: War Handler Ashka
40|17772|N|Quest: Shadowshard Fragments (Maraudon)
40|279879|S|Quest: The Web of Magic (Alterac Mountains)
40|274612|B|The Drowned City: Primeval Elemental
40|2041|C|Quest: The Defias Brotherhood (The Deadmines)
40|274599|W|The Drowned City: Zul'Alai
40|287010|G|Krol'dok Stronghold: Twilight Outrider
40|273041|T|City of Dalaran: Mana Devourer
40|9624|L|Quest: The Grand Betrayal (Gnomeregan)
40|9398|F|Uldaman: Eric "The Swift"
40|277210|R|Quest: The Horn of Xelthos
40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
40|10823|M|Quest: Bring the Light (Razorfen Downs)
40|9401|O|Uldaman: Baelog
40|273029|D|Excavation Site: Wetlands: Relic Guardian
45|275002|H|Krol'dok Stronghold: War Handler Ashka
45|17772|N|Quest: Shadowshard Fragments (Maraudon)
45|9647|S|Quest: Rescue OOX-22/FE! (Feralas)
45|9512|B|Zul'Farrak: Sergeant Bly
45|2041|C|Quest: The Defias Brotherhood (The Deadmines)
45|274599|W|The Drowned City: Zul'Alai
45|287010|G|Krol'dok Stronghold: Twilight Outrider
45|17778|T|Quest: Vyletongue Corruption (Maraudon)
45|9624|L|Quest: The Grand Betrayal (Gnomeregan)
45|9398|F|Uldaman: Eric "The Swift"
45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
45|277210|R|Quest: The Horn of Xelthos
45|275009|K|Krol'dok Stronghold: Overlord Mugg
45|11086|M|Zul'Farrak: Chief Ukorz Sandscalp
45|17752|O|Maraudon: Lord Vyletongue
45|277254|D|Quest: Greater Friend of the Library
50|19984|H|Quest: The Azure Key
50|276740|N|Alcaz Prison: Katerina the Cleaner
50|276741|S|Alcaz Prison: The Questioner
50|11626|B|Blackrock Depths: High Interrogator Gerstahn
50|11193|C|Quest: Tremors of the Earth (Badlands)
50|274599|W|The Drowned City: Zul'Alai
50|287010|G|Krol'dok Stronghold: Twilight Outrider
50|17778|T|Quest: Vyletongue Corruption (Maraudon)
50|276746|L|Alcaz Prison: Blazeroar
50|17728|F|Maraudon: Rotgrip
50|17713|R|Maraudon: Princess Theradras
50|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
50|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
50|10804|M|The Temple of Atal'Hakkar: Ogom the Wretched
50|276738|O|Alcaz Prison: Katerina the Cleaner
50|11629|D|Blackrock Depths: Houndmaster Grebmar
55|13404|H|Stratholme: The Unforgiven
55|276740|N|Alcaz Prison: Katerina the Cleaner
55|22241|S|Blackrock Depths: Warder Stilgiss
55|11626|B|Blackrock Depths: High Interrogator Gerstahn
55|11193|C|Quest: Tremors of the Earth (Badlands)
55|274599|W|The Drowned City: Zul'Alai
55|260211|G|Quest: Deadliest Catch (Azshara)
55|11686|T|Blackrock Depths: Eviscerator
55|276746|L|Alcaz Prison: Blazeroar
55|17728|F|Maraudon: Rotgrip
55|17713|R|Maraudon: Princess Theradras
55|18314|R|Dire Maul: Alzzin the Wildshaper
55|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
55|275009|K|Krol'dok Stronghold: Overlord Mugg
55|10847|M|The Temple of Atal'Hakkar: Shade of Eranikus
55|18310|O|Dire Maul: Alzzin the Wildshaper
55|18323|D|Dire Maul: Zevrim Thornhoof
]])
-- Stufe-60-Ausrüstung ist für beide Fraktionen gleich
CL.ROGUE.bandsAlliance[6].pre60 = CL.ROGUE.bands[6].pre60

-- ===================== SCHAMANE =====================
CL.SHAMAN.bandsAlliance = AB(CL.SHAMAN.bands, AGI_5 .. [[
5|248005|M|Quest: Rare Books (Elwynn Forest)
]] .. AGI_10 .. [[
10|257345|M|Quest: Return to Valanaar (Zephras Isle)
]] .. NATURE_15 .. [[
20|252447|H|Crafted: Leatherworking
20|273088|N|Wailing Caverns: Lady Anacondra
20|5404|S|Wailing Caverns: Lady Anacondra
20|6449|B|Wailing Caverns: Skum
20|2041|C|Quest: The Defias Brotherhood (The Deadmines)
20|270015|W|Quest: Underground Assault (The Deadmines)
20|10413|G|Wailing Caverns: Druid of the Fang
20|10403|T|The Deadmines: Captain Greenskin
20|10410|L|Wailing Caverns: Lord Cobrahn
20|10411|F|Wailing Caverns: Lord Serpentis
20|284715|R|The Deadmines: Mr. Smite
20|1156|R|The Deadmines: Gilnid
20|273298|K|The Deadmines: Cookie
20|7230|M|The Deadmines: Mr. Smite
25|274155|H|Razorfen Kraul: Roogug
25|273088|N|Wailing Caverns: Lady Anacondra
25|273804|S|The Stockade: Targorr the Dread
25|6314|B|Shadowfang Keep: Wolf Master Nandos
25|273805|C|The Stockade: Targorr the Dread
25|6902|W|Blackfathom Deeps: Old Serra'kis
25|10413|G|Wailing Caverns: Druid of the Fang
25|273807|T|The Stockade: Kam Deepfury
25|273647|L|Shadowfang Keep: Wolf Master Nandos
25|277226|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
25|1156|R|The Deadmines: Gilnid
25|6321|R|Shadowfang Keep: Baron Silverlaine
25|273643|K|Shadowfang Keep: Commander Springvale
25|274152|K|Razorfen Kraul: Roogug
25|1264|M|Quest: The Fury Runs Deep (The Stockade)
30|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
30|274068|N|Gnomeregan: Crowd Pummeler 9-60
30|273047|S|City of Dalaran: Unstable Sentinel
30|271716|B|Quest: Prehistoric Prism (Excavation Site: Wetlands)
30|273026|C|Excavation Site: Wetlands: Shadetooth
30|270042|W|Quest: A Fine Mess (Gnomeregan)
30|274159|G|Razorfen Kraul: Aggem Thorncurse
30|273807|T|The Stockade: Kam Deepfury
30|6690|L|Razorfen Kraul: Agathelos the Raging
30|277226|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
30|2933|R|Quest: An Audience with the King (Stormwind City)
30|273032|R|City of Dalaran: Atrexis the Grave Knight
30|273643|K|Shadowfang Keep: Commander Springvale
30|274152|K|Razorfen Kraul: Roogug
30|6687|M|Razorfen Kraul: Overlord Ramtusk
35|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
35|273049|N|City of Dalaran: Shade of the Archmage
35|273047|S|City of Dalaran: Unstable Sentinel
35|274612|B|The Drowned City: Primeval Elemental
35|273026|C|Excavation Site: Wetlands: Shadetooth
35|274599|W|The Drowned City: Zul'Alai
35|4107|G|Quest: Tiger Mastery (Stranglethorn Vale)
35|273807|T|The Stockade: Kam Deepfury
35|6690|L|Razorfen Kraul: Agathelos the Raging
35|279840|F|Quest: Heart of Disruption (City of Dalaran)
35|2933|R|Quest: An Audience with the King (Stormwind City)
35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
35|274615|K|The Drowned City: Primeval Elemental
35|273643|K|Shadowfang Keep: Commander Springvale
35|279841|M|Quest: Heart of Disruption (City of Dalaran)
40|7719|H|Scarlet Monastery: Herod
40|273049|N|City of Dalaran: Shade of the Archmage
40|274607|S|The Drowned City: Deathless Marrow
40|274612|B|The Drowned City: Primeval Elemental
40|6773|C|Quest: Khan Hratha (Desolace)
40|270068|W|Quest: WANTED: Marez Cowl (Arathi Highlands)
40|10331|G|Scarlet Monastery: Scarlet Centurion
40|10768|T|Razorfen Downs: Ragglesnout
40|270077|L|Quest: The Curse of the Tides (Stranglethorn Vale)
40|273042|F|City of Dalaran: Mana Devourer
40|270081|R|Quest: Bring the Light (Razorfen Downs)
40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
40|274615|K|The Drowned City: Primeval Elemental
40|273643|K|Shadowfang Keep: Commander Springvale
40|6830|M|Quest: In the Name of the Light (Scarlet Monastery)
45|7719|H|Scarlet Monastery: Herod
45|273049|N|City of Dalaran: Shade of the Archmage
45|9411|S|Uldaman: Ancient Stone Keeper
45|274612|B|The Drowned City: Primeval Elemental
45|274639|C|Zul'Farrak: Theka the Martyr
45|270068|W|Quest: WANTED: Marez Cowl (Arathi Highlands)
45|10331|G|Scarlet Monastery: Scarlet Centurion
45|10768|T|Razorfen Downs: Ragglesnout
45|17754|L|Maraudon: Lord Vyletongue
45|273042|F|City of Dalaran: Mana Devourer
45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
45|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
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
50|11824|R|Blackrock Depths: Ok'thor the Breaker
50|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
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
55|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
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
60|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
60|279260|M|Crafted: Blacksmithing
]])

-- ===================== DRUIDE =====================
CL.DRUID.bandsAlliance = AB(CL.DRUID.bands, AGI_5 .. [[
5|248005|M|Quest: Rare Books (Elwynn Forest)
]] .. AGI_10 .. [[
10|257345|M|Quest: Return to Valanaar (Zephras Isle)
]] .. NATURE_15 .. [[
20|252504|H|Crafted: Leatherworking
20|277204|N|Quest: Friend of the Library
20|5404|S|Wailing Caverns: Lady Anacondra
20|6449|B|Wailing Caverns: Skum
20|2041|C|Quest: The Defias Brotherhood (The Deadmines)
20|270015|W|Quest: Underground Assault (The Deadmines)
20|10413|G|Wailing Caverns: Druid of the Fang
20|10403|T|The Deadmines: Captain Greenskin
20|10410|L|Wailing Caverns: Lord Cobrahn
20|10411|F|Wailing Caverns: Lord Serpentis
20|284715|R|The Deadmines: Mr. Smite
20|1156|R|The Deadmines: Gilnid
20|7230|M|The Deadmines: Mr. Smite
25|274155|H|Razorfen Kraul: Roogug
25|281290|N|Quest: Gleaming Crescent Necklace (Ashenvale)
25|5404|S|Wailing Caverns: Lady Anacondra
25|6449|B|Wailing Caverns: Skum
25|2041|C|Quest: The Defias Brotherhood (The Deadmines)
25|270033|W|Quest: Morganth (Redridge Mountains)
25|10413|G|Wailing Caverns: Druid of the Fang
25|10403|T|The Deadmines: Captain Greenskin
25|273647|L|Shadowfang Keep: Wolf Master Nandos
25|10411|F|Wailing Caverns: Lord Serpentis
25|6321|R|Shadowfang Keep: Baron Silverlaine
25|284715|R|The Deadmines: Mr. Smite
25|1264|M|Quest: The Fury Runs Deep (The Stockade)
30|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
30|274068|N|Gnomeregan: Crowd Pummeler 9-60
30|273047|S|City of Dalaran: Unstable Sentinel
30|6449|B|Wailing Caverns: Skum
30|2041|C|Quest: The Defias Brotherhood (The Deadmines)
30|270033|W|Quest: Morganth (Redridge Mountains)
30|10413|G|Wailing Caverns: Druid of the Fang
30|273041|T|City of Dalaran: Mana Devourer
30|273647|L|Shadowfang Keep: Wolf Master Nandos
30|10411|F|Wailing Caverns: Lord Serpentis
30|2933|R|Quest: An Audience with the King (Stormwind City)
30|6748|R|Quest: Willix the Importer (Razorfen Kraul)
30|9449|M|Gnomeregan: Crowd Pummeler 9-60
35|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
35|273049|N|City of Dalaran: Shade of the Archmage
35|273047|S|City of Dalaran: Unstable Sentinel
35|274612|B|The Drowned City: Primeval Elemental
35|2041|C|Quest: The Defias Brotherhood (The Deadmines)
35|274599|W|The Drowned City: Zul'Alai
35|4107|G|Quest: Tiger Mastery (Stranglethorn Vale)
35|273041|T|City of Dalaran: Mana Devourer
35|9624|L|Quest: The Grand Betrayal (Gnomeregan)
35|10411|F|Wailing Caverns: Lord Serpentis
35|270053|R|Quest: The Legend of Stalvan (Duskwood)
35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
35|274601|M|The Drowned City: Var'Taka
40|275002|H|Krol'dok Stronghold: War Handler Ashka
40|17772|N|Quest: Shadowshard Fragments (Maraudon)
40|279879|S|Quest: The Web of Magic (Alterac Mountains)
40|274612|B|The Drowned City: Primeval Elemental
40|280505|C|Quest: Ground to Keep (Arathi Highlands)
40|274599|W|The Drowned City: Zul'Alai
40|287010|G|Krol'dok Stronghold: Twilight Outrider
40|273041|T|City of Dalaran: Mana Devourer
40|9624|L|Quest: The Grand Betrayal (Gnomeregan)
40|4109|F|Quest: Excelsior (Stranglethorn Vale)
40|270053|R|Quest: The Legend of Stalvan (Duskwood)
40|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
40|7723|M|Scarlet Monastery: Scarlet Commander Mograine
45|275002|H|Krol'dok Stronghold: War Handler Ashka
45|272184|N|Quest: Forlorn Necklace (Shen'dralas)
45|9647|S|Quest: Rescue OOX-22/FE! (Feralas)
45|9512|B|Zul'Farrak: Sergeant Bly
45|280505|C|Quest: Ground to Keep (Arathi Highlands)
45|274599|W|The Drowned City: Zul'Alai
45|287010|G|Krol'dok Stronghold: Twilight Outrider
45|17778|T|Quest: Vyletongue Corruption (Maraudon)
45|9624|L|Quest: The Grand Betrayal (Gnomeregan)
45|4109|F|Quest: Excelsior (Stranglethorn Vale)
45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
45|270053|R|Quest: The Legend of Stalvan (Duskwood)
45|275009|K|Krol'dok Stronghold: Overlord Mugg
45|9480|M|Zul'Farrak: Sergeant Bly
50|10741|H|Quest: Rise, Obsidion! (Searing Gorge)
50|276740|N|Alcaz Prison: Katerina the Cleaner
50|276741|S|Alcaz Prison: The Questioner
50|11626|B|Blackrock Depths: High Interrogator Gerstahn
50|22274|C|Quest: A Better Ingredient
50|274599|W|The Drowned City: Zul'Alai
50|287010|G|Krol'dok Stronghold: Twilight Outrider
50|9657|T|Quest: Wandering Shay (Feralas)
50|276746|L|Alcaz Prison: Blazeroar
50|17728|F|Maraudon: Rotgrip
50|17713|R|Maraudon: Princess Theradras
50|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
50|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
50|275009|K|Krol'dok Stronghold: Overlord Mugg
50|276732|M|Alcaz Prison: Overseer Wrex
55|13404|H|Stratholme: The Unforgiven
55|276740|N|Alcaz Prison: Katerina the Cleaner
55|22241|S|Blackrock Depths: Warder Stilgiss
55|11626|B|Blackrock Depths: High Interrogator Gerstahn
55|22274|C|Quest: A Better Ingredient
55|270124|W|Quest: Lethtendris's Web (Dire Maul)
55|260211|G|Quest: Deadliest Catch (Azshara)
55|11686|T|Blackrock Depths: Eviscerator
55|276746|L|Alcaz Prison: Blazeroar
55|11675|F|Blackrock Depths: Anub'shiah
55|17713|R|Maraudon: Princess Theradras
55|18302|R|Dire Maul: Lethtendris
55|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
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
60|12548|R|Quest: The Princess's Surprise (Blackrock Depths)
60|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
60|13213|K|Blackrock Spire: Mother Smolderweb
60|19167|M|Crafted: Blacksmithing
]])
