-- LevelGuide: eigene Ausrüstungslisten für Builds mit anderer Spec als die Klassenliste
-- Quelle: timesaver.gg/tools/wow-forever/leveling-gear/<klasse>/<spec> (Stand 13.11.2026), Tipps sinngemäß aus den Spec-Guides
-- Zeilenformat: "F|Stufe|ItemID|Platz|Quelle", F = H (Horde), A (Allianz), B (beide)
-- Wird von ns.BandsOf genutzt, wenn der eingeloggte Charakter diesen Build gewählt hat.

local _, ns = ...

-- Teilt die Liste in Horde- und Allianz-Text. Bei "B" mit zwei Fraktions-Quellen bekommt jede ihre eigene.
local function Split(text)
    local h, a = {}, {}
    for line in text:gmatch("[^\n]+") do
        local f, lvl, id, slot, src = line:match("^%s*([HAB])|(%d+)|(%d+)|(%a)|(.-)%s*$")
        if f then
            local hs, as = src, src
            if f == "B" then
                local s = src:gsub(" · ", " / ") .. " / "
                local ph, pa
                for part in s:gmatch("(.-) / ") do
                    if part:find("(Horde)", 1, true) then ph = ph or part
                    elseif part:find("(Alliance)", 1, true) then pa = pa or part end
                end
                hs, as = ph or src, pa or src
            end
            local head = lvl .. "|" .. id .. "|" .. slot .. "|"
            if f ~= "A" then h[#h + 1] = head .. hs end
            if f ~= "H" then a[#a + 1] = head .. as end
        end
    end
    return table.concat(h, "\n"), table.concat(a, "\n")
end

local function Gear(classFile, key, titles, tips, text)
    local C = ns.CLASSES[classFile]
    if not (C and C.builds) then return end
    for _, b in ipairs(C.builds) do
        if b.key == key then
            if tips and not b.tips then b.tips = tips end
            local meta = { titles = {}, tips = {} }
            local base = C.bands or (classFile == "MAGE" and ns.BANDS)
            for i = 1, 6 do
                local cb = base and base[i]
                meta.titles[i] = (titles and titles[i]) or (cb and cb.title) or ""
                meta.tips[i] = (b.tips and b.tips[i]) or (cb and cb.tips) or {}
            end
            local horde, ally = Split(text)
            b.bands = ns.BuildBands(meta, horde)
            b.bandsAlliance = ns.AllianceBands(b.bands, ally)
            return
        end
    end
end

------------------------------------------------------------------------
-- Magier: Feuer (Tipps stehen schon in Builds.lua)
------------------------------------------------------------------------
Gear("MAGE", "fire", nil, nil, [[
A|5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
H|5|4958|B|Quest: Rite of Vision (Mulgore)
A|5|11189|C|Quest: Webwood Egg (Teldrassil)
H|5|4916|C|Quest: Sarkoth (Durotar)
A|5|11187|W|Quest: The Balance of Nature (Teldrassil)
H|5|6060|W|Quest: The Damned (Tirisfal Glades)
A|5|5606|G|Quest: Timberling Sprouts (Teldrassil)
H|5|12299|G|Quest: Proof of Demise (Tirisfal Glades)
A|5|277037|T|Crafted: Tailoring
H|5|4919|T|Quest: Sting of the Scorpid (Durotar)
B|5|263422|L|Quest: The Criminal Element (Zephras Isle)
B|5|2959|F|Vendor: Sheddle Glossgleam (City of Dalaran)
A|5|248008|M|Quest: Rare Books (Elwynn Forest)
A|5|263428|D|Quest: A Magical Affront (Zephras Isle)
H|5|11287|D|Crafted: Enchanting
A|10|281250|B|Quest: Teldrassil (Teldrassil)
H|10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
A|10|270000|C|Quest: WANTED: "Hogger" (Elwynn Forest)
H|10|263332|C|Quest: Unfortunate News (Zephras Isle)
B|10|263336|W|Quest: Breaking the Breaker (Zephras Isle)
B|10|273876|G|Quest: Desperate Times (Zephras Isle)
A|10|263402|T|Quest: Avenged Tenfold (Zephras Isle)
H|10|3442|T|Quest: A New Plague (Tirisfal Glades)
A|10|10549|L|Quest: Protecting the Herd (Dun Morogh)
H|10|281283|L|Quest: Hides for the Forsaken (Tirisfal Glades)
B|10|263406|F|Quest: Confront Lorthuna (Zephras Isle)
H|10|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|10|248008|M|Quest: Rare Books (Elwynn Forest)
H|10|281274|M|Quest: Stormy Potential (Durotar)
A|10|263430|D|Quest: Boughs in the Wind
H|10|11287|D|Crafted: Enchanting
A|15|270227|N|The Hall of Thanes: Faldrim Anvilmar
A|15|286427|B|Quest: Exploring the Alliance (Stormwind City)
H|15|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
A|15|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|15|14150|C|Ragefire Chasm: Jergosh the Invoker
A|15|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|15|14148|W|Ragefire Chasm: Taragaman the Hungerer
A|15|280096|G|Quest: Important Heirlooms (The Hall of Thanes)
H|15|281315|G|Quest: Arugal's Folly (Silverpine Forest)
A|15|3344|T|Quest: Captain Sander's Hidden Treasure (Westfall)
H|15|10820|T|Quest: Mura Runetotem (The Barrens)
A|15|12295|L|Quest: Red Leather Bandanas (Westfall)
H|15|263307|L|Quest: Mercy Falls on Deaf Ears (Zephras Isle)
B|15|263406|F|Quest: Confront Lorthuna (Zephras Isle)
H|15|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|15|271095|M|The Hall of Thanes: Magmatus
H|15|15444|M|Quest: Hidden Enemies (Orgrimmar)
A|15|279898|O|Quest: Important Heirlooms (The Hall of Thanes)
A|15|279896|D|Quest: Old Ironforge Incursion (The Hall of Thanes)
H|15|5242|D|Quest: Arugal's Folly (Silverpine Forest)
B|20|253953|H|Crafted: Tailoring
A|20|279870|N|Quest: Remember That I Love You (Duskwood)
H|20|273457|N|Shadowfang Keep: Rethilgore
B|20|6461|S|Wailing Caverns: Mutanus the Devourer
A|20|6629|B|Wailing Caverns: Verdan the Everliving
H|20|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
A|20|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|20|14150|C|Ragefire Chasm: Jergosh the Invoker
A|20|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|20|251486|W|Quest: A Frightened Request (Ruins of Lordaeron)
B|20|5970|G|Wailing Caverns: Lord Serpentis
A|20|273089|T|Wailing Caverns: Lord Pythas
H|20|271210|T|Ruins of Lordaeron: Bjork
A|20|6659|L|Quest: Escape Through Stealth (Darkshore)
H|20|271207|L|Ruins of Lordaeron: The Abandoned
B|20|263406|F|Quest: Confront Lorthuna (Zephras Isle)
A|20|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|20|279867|R|Quest: Unending Torment (Undercity)
A|20|1156|R|The Deadmines: Gilnid
H|20|6463|R|Wailing Caverns: Mutanus the Devourer
A|20|273298|K|The Deadmines: Cookie
A|20|5201|M|The Deadmines: Captain Greenskin
H|20|6505|M|Quest: Leaders of the Fang (Wailing Caverns)
A|20|5198|D|The Deadmines: Cookie
H|20|8071|D|Quest: Deviate Eradication (Wailing Caverns)
B|25|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|25|279870|N|Quest: Remember That I Love You (Duskwood)
H|25|273457|N|Shadowfang Keep: Rethilgore
B|25|3748|S|Shadowfang Keep: Wolf Master Nandos
B|25|274149|B|Razorfen Kraul: Roogug
A|25|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|25|3461|C|Quest: Assault on Fenris Isle (Silverpine Forest)
A|25|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|25|251486|W|Quest: A Frightened Request (Ruins of Lordaeron)
B|25|5970|G|Wailing Caverns: Lord Serpentis
A|25|6392|T|Shadowfang Keep: Archmage Arugal
H|25|16975|T|Quest: Warsong Supplies (Ashenvale)
B|25|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|25|277218|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
H|25|6482|F|Quest: Elixir of Pain (Hillsbrad Foothills)
A|25|273806|R|The Stockade: Targorr the Dread
H|25|6414|R|Quest: Arugal Must Die (Shadowfang Keep)
A|25|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|25|281673|R|Quest: The Offering of Blood (Silverpine Forest)
B|25|273643|K|Shadowfang Keep: Commander Springvale
B|25|274152|K|Razorfen Kraul: Roogug
B|25|1155|M|Blackfathom Deeps: Twilight Lord Kelris
B|25|7001|D|Quest: Blackfathom Villainy (Blackfathom Deeps)
B|30|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|30|18442|N|Vendor: Officer Areyn (Stormwind City)
H|30|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|30|6685|S|Razorfen Kraul: Death Speaker Jargba
B|30|274149|B|Razorfen Kraul: Roogug
B|30|273044|C|City of Dalaran: Arcanic Enigma
A|30|9448|W|Gnomeregan: Electrocutioner 6000
H|30|273036|W|City of Dalaran: Atrexis the Grave Knight
A|30|5970|G|Wailing Caverns: Lord Serpentis
H|30|10654|G|Quest: Horde Presence (The Barrens)
A|30|6392|T|Shadowfang Keep: Archmage Arugal
H|30|16975|T|Quest: Warsong Supplies (Ashenvale)
B|30|6903|L|Blackfathom Deeps: Twilight Lord Kelris
B|30|273024|F|Excavation Site: Wetlands: Saltspine
B|30|273030|R|Excavation Site: Wetlands: Relic Guardian
B|30|6750|R|Quest: Willix the Importer (Razorfen Kraul)
B|30|273643|K|Shadowfang Keep: Commander Springvale
B|30|274152|K|Razorfen Kraul: Roogug
B|30|6691|M|Razorfen Kraul: Agathelos the Raging
B|30|273027|O|Excavation Site: Wetlands: Shadetooth
B|30|273043|D|City of Dalaran: Arcanic Enigma
A|35|9492|H|Gnomeregan: Mekgineer Thermaplugg
H|35|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|35|18442|N|Vendor: Officer Areyn (Stormwind City)
H|35|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|35|7684|S|Scarlet Monastery: Bloodmage Thalnos
B|35|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
B|35|7711|C|Scarlet Monastery: Arcanist Doan
A|35|9448|W|Gnomeregan: Electrocutioner 6000
H|35|273036|W|City of Dalaran: Atrexis the Grave Knight
A|35|5970|G|Wailing Caverns: Lord Serpentis
H|35|10654|G|Quest: Horde Presence (The Barrens)
A|35|6392|T|Shadowfang Keep: Archmage Arugal
H|35|16975|T|Quest: Warsong Supplies (Ashenvale)
B|35|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|35|273024|F|Excavation Site: Wetlands: Saltspine
H|35|279843|F|Quest: Heart of Disruption (City of Dalaran)
B|35|281635|R|Quest: Greater Friend of the Library
B|35|273030|R|Excavation Site: Wetlands: Relic Guardian
B|35|274615|K|The Drowned City: Primeval Elemental
B|35|273643|K|Shadowfang Keep: Commander Springvale
B|35|7714|M|Scarlet Monastery: Arcanist Doan
B|35|7685|O|Scarlet Monastery: Bloodmage Thalnos
A|35|273043|D|City of Dalaran: Arcanic Enigma
H|35|6806|D|Quest: Final Passage (Thousand Needles)
A|40|9492|H|Gnomeregan: Mekgineer Thermaplugg
H|40|7720|H|Scarlet Monastery: High Inquisitor Whitemane
B|40|7722|N|Scarlet Monastery: High Inquisitor Whitemane
B|40|7684|S|Scarlet Monastery: Bloodmage Thalnos
B|40|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|40|7711|C|Scarlet Monastery: Arcanist Doan
H|40|2231|C|Quest: WANTED: Baron Vardus (Hillsbrad Foothills)
A|40|9448|W|Gnomeregan: Electrocutioner 6000
H|40|279883|W|Quest: The Saltseer Captain (The Drowned City)
A|40|5970|G|Wailing Caverns: Lord Serpentis
H|40|10654|G|Quest: Horde Presence (The Barrens)
B|40|10771|T|Razorfen Downs: Mordresh Fire Eye
A|40|279878|L|Quest: The Web of Magic (Alterac Mountains)
H|40|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|40|273024|F|Excavation Site: Wetlands: Saltspine
H|40|279843|F|Quest: Heart of Disruption (City of Dalaran)
B|40|281635|R|Quest: Greater Friend of the Library
B|40|270081|R|Quest: Bring the Light (Razorfen Downs) (Alliance) / Quest: Bring the End (Razorfen Downs) (Horde)
B|40|274615|K|The Drowned City: Primeval Elemental
B|40|273643|K|Shadowfang Keep: Commander Springvale
B|40|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
B|40|7515|O|Quest: Celestial Power
B|40|274425|D|Uldaman: Obsidian Sentinel
B|45|270099|H|Quest: Divino-matic Rod (Zul'Farrak)
A|45|7673|N|Quest: Restoring the Necklace (Uldaman)
H|45|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|45|11310|S|Uldaman: Galgann Firehammer
B|45|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|45|17775|C|Quest: Twisted Evils (Maraudon)
H|45|2231|C|Quest: WANTED: Baron Vardus (Hillsbrad Foothills)
A|45|9448|W|Gnomeregan: Electrocutioner 6000
H|45|11469|W|Quest: The Captain's Chest (Stranglethorn Vale)
A|45|275021|G|Quest: Dunston Checks Out (Riverglades)
H|45|270086|G|Quest: Overlord Mok'Morokk's Concern (Dustwallow Marsh)
B|45|17755|T|Maraudon: Lord Vyletongue
B|45|270090|L|Quest: Cracking Maury's Foot (Stranglethorn Vale)
B|45|20641|F|Quest: Southsea Shakedown (Tanaris)
B|45|6440|R|Zul'Farrak: Sergeant Bly
A|45|281635|R|Quest: Greater Friend of the Library
H|45|275043|R|Quest: Bloodmaster's Ring (Riverglades)
B|45|274615|K|The Drowned City: Primeval Elemental
B|45|274641|K|Zul'Farrak: Theka the Martyr
B|45|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
B|45|221344|O|Quest: A Lesson in Literacy
B|45|274655|D|Zul'Farrak: Ruuzlu
B|50|270099|H|Quest: Divino-matic Rod (Zul'Farrak)
B|50|20037|N|Quest: Destroy Morphaz
B|50|11624|S|Blackrock Depths: High Interrogator Gerstahn
B|50|11623|B|Blackrock Depths: Houndmaster Grebmar
A|50|270113|C|Quest: WANTED: Overseer Maltorius (Searing Gorge)
H|50|2231|C|Quest: WANTED: Baron Vardus (Hillsbrad Foothills)
A|50|9448|W|Gnomeregan: Electrocutioner 6000
H|50|11469|W|Quest: The Captain's Chest (Stranglethorn Vale)
A|50|275021|G|Quest: Dunston Checks Out (Riverglades)
H|50|11634|G|Blackrock Depths: Hedrum the Creeper
B|50|11662|T|Blackrock Depths: Ok'thor the Breaker
B|50|270090|L|Quest: Cracking Maury's Foot (Stranglethorn Vale)
B|50|20641|F|Quest: Southsea Shakedown (Tanaris)
B|50|11824|R|Blackrock Depths: Ok'thor the Breaker
B|50|6440|R|Zul'Farrak: Sergeant Bly
B|50|274615|K|The Drowned City: Primeval Elemental
B|50|20036|K|Quest: Destroy Morphaz
B|50|17719|M|Maraudon: Tinkerer Gizlock
B|50|221344|O|Quest: A Lesson in Literacy
B|50|11748|D|Blackrock Depths: Pyromancer Loregrain
B|55|18727|H|Stratholme: Magistrate Barthilas
B|55|20037|N|Quest: Destroy Morphaz
B|55|11624|S|Blackrock Depths: High Interrogator Gerstahn
B|55|11623|B|Blackrock Depths: Houndmaster Grebmar
B|55|280057|C|Blackmaw Hold: Impaan the Imprisoner
B|55|11962|W|Quest: The Love Potion (Blackrock Depths)
A|55|275715|G|Quest: Contents Under Pressure (Mount Hyjal)
H|55|11634|G|Blackrock Depths: Hedrum the Creeper
B|55|11662|T|Blackrock Depths: Ok'thor the Breaker
B|55|279826|L|Quest: A Bit of Wet Work (Alcaz Prison) (Alliance) / Quest: A Little Payback (Alcaz Prison) (Horde)
B|55|11822|F|Blackrock Depths: Golem Lord Argelmach
B|55|18314|R|Dire Maul: Alzzin the Wildshaper
B|55|11824|R|Blackrock Depths: Ok'thor the Breaker
B|55|274615|K|The Drowned City: Primeval Elemental
B|55|20036|K|Quest: Destroy Morphaz
B|55|22266|M|Blackrock Depths: Gorosh the Dervish
B|55|18316|O|Dire Maul: Pusillin
B|55|18301|D|Dire Maul: Lethtendris
B|60|22267|H|Blackrock Spire: General Drakkisath
B|60|19426|N|Quest: 1200 Tickets - Orb of the Darkmoon
B|60|19050|S|Crafted: Tailoring
B|60|15421|B|Quest: In Dreams (Western Plaguelands)
B|60|14152|C|Crafted: Tailoring
B|60|254065|W|Crafted: Tailoring
B|60|14146|G|Crafted: Tailoring
B|60|18405|T|Crafted: Tailoring
B|60|13170|L|Blackrock Spire: Highlord Omokk
B|60|273907|F|Crafted: Tailoring
B|60|22339|R|Blackrock Spire: Lord Valthalak
B|60|22433|R|Scholomance: Darkmaster Gandling
B|60|274615|K|The Drowned City: Primeval Elemental
A|60|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
H|60|270225|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|60|22383|M|Crafted: Blacksmithing
B|60|18316|O|Dire Maul: Pusillin
B|60|279246|D|Crafted: Enchanting
]])

------------------------------------------------------------------------
-- Magier: Frost (Tipps stehen schon in Builds.lua)
------------------------------------------------------------------------
Gear("MAGE", "frost", nil, nil, [[
A|5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
H|5|4958|B|Quest: Rite of Vision (Mulgore)
A|5|11189|C|Quest: Webwood Egg (Teldrassil)
H|5|4916|C|Quest: Sarkoth (Durotar)
A|5|11187|W|Quest: The Balance of Nature (Teldrassil)
H|5|6060|W|Quest: The Damned (Tirisfal Glades)
A|5|5606|G|Quest: Timberling Sprouts (Teldrassil)
H|5|12299|G|Quest: Proof of Demise (Tirisfal Glades)
A|5|277037|T|Crafted: Tailoring
H|5|4919|T|Quest: Sting of the Scorpid (Durotar)
B|5|263422|L|Quest: The Criminal Element (Zephras Isle)
B|5|2959|F|Vendor: Sheddle Glossgleam (City of Dalaran)
A|5|248008|M|Quest: Rare Books (Elwynn Forest)
A|5|263428|D|Quest: A Magical Affront (Zephras Isle)
H|5|11287|D|Crafted: Enchanting
A|10|281250|B|Quest: Teldrassil (Teldrassil)
H|10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
A|10|270000|C|Quest: WANTED: "Hogger" (Elwynn Forest)
H|10|263332|C|Quest: Unfortunate News (Zephras Isle)
B|10|263336|W|Quest: Breaking the Breaker (Zephras Isle)
B|10|273876|G|Quest: Desperate Times (Zephras Isle)
A|10|263402|T|Quest: Avenged Tenfold (Zephras Isle)
H|10|3442|T|Quest: A New Plague (Tirisfal Glades)
A|10|10549|L|Quest: Protecting the Herd (Dun Morogh)
H|10|281283|L|Quest: Hides for the Forsaken (Tirisfal Glades)
B|10|263406|F|Quest: Confront Lorthuna (Zephras Isle)
H|10|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|10|248008|M|Quest: Rare Books (Elwynn Forest)
H|10|281274|M|Quest: Stormy Potential (Durotar)
A|10|263430|D|Quest: Boughs in the Wind
H|10|11287|D|Crafted: Enchanting
A|15|270227|N|The Hall of Thanes: Faldrim Anvilmar
A|15|286427|B|Quest: Exploring the Alliance (Stormwind City)
H|15|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
A|15|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|15|14150|C|Ragefire Chasm: Jergosh the Invoker
A|15|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|15|14148|W|Ragefire Chasm: Taragaman the Hungerer
A|15|280096|G|Quest: Important Heirlooms (The Hall of Thanes)
H|15|281315|G|Quest: Arugal's Folly (Silverpine Forest)
A|15|3344|T|Quest: Captain Sander's Hidden Treasure (Westfall)
H|15|10820|T|Quest: Mura Runetotem (The Barrens)
A|15|12295|L|Quest: Red Leather Bandanas (Westfall)
H|15|263307|L|Quest: Mercy Falls on Deaf Ears (Zephras Isle)
B|15|263406|F|Quest: Confront Lorthuna (Zephras Isle)
H|15|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|15|271095|M|The Hall of Thanes: Magmatus
H|15|15444|M|Quest: Hidden Enemies (Orgrimmar)
A|15|279898|O|Quest: Important Heirlooms (The Hall of Thanes)
A|15|279896|D|Quest: Old Ironforge Incursion (The Hall of Thanes)
H|15|5242|D|Quest: Arugal's Folly (Silverpine Forest)
B|20|253951|H|Crafted: Tailoring
A|20|279870|N|Quest: Remember That I Love You (Duskwood)
H|20|273457|N|Shadowfang Keep: Rethilgore
B|20|6461|S|Wailing Caverns: Mutanus the Devourer
A|20|6629|B|Wailing Caverns: Verdan the Everliving
H|20|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
A|20|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|20|14150|C|Ragefire Chasm: Jergosh the Invoker
A|20|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|20|251486|W|Quest: A Frightened Request (Ruins of Lordaeron)
B|20|5970|G|Wailing Caverns: Lord Serpentis
A|20|273089|T|Wailing Caverns: Lord Pythas
H|20|271210|T|Ruins of Lordaeron: Bjork
A|20|6659|L|Quest: Escape Through Stealth (Darkshore)
H|20|271207|L|Ruins of Lordaeron: The Abandoned
B|20|263406|F|Quest: Confront Lorthuna (Zephras Isle)
A|20|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|20|279867|R|Quest: Unending Torment (Undercity)
A|20|1156|R|The Deadmines: Gilnid
H|20|6463|R|Wailing Caverns: Mutanus the Devourer
A|20|273298|K|The Deadmines: Cookie
A|20|5201|M|The Deadmines: Captain Greenskin
H|20|271215|M|Ruins of Lordaeron: Rath'mael
A|20|5198|D|The Deadmines: Cookie
H|20|8071|D|Quest: Deviate Eradication (Wailing Caverns)
B|25|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|25|279870|N|Quest: Remember That I Love You (Duskwood)
H|25|273457|N|Shadowfang Keep: Rethilgore
B|25|3748|S|Shadowfang Keep: Wolf Master Nandos
B|25|274149|B|Razorfen Kraul: Roogug
A|25|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|25|3461|C|Quest: Assault on Fenris Isle (Silverpine Forest)
A|25|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|25|251486|W|Quest: A Frightened Request (Ruins of Lordaeron)
B|25|5970|G|Wailing Caverns: Lord Serpentis
A|25|6392|T|Shadowfang Keep: Archmage Arugal
H|25|16975|T|Quest: Warsong Supplies (Ashenvale)
B|25|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|25|277218|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
H|25|6482|F|Quest: Elixir of Pain (Hillsbrad Foothills)
A|25|273806|R|The Stockade: Targorr the Dread
H|25|6414|R|Quest: Arugal Must Die (Shadowfang Keep)
A|25|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|25|281673|R|Quest: The Offering of Blood (Silverpine Forest)
B|25|273643|K|Shadowfang Keep: Commander Springvale
B|25|274152|K|Razorfen Kraul: Roogug
B|25|1155|M|Blackfathom Deeps: Twilight Lord Kelris
B|25|7001|D|Quest: Blackfathom Villainy (Blackfathom Deeps)
B|30|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|30|18442|N|Vendor: Officer Areyn (Stormwind City)
H|30|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|30|6685|S|Razorfen Kraul: Death Speaker Jargba
B|30|274149|B|Razorfen Kraul: Roogug
B|30|273044|C|City of Dalaran: Arcanic Enigma
A|30|9448|W|Gnomeregan: Electrocutioner 6000
H|30|273036|W|City of Dalaran: Atrexis the Grave Knight
A|30|273034|G|City of Dalaran: Arcane Anomaly
H|30|10654|G|Quest: Horde Presence (The Barrens)
A|30|6392|T|Shadowfang Keep: Archmage Arugal
H|30|16975|T|Quest: Warsong Supplies (Ashenvale)
B|30|6903|L|Blackfathom Deeps: Twilight Lord Kelris
B|30|273024|F|Excavation Site: Wetlands: Saltspine
B|30|273030|R|Excavation Site: Wetlands: Relic Guardian
B|30|6750|R|Quest: Willix the Importer (Razorfen Kraul)
B|30|273643|K|Shadowfang Keep: Commander Springvale
B|30|274152|K|Razorfen Kraul: Roogug
B|30|6691|M|Razorfen Kraul: Agathelos the Raging
B|30|273027|O|Excavation Site: Wetlands: Shadetooth
B|30|273043|D|City of Dalaran: Arcanic Enigma
A|35|9492|H|Gnomeregan: Mekgineer Thermaplugg
H|35|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|35|18442|N|Vendor: Officer Areyn (Stormwind City)
H|35|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|35|7684|S|Scarlet Monastery: Bloodmage Thalnos
B|35|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|35|273044|C|City of Dalaran: Arcanic Enigma
H|35|17043|C|Quest: An Unholy Alliance (Razorfen Downs)
A|35|9448|W|Gnomeregan: Electrocutioner 6000
H|35|273036|W|City of Dalaran: Atrexis the Grave Knight
A|35|273034|G|City of Dalaran: Arcane Anomaly
H|35|10654|G|Quest: Horde Presence (The Barrens)
A|35|6392|T|Shadowfang Keep: Archmage Arugal
H|35|16975|T|Quest: Warsong Supplies (Ashenvale)
B|35|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|35|273024|F|Excavation Site: Wetlands: Saltspine
H|35|279843|F|Quest: Heart of Disruption (City of Dalaran)
B|35|281635|R|Quest: Greater Friend of the Library
B|35|273030|R|Excavation Site: Wetlands: Relic Guardian
B|35|274615|K|The Drowned City: Primeval Elemental
B|35|273643|K|Shadowfang Keep: Commander Springvale
B|35|7714|M|Scarlet Monastery: Arcanist Doan
B|35|7685|O|Scarlet Monastery: Bloodmage Thalnos
A|35|273043|D|City of Dalaran: Arcanic Enigma
H|35|6806|D|Quest: Final Passage (Thousand Needles)
A|40|9492|H|Gnomeregan: Mekgineer Thermaplugg
H|40|7720|H|Scarlet Monastery: High Inquisitor Whitemane
B|40|7722|N|Scarlet Monastery: High Inquisitor Whitemane
B|40|7684|S|Scarlet Monastery: Bloodmage Thalnos
B|40|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
B|40|10762|C|Razorfen Downs: Amnennar the Coldbringer
A|40|9448|W|Gnomeregan: Electrocutioner 6000
H|40|279883|W|Quest: The Saltseer Captain (The Drowned City)
A|40|273034|G|City of Dalaran: Arcane Anomaly
H|40|10654|G|Quest: Horde Presence (The Barrens)
B|40|10771|T|Razorfen Downs: Mordresh Fire Eye
A|40|279878|L|Quest: The Web of Magic (Alterac Mountains)
H|40|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|40|273024|F|Excavation Site: Wetlands: Saltspine
H|40|279843|F|Quest: Heart of Disruption (City of Dalaran)
B|40|281635|R|Quest: Greater Friend of the Library
B|40|270081|R|Quest: Bring the Light (Razorfen Downs) (Alliance) / Quest: Bring the End (Razorfen Downs) (Horde)
B|40|274615|K|The Drowned City: Primeval Elemental
B|40|273643|K|Shadowfang Keep: Commander Springvale
B|40|274381|M|Razorfen Downs: Amnennar the Coldbringer
B|40|274425|D|Uldaman: Obsidian Sentinel
B|45|270099|H|Quest: Divino-matic Rod (Zul'Farrak)
A|45|7673|N|Quest: Restoring the Necklace (Uldaman)
H|45|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|45|7684|S|Scarlet Monastery: Bloodmage Thalnos
B|45|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
B|45|17775|C|Quest: Twisted Evils (Maraudon)
A|45|9448|W|Gnomeregan: Electrocutioner 6000
H|45|11469|W|Quest: The Captain's Chest (Stranglethorn Vale)
A|45|275021|G|Quest: Dunston Checks Out (Riverglades)
H|45|270086|G|Quest: Overlord Mok'Morokk's Concern (Dustwallow Marsh)
B|45|17755|T|Maraudon: Lord Vyletongue
B|45|270090|L|Quest: Cracking Maury's Foot (Stranglethorn Vale)
B|45|20641|F|Quest: Southsea Shakedown (Tanaris)
B|45|6440|R|Zul'Farrak: Sergeant Bly
A|45|281635|R|Quest: Greater Friend of the Library
H|45|275043|R|Quest: Bloodmaster's Ring (Riverglades)
B|45|274615|K|The Drowned City: Primeval Elemental
B|45|274641|K|Zul'Farrak: Theka the Martyr
B|45|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
B|45|221344|O|Quest: A Lesson in Literacy
B|45|274655|D|Zul'Farrak: Ruuzlu
B|50|270099|H|Quest: Divino-matic Rod (Zul'Farrak)
B|50|20037|N|Quest: Destroy Morphaz
B|50|11624|S|Blackrock Depths: High Interrogator Gerstahn
B|50|11623|B|Blackrock Depths: Houndmaster Grebmar
B|50|270113|C|Quest: WANTED: Overseer Maltorius (Searing Gorge)
A|50|9448|W|Gnomeregan: Electrocutioner 6000
H|50|11469|W|Quest: The Captain's Chest (Stranglethorn Vale)
A|50|275021|G|Quest: Dunston Checks Out (Riverglades)
H|50|11634|G|Blackrock Depths: Hedrum the Creeper
B|50|11662|T|Blackrock Depths: Ok'thor the Breaker
B|50|270090|L|Quest: Cracking Maury's Foot (Stranglethorn Vale)
B|50|20641|F|Quest: Southsea Shakedown (Tanaris)
B|50|11824|R|Blackrock Depths: Ok'thor the Breaker
B|50|6440|R|Zul'Farrak: Sergeant Bly
B|50|274615|K|The Drowned City: Primeval Elemental
A|50|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
H|50|270225|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|50|17719|M|Maraudon: Tinkerer Gizlock
B|50|221344|O|Quest: A Lesson in Literacy
B|50|276735|D|Alcaz Prison: Tidemistress Ca'zass
B|55|18727|H|Stratholme: Magistrate Barthilas
B|55|20037|N|Quest: Destroy Morphaz
B|55|11782|S|Blackrock Depths: Warder Stilgiss
B|55|11623|B|Blackrock Depths: Houndmaster Grebmar
B|55|280057|C|Blackmaw Hold: Impaan the Imprisoner
B|55|11962|W|Quest: The Love Potion (Blackrock Depths)
A|55|275021|G|Quest: Dunston Checks Out (Riverglades)
H|55|11634|G|Blackrock Depths: Hedrum the Creeper
B|55|11662|T|Blackrock Depths: Ok'thor the Breaker
B|55|279826|L|Quest: A Bit of Wet Work (Alcaz Prison) (Alliance) / Quest: A Little Payback (Alcaz Prison) (Horde)
B|55|18307|F|Dire Maul: Hydrospawn
B|55|18314|R|Dire Maul: Alzzin the Wildshaper
B|55|11824|R|Blackrock Depths: Ok'thor the Breaker
B|55|274615|K|The Drowned City: Primeval Elemental
A|55|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
H|55|270225|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|55|11784|M|Blackrock Depths: Warder Stilgiss
B|55|18316|O|Dire Maul: Pusillin
B|55|18301|D|Dire Maul: Lethtendris
B|60|22267|H|Blackrock Spire: General Drakkisath
B|60|19426|N|Quest: 1200 Tickets - Orb of the Darkmoon
B|60|19050|S|Crafted: Tailoring
B|60|15421|B|Quest: In Dreams (Western Plaguelands)
B|60|14152|C|Crafted: Tailoring
B|60|254063|W|Crafted: Tailoring
B|60|273905|G|Crafted: Tailoring
B|60|18405|T|Crafted: Tailoring
B|60|13170|L|Blackrock Spire: Highlord Omokk
B|60|273907|F|Crafted: Tailoring
B|60|22339|R|Blackrock Spire: Lord Valthalak
B|60|22433|R|Scholomance: Darkmaster Gandling
B|60|274615|K|The Drowned City: Primeval Elemental
A|60|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
H|60|270225|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|60|22383|M|Crafted: Blacksmithing
B|60|18316|O|Dire Maul: Pusillin
B|60|279246|D|Crafted: Enchanting
]])

------------------------------------------------------------------------
-- Hexenmeister: Dämonologie
------------------------------------------------------------------------
Gear("WARLOCK", "demo",
    { "Einstieg", "Unheilige Macht", "Sayaad", "Seelenverbindung", "Dämonenpakt", "Endspurt" },
    {
        { "Verderbnis auf jedes Ziel, Aderlass wenn Leben voll", "Wichtel ab 1, Leerwandler-Quest ab 10" },
        { "Erst Unheilige Macht 5/5: der Dämon macht den Schaden", "Sengender Schmerz ab 18" },
        { "Sayaad-Quest ab 20, Sayaad als Kämpfer", "Ab 25 Demonic Brand: Sengender Schmerz auf das Ziel des Dämons" },
        { "Ab 30 Seelenverbindung (braucht Dämonische Opferung)", "Teufelsjäger-Quest ab 30, Höllenfeuer für Gruppen" },
        { "Ab 40 Dämonenpakt, dann Verderbnis sofort (45)", "Reittier-Quest ab 40" },
        { "Inferno-Quest ab 50, Pandemie ab 57", "Mit 60 auf Raid-Build 2 / 31 / 18 umskillen" },
    }, [[
A|5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
H|5|4958|B|Quest: Rite of Vision (Mulgore)
A|5|11189|C|Quest: Webwood Egg (Teldrassil)
H|5|4916|C|Quest: Sarkoth (Durotar)
A|5|11187|W|Quest: The Balance of Nature (Teldrassil)
H|5|6060|W|Quest: The Damned (Tirisfal Glades)
A|5|5606|G|Quest: Timberling Sprouts (Teldrassil)
H|5|12299|G|Quest: Proof of Demise (Tirisfal Glades)
A|5|277037|T|Crafted: Tailoring
H|5|4919|T|Quest: Sting of the Scorpid (Durotar)
B|5|263422|L|Quest: The Criminal Element (Zephras Isle)
B|5|2959|F|Vendor: Sheddle Glossgleam (City of Dalaran)
A|5|248008|M|Quest: Rare Books (Elwynn Forest)
A|5|263428|D|Quest: A Magical Affront (Zephras Isle)
H|5|11287|D|Crafted: Enchanting
A|10|281250|B|Quest: Teldrassil (Teldrassil)
H|10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
A|10|270000|C|Quest: WANTED: "Hogger" (Elwynn Forest)
H|10|263332|C|Quest: Unfortunate News (Zephras Isle)
B|10|263336|W|Quest: Breaking the Breaker (Zephras Isle)
B|10|273876|G|Quest: Desperate Times (Zephras Isle)
A|10|263402|T|Quest: Avenged Tenfold (Zephras Isle)
H|10|3442|T|Quest: A New Plague (Tirisfal Glades)
A|10|10549|L|Quest: Protecting the Herd (Dun Morogh)
H|10|281283|L|Quest: Hides for the Forsaken (Tirisfal Glades)
B|10|263406|F|Quest: Confront Lorthuna (Zephras Isle)
H|10|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|10|248008|M|Quest: Rare Books (Elwynn Forest)
H|10|281274|M|Quest: Stormy Potential (Durotar)
A|10|263428|D|Quest: A Magical Affront (Zephras Isle)
H|10|11287|D|Crafted: Enchanting
A|15|270227|N|The Hall of Thanes: Faldrim Anvilmar
A|15|286427|B|Quest: Exploring the Alliance (Stormwind City)
H|15|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
A|15|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|15|271206|C|Ruins of Lordaeron: The Baron
A|15|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|15|14148|W|Ragefire Chasm: Taragaman the Hungerer
A|15|280096|G|Quest: Important Heirlooms (The Hall of Thanes)
H|15|281315|G|Quest: Arugal's Folly (Silverpine Forest)
A|15|3344|T|Quest: Captain Sander's Hidden Treasure (Westfall)
H|15|10820|T|Quest: Mura Runetotem (The Barrens)
A|15|12295|L|Quest: Red Leather Bandanas (Westfall)
H|15|15449|L|Quest: The Power to Destroy... (Ragefire Chasm)
B|15|263406|F|Quest: Confront Lorthuna (Zephras Isle)
H|15|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|15|271095|M|The Hall of Thanes: Magmatus
H|15|15444|M|Quest: Hidden Enemies (Orgrimmar)
A|15|279898|O|Quest: Important Heirlooms (The Hall of Thanes)
A|15|279896|D|Quest: Old Ironforge Incursion (The Hall of Thanes)
H|15|5242|D|Quest: Arugal's Folly (Silverpine Forest)
B|20|253955|H|Crafted: Tailoring
A|20|279870|N|Quest: Remember That I Love You (Duskwood)
H|20|277203|N|Quest: Friend of the Library
B|20|6461|S|Wailing Caverns: Mutanus the Devourer
B|20|6629|B|Wailing Caverns: Verdan the Everliving
A|20|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|20|271206|C|Ruins of Lordaeron: The Baron
A|20|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|20|251486|W|Quest: A Frightened Request (Ruins of Lordaeron)
B|20|5970|G|Wailing Caverns: Lord Serpentis
A|20|273089|T|Wailing Caverns: Lord Pythas
H|20|271210|T|Ruins of Lordaeron: Bjork
A|20|6659|L|Quest: Escape Through Stealth (Darkshore)
H|20|271207|L|Ruins of Lordaeron: The Abandoned
B|20|263406|F|Quest: Confront Lorthuna (Zephras Isle)
A|20|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|20|279867|R|Quest: Unending Torment (Undercity)
A|20|1156|R|The Deadmines: Gilnid
H|20|6463|R|Wailing Caverns: Mutanus the Devourer
A|20|273298|K|The Deadmines: Cookie
A|20|5201|M|The Deadmines: Captain Greenskin
H|20|6505|M|Quest: Leaders of the Fang (Wailing Caverns)
A|20|5198|D|The Deadmines: Cookie
H|20|8071|D|Quest: Deviate Eradication (Wailing Caverns)
B|25|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|25|279870|N|Quest: Remember That I Love You (Duskwood)
H|25|277203|N|Quest: Friend of the Library
B|25|3748|S|Shadowfang Keep: Wolf Master Nandos
B|25|274149|B|Razorfen Kraul: Roogug
A|25|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|25|3461|C|Quest: Assault on Fenris Isle (Silverpine Forest)
A|25|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|25|251486|W|Quest: A Frightened Request (Ruins of Lordaeron)
B|25|5970|G|Wailing Caverns: Lord Serpentis
A|25|6392|T|Shadowfang Keep: Archmage Arugal
H|25|16975|T|Quest: Warsong Supplies (Ashenvale)
B|25|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|25|277218|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
H|25|6482|F|Quest: Elixir of Pain (Hillsbrad Foothills)
A|25|273806|R|The Stockade: Targorr the Dread
H|25|6414|R|Quest: Arugal Must Die (Shadowfang Keep)
A|25|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|25|3739|R|Quest: Souvenirs of Death (Hillsbrad Foothills)
B|25|273643|K|Shadowfang Keep: Commander Springvale
B|25|274152|K|Razorfen Kraul: Roogug
B|25|15109|M|Quest: The Orb of Soran'ruk
B|25|7001|D|Quest: Blackfathom Villainy (Blackfathom Deeps)
A|30|3556|H|Quest: You Have Served Us Well (Stormwind City)
H|30|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|30|18442|N|Vendor: Officer Areyn (Stormwind City)
H|30|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|30|6685|S|Razorfen Kraul: Death Speaker Jargba
B|30|274149|B|Razorfen Kraul: Roogug
B|30|273044|C|City of Dalaran: Arcanic Enigma
A|30|9448|W|Gnomeregan: Electrocutioner 6000
H|30|271740|W|Quest: Open the Maw (Excavation Site: Wetlands)
B|30|273034|G|City of Dalaran: Arcane Anomaly
A|30|6392|T|Shadowfang Keep: Archmage Arugal
H|30|16975|T|Quest: Warsong Supplies (Ashenvale)
B|30|6903|L|Blackfathom Deeps: Twilight Lord Kelris
B|30|273024|F|Excavation Site: Wetlands: Saltspine
B|30|273030|R|Excavation Site: Wetlands: Relic Guardian
A|30|273806|R|The Stockade: Targorr the Dread
H|30|6750|R|Quest: Willix the Importer (Razorfen Kraul)
B|30|273643|K|Shadowfang Keep: Commander Springvale
B|30|274152|K|Razorfen Kraul: Roogug
B|30|6691|M|Razorfen Kraul: Agathelos the Raging
B|30|273027|O|Excavation Site: Wetlands: Shadetooth
B|30|273043|D|City of Dalaran: Arcanic Enigma
A|35|9492|H|Gnomeregan: Mekgineer Thermaplugg
H|35|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|35|18442|N|Vendor: Officer Areyn (Stormwind City)
H|35|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
A|35|4197|S|Quest: The Crone of the Kraul (Razorfen Kraul)
H|35|4197|S|Quest: A Vengeful Fate (Razorfen Kraul)
B|35|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|35|15455|C|Quest: Hints of a New Plague? (Hillsbrad Foothills)
H|35|17043|C|Quest: An Unholy Alliance (Razorfen Downs)
A|35|9448|W|Gnomeregan: Electrocutioner 6000
H|35|271740|W|Quest: Open the Maw (Excavation Site: Wetlands)
B|35|273034|G|City of Dalaran: Arcane Anomaly
A|35|6392|T|Shadowfang Keep: Archmage Arugal
H|35|16975|T|Quest: Warsong Supplies (Ashenvale)
A|35|270056|L|Quest: Stromgarde Badges (Arathi Highlands)
H|35|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|35|273024|F|Excavation Site: Wetlands: Saltspine
H|35|279843|F|Quest: Heart of Disruption (City of Dalaran)
B|35|281635|R|Quest: Greater Friend of the Library
B|35|273030|R|Excavation Site: Wetlands: Relic Guardian
B|35|274615|K|The Drowned City: Primeval Elemental
B|35|273643|K|Shadowfang Keep: Commander Springvale
B|35|7714|M|Scarlet Monastery: Arcanist Doan
B|35|7685|O|Scarlet Monastery: Bloodmage Thalnos
A|35|273043|D|City of Dalaran: Arcanic Enigma
H|35|6806|D|Quest: Final Passage (Thousand Needles)
A|40|9492|H|Gnomeregan: Mekgineer Thermaplugg
H|40|7720|H|Scarlet Monastery: High Inquisitor Whitemane
B|40|7722|N|Scarlet Monastery: High Inquisitor Whitemane
A|40|4197|S|Quest: The Crone of the Kraul (Razorfen Kraul)
H|40|4197|S|Quest: A Vengeful Fate (Razorfen Kraul)
B|40|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|40|274941|C|Quest: Snargl's Snout (Riverglades)
H|40|270082|C|Quest: Trol'kalar (Arathi Highlands)
A|40|9448|W|Gnomeregan: Electrocutioner 6000
H|40|279883|W|Quest: The Saltseer Captain (The Drowned City)
B|40|273034|G|City of Dalaran: Arcane Anomaly
B|40|10771|T|Razorfen Downs: Mordresh Fire Eye
B|40|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
A|40|273024|F|Excavation Site: Wetlands: Saltspine
H|40|279843|F|Quest: Heart of Disruption (City of Dalaran)
B|40|281635|R|Quest: Greater Friend of the Library
A|40|270081|R|Quest: Bring the Light (Razorfen Downs)
H|40|270081|R|Quest: Bring the End (Razorfen Downs)
B|40|274615|K|The Drowned City: Primeval Elemental
B|40|273643|K|Shadowfang Keep: Commander Springvale
B|40|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
B|40|7685|O|Scarlet Monastery: Bloodmage Thalnos
B|40|274425|D|Uldaman: Obsidian Sentinel
B|45|270099|H|Quest: Divino-matic Rod (Zul'Farrak)
A|45|7673|N|Quest: Restoring the Necklace (Uldaman)
H|45|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
A|45|4197|S|Quest: The Crone of the Kraul (Razorfen Kraul)
H|45|4197|S|Quest: A Vengeful Fate (Razorfen Kraul)
B|45|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|45|17775|C|Quest: Twisted Evils (Maraudon)
H|45|20642|C|Quest: Oran's Gratitude (The Hinterlands)
A|45|9448|W|Gnomeregan: Electrocutioner 6000
H|45|11469|W|Quest: The Captain's Chest (Stranglethorn Vale)
A|45|275021|G|Quest: Dunston Checks Out (Riverglades)
H|45|273034|G|City of Dalaran: Arcane Anomaly
B|45|17755|T|Maraudon: Lord Vyletongue
B|45|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
A|45|20641|F|Quest: Southsea Shakedown (Tanaris)
H|45|279843|F|Quest: Heart of Disruption (City of Dalaran)
A|45|6440|R|Zul'Farrak: Sergeant Bly
H|45|275043|R|Quest: Bloodmaster's Ring (Riverglades)
A|45|281635|R|Quest: Greater Friend of the Library
H|45|6440|R|Zul'Farrak: Sergeant Bly
B|45|274615|K|The Drowned City: Primeval Elemental
B|45|274641|K|Zul'Farrak: Theka the Martyr
B|45|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
B|45|7685|O|Scarlet Monastery: Bloodmage Thalnos
B|45|274655|D|Zul'Farrak: Ruuzlu
B|50|270099|H|Quest: Divino-matic Rod (Zul'Farrak)
A|50|7673|N|Quest: Restoring the Necklace (Uldaman)
H|50|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|50|11624|S|Blackrock Depths: High Interrogator Gerstahn
B|50|11623|B|Blackrock Depths: Houndmaster Grebmar
B|50|20530|C|Quest: Trolls of a Feather
A|50|9448|W|Gnomeregan: Electrocutioner 6000
H|50|11469|W|Quest: The Captain's Chest (Stranglethorn Vale)
A|50|275021|G|Quest: Dunston Checks Out (Riverglades)
H|50|11634|G|Blackrock Depths: Hedrum the Creeper
B|50|11662|T|Blackrock Depths: Ok'thor the Breaker
B|50|274999|L|Krol'dok Stronghold: Twilight Commander Zarmok
A|50|20641|F|Quest: Southsea Shakedown (Tanaris)
H|50|279843|F|Quest: Heart of Disruption (City of Dalaran)
B|50|11824|R|Blackrock Depths: Ok'thor the Breaker
A|50|6440|R|Zul'Farrak: Sergeant Bly
H|50|275043|R|Quest: Bloodmaster's Ring (Riverglades)
B|50|274615|K|The Drowned City: Primeval Elemental
B|50|20534|K|Quest: Trolls of a Feather
B|50|17719|M|Maraudon: Tinkerer Gizlock
A|50|270112|O|Quest: Saving Sharpbeak (The Hinterlands)
H|50|7685|O|Scarlet Monastery: Bloodmage Thalnos
B|50|11748|D|Blackrock Depths: Pyromancer Loregrain
B|55|18727|H|Stratholme: Magistrate Barthilas
A|55|7673|N|Quest: Restoring the Necklace (Uldaman)
H|55|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|55|11624|S|Blackrock Depths: High Interrogator Gerstahn
B|55|11623|B|Blackrock Depths: Houndmaster Grebmar
B|55|280057|C|Blackmaw Hold: Impaan the Imprisoner
B|55|11962|W|Quest: The Love Potion (Blackrock Depths)
B|55|18306|G|Dire Maul: Zevrim Thornhoof
B|55|11662|T|Blackrock Depths: Ok'thor the Breaker
A|55|279826|L|Quest: A Bit of Wet Work (Alcaz Prison)
H|55|279826|L|Quest: A Little Payback (Alcaz Prison)
B|55|11822|F|Blackrock Depths: Golem Lord Argelmach
B|55|18314|R|Dire Maul: Alzzin the Wildshaper
B|55|11824|R|Blackrock Depths: Ok'thor the Breaker
B|55|274615|K|The Drowned City: Primeval Elemental
B|55|18354|K|Dire Maul: Pimgib
B|55|11784|M|Blackrock Depths: Warder Stilgiss
B|55|18316|O|Dire Maul: Pusillin
B|55|18301|D|Dire Maul: Lethtendris
B|60|22267|H|Blackrock Spire: General Drakkisath
B|60|19426|N|Quest: 1200 Tickets - Orb of the Darkmoon
B|60|273942|S|Crafted: Tailoring
B|60|279269|B|Crafted: Tailoring
B|60|14153|C|Crafted: Tailoring
B|60|254123|W|Crafted: Tailoring
B|60|273941|G|Crafted: Tailoring
B|60|18405|T|Crafted: Tailoring
B|60|273940|L|Crafted: Tailoring
B|60|273943|F|Crafted: Tailoring
B|60|22339|R|Blackrock Spire: Lord Valthalak
B|60|275738|R|Quest: Return to Jereman (Mount Hyjal)
B|60|274615|K|The Drowned City: Primeval Elemental
B|60|18354|K|Dire Maul: Pimgib
B|60|22383|M|Crafted: Blacksmithing
B|60|22253|O|Blackrock Spire: General Drakkisath
B|60|279246|D|Crafted: Enchanting
]])

------------------------------------------------------------------------
-- Hexenmeister: Zerstörung
------------------------------------------------------------------------
Gear("WARLOCK", "destro",
    { "Einstieg", "Nachwirkung", "Feuersbrunst", "Höllenfeuer", "Bane of Havoc", "Verbrennen" },
    {
        { "Feuerbrand, Verderbnis, dann Zauberstab", "Wichtel ab 1, Leerwandler-Quest ab 10" },
        { "Bane 5/5, dann Aftermath 5/5", "Dämon aufs Ziel, Feuerbrand, Fluch, Schattenblitz" },
        { "Ab 25: Feuerbrand, Feuersbrunst, Schattenbrand", "Feuerbrand nur neu, wenn er verbraucht wurde" },
        { "Höllenfeuer ab 30 für Gruppen (trifft dich mit)", "Aderlass in Pausen, Teufelsjäger-Quest ab 30" },
        { "Ab 45 Bane of Havoc auf das zweite Ziel", "Zweites Ziel bei Gefahr fürchten" },
        { "Ab 54 verbraucht Feuersbrunst den Feuerbrand nicht mehr", "Verbrennen als Füller, mit 60 auf 14 / 4 / 33" },
    }, [[
A|5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
H|5|4958|B|Quest: Rite of Vision (Mulgore)
A|5|11189|C|Quest: Webwood Egg (Teldrassil)
H|5|4916|C|Quest: Sarkoth (Durotar)
A|5|11187|W|Quest: The Balance of Nature (Teldrassil)
H|5|6060|W|Quest: The Damned (Tirisfal Glades)
A|5|5606|G|Quest: Timberling Sprouts (Teldrassil)
H|5|12299|G|Quest: Proof of Demise (Tirisfal Glades)
A|5|277037|T|Crafted: Tailoring
H|5|4919|T|Quest: Sting of the Scorpid (Durotar)
B|5|263422|L|Quest: The Criminal Element (Zephras Isle)
B|5|2959|F|Vendor: Sheddle Glossgleam (City of Dalaran)
A|5|248008|M|Quest: Rare Books (Elwynn Forest)
A|5|263428|D|Quest: A Magical Affront (Zephras Isle)
H|5|11287|D|Crafted: Enchanting
A|10|281250|B|Quest: Teldrassil (Teldrassil)
H|10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
A|10|270000|C|Quest: WANTED: "Hogger" (Elwynn Forest)
H|10|263332|C|Quest: Unfortunate News (Zephras Isle)
B|10|263336|W|Quest: Breaking the Breaker (Zephras Isle)
B|10|273876|G|Quest: Desperate Times (Zephras Isle)
A|10|263402|T|Quest: Avenged Tenfold (Zephras Isle)
H|10|3442|T|Quest: A New Plague (Tirisfal Glades)
A|10|10549|L|Quest: Protecting the Herd (Dun Morogh)
H|10|281283|L|Quest: Hides for the Forsaken (Tirisfal Glades)
B|10|263406|F|Quest: Confront Lorthuna (Zephras Isle)
H|10|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|10|248008|M|Quest: Rare Books (Elwynn Forest)
H|10|281274|M|Quest: Stormy Potential (Durotar)
A|10|263428|D|Quest: A Magical Affront (Zephras Isle)
H|10|11287|D|Crafted: Enchanting
A|15|270227|N|The Hall of Thanes: Faldrim Anvilmar
A|15|286427|B|Quest: Exploring the Alliance (Stormwind City)
H|15|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
A|15|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|15|271206|C|Ruins of Lordaeron: The Baron
A|15|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|15|14148|W|Ragefire Chasm: Taragaman the Hungerer
A|15|280096|G|Quest: Important Heirlooms (The Hall of Thanes)
H|15|281315|G|Quest: Arugal's Folly (Silverpine Forest)
A|15|3344|T|Quest: Captain Sander's Hidden Treasure (Westfall)
H|15|10820|T|Quest: Mura Runetotem (The Barrens)
A|15|12295|L|Quest: Red Leather Bandanas (Westfall)
H|15|263307|L|Quest: Mercy Falls on Deaf Ears (Zephras Isle)
B|15|263406|F|Quest: Confront Lorthuna (Zephras Isle)
H|15|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|15|271095|M|The Hall of Thanes: Magmatus
H|15|15444|M|Quest: Hidden Enemies (Orgrimmar)
A|15|279898|O|Quest: Important Heirlooms (The Hall of Thanes)
A|15|279896|D|Quest: Old Ironforge Incursion (The Hall of Thanes)
H|15|5242|D|Quest: Arugal's Folly (Silverpine Forest)
B|20|253953|H|Crafted: Tailoring
A|20|270227|N|The Hall of Thanes: Faldrim Anvilmar
H|20|273457|N|Shadowfang Keep: Rethilgore
B|20|6461|S|Wailing Caverns: Mutanus the Devourer
A|20|6629|B|Wailing Caverns: Verdan the Everliving
H|20|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
A|20|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|20|271206|C|Ruins of Lordaeron: The Baron
A|20|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|20|251486|W|Quest: A Frightened Request (Ruins of Lordaeron)
B|20|5970|G|Wailing Caverns: Lord Serpentis
A|20|273089|T|Wailing Caverns: Lord Pythas
H|20|271210|T|Ruins of Lordaeron: Bjork
A|20|6659|L|Quest: Escape Through Stealth (Darkshore)
H|20|271207|L|Ruins of Lordaeron: The Abandoned
B|20|263406|F|Quest: Confront Lorthuna (Zephras Isle)
A|20|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|20|279867|R|Quest: Unending Torment (Undercity)
A|20|1156|R|The Deadmines: Gilnid
H|20|6463|R|Wailing Caverns: Mutanus the Devourer
A|20|273298|K|The Deadmines: Cookie
A|20|5201|M|The Deadmines: Captain Greenskin
H|20|6505|M|Quest: Leaders of the Fang (Wailing Caverns)
A|20|5198|D|The Deadmines: Cookie
H|20|8071|D|Quest: Deviate Eradication (Wailing Caverns)
B|25|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|25|270227|N|The Hall of Thanes: Faldrim Anvilmar
H|25|273457|N|Shadowfang Keep: Rethilgore
B|25|3748|S|Shadowfang Keep: Wolf Master Nandos
B|25|274149|B|Razorfen Kraul: Roogug
A|25|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|25|3461|C|Quest: Assault on Fenris Isle (Silverpine Forest)
A|25|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|25|251486|W|Quest: A Frightened Request (Ruins of Lordaeron)
B|25|5970|G|Wailing Caverns: Lord Serpentis
A|25|6392|T|Shadowfang Keep: Archmage Arugal
H|25|16975|T|Quest: Warsong Supplies (Ashenvale)
B|25|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|25|277218|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
H|25|6482|F|Quest: Elixir of Pain (Hillsbrad Foothills)
A|25|273806|R|The Stockade: Targorr the Dread
H|25|5313|R|Quest: Revenge of Gann (The Barrens)
A|25|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|25|6414|R|Quest: Arugal Must Die (Shadowfang Keep)
B|25|273643|K|Shadowfang Keep: Commander Springvale
B|25|274152|K|Razorfen Kraul: Roogug
B|25|15109|M|Quest: The Orb of Soran'ruk
B|25|7001|D|Quest: Blackfathom Villainy (Blackfathom Deeps)
A|30|3556|H|Quest: You Have Served Us Well (Stormwind City)
H|30|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|30|18442|N|Vendor: Officer Areyn (Stormwind City)
H|30|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|30|6685|S|Razorfen Kraul: Death Speaker Jargba
B|30|274149|B|Razorfen Kraul: Roogug
B|30|273044|C|City of Dalaran: Arcanic Enigma
A|30|9448|W|Gnomeregan: Electrocutioner 6000
H|30|271740|W|Quest: Open the Maw (Excavation Site: Wetlands)
A|30|273034|G|City of Dalaran: Arcane Anomaly
H|30|10654|G|Quest: Horde Presence (The Barrens)
A|30|6392|T|Shadowfang Keep: Archmage Arugal
H|30|16975|T|Quest: Warsong Supplies (Ashenvale)
B|30|6903|L|Blackfathom Deeps: Twilight Lord Kelris
B|30|273024|F|Excavation Site: Wetlands: Saltspine
B|30|273030|R|Excavation Site: Wetlands: Relic Guardian
B|30|6750|R|Quest: Willix the Importer (Razorfen Kraul)
B|30|273643|K|Shadowfang Keep: Commander Springvale
B|30|274152|K|Razorfen Kraul: Roogug
B|30|6691|M|Razorfen Kraul: Agathelos the Raging
B|30|273027|O|Excavation Site: Wetlands: Shadetooth
B|30|273043|D|City of Dalaran: Arcanic Enigma
A|35|9492|H|Gnomeregan: Mekgineer Thermaplugg
H|35|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|35|18442|N|Vendor: Officer Areyn (Stormwind City)
H|35|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|35|7684|S|Scarlet Monastery: Bloodmage Thalnos
B|35|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|35|273044|C|City of Dalaran: Arcanic Enigma
H|35|17043|C|Quest: An Unholy Alliance (Razorfen Downs)
A|35|9448|W|Gnomeregan: Electrocutioner 6000
H|35|271740|W|Quest: Open the Maw (Excavation Site: Wetlands)
A|35|273034|G|City of Dalaran: Arcane Anomaly
H|35|10654|G|Quest: Horde Presence (The Barrens)
A|35|6392|T|Shadowfang Keep: Archmage Arugal
H|35|16975|T|Quest: Warsong Supplies (Ashenvale)
B|35|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|35|273024|F|Excavation Site: Wetlands: Saltspine
H|35|279843|F|Quest: Heart of Disruption (City of Dalaran)
B|35|281635|R|Quest: Greater Friend of the Library
B|35|273030|R|Excavation Site: Wetlands: Relic Guardian
B|35|274615|K|The Drowned City: Primeval Elemental
B|35|273643|K|Shadowfang Keep: Commander Springvale
B|35|7714|M|Scarlet Monastery: Arcanist Doan
B|35|7685|O|Scarlet Monastery: Bloodmage Thalnos
A|35|273043|D|City of Dalaran: Arcanic Enigma
H|35|6806|D|Quest: Final Passage (Thousand Needles)
A|40|9492|H|Gnomeregan: Mekgineer Thermaplugg
H|40|7720|H|Scarlet Monastery: High Inquisitor Whitemane
B|40|7722|N|Scarlet Monastery: High Inquisitor Whitemane
B|40|7684|S|Scarlet Monastery: Bloodmage Thalnos
B|40|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|40|274941|C|Quest: Snargl's Snout (Riverglades)
H|40|270082|C|Quest: Trol'kalar (Arathi Highlands)
A|40|9448|W|Gnomeregan: Electrocutioner 6000
H|40|279883|W|Quest: The Saltseer Captain (The Drowned City)
A|40|273034|G|City of Dalaran: Arcane Anomaly
H|40|10654|G|Quest: Horde Presence (The Barrens)
B|40|10771|T|Razorfen Downs: Mordresh Fire Eye
A|40|279878|L|Quest: The Web of Magic (Alterac Mountains)
H|40|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|40|273024|F|Excavation Site: Wetlands: Saltspine
H|40|279843|F|Quest: Heart of Disruption (City of Dalaran)
B|40|281635|R|Quest: Greater Friend of the Library
A|40|270081|R|Quest: Bring the Light (Razorfen Downs)
H|40|270081|R|Quest: Bring the End (Razorfen Downs)
B|40|274615|K|The Drowned City: Primeval Elemental
B|40|273643|K|Shadowfang Keep: Commander Springvale
B|40|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
B|40|7685|O|Scarlet Monastery: Bloodmage Thalnos
B|40|274425|D|Uldaman: Obsidian Sentinel
B|45|270099|H|Quest: Divino-matic Rod (Zul'Farrak)
A|45|7673|N|Quest: Restoring the Necklace (Uldaman)
H|45|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|45|7684|S|Scarlet Monastery: Bloodmage Thalnos
B|45|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
B|45|17775|C|Quest: Twisted Evils (Maraudon)
A|45|9448|W|Gnomeregan: Electrocutioner 6000
H|45|11469|W|Quest: The Captain's Chest (Stranglethorn Vale)
A|45|275021|G|Quest: Dunston Checks Out (Riverglades)
H|45|270086|G|Quest: Overlord Mok'Morokk's Concern (Dustwallow Marsh)
B|45|17755|T|Maraudon: Lord Vyletongue
B|45|270090|L|Quest: Cracking Maury's Foot (Stranglethorn Vale)
B|45|20641|F|Quest: Southsea Shakedown (Tanaris)
B|45|6440|R|Zul'Farrak: Sergeant Bly
A|45|281635|R|Quest: Greater Friend of the Library
H|45|275043|R|Quest: Bloodmaster's Ring (Riverglades)
B|45|274615|K|The Drowned City: Primeval Elemental
B|45|274641|K|Zul'Farrak: Theka the Martyr
B|45|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
B|45|7685|O|Scarlet Monastery: Bloodmage Thalnos
B|45|274655|D|Zul'Farrak: Ruuzlu
B|50|270099|H|Quest: Divino-matic Rod (Zul'Farrak)
A|50|7673|N|Quest: Restoring the Necklace (Uldaman)
H|50|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|50|11624|S|Blackrock Depths: High Interrogator Gerstahn
B|50|11623|B|Blackrock Depths: Houndmaster Grebmar
B|50|20530|C|Quest: Trolls of a Feather
A|50|9448|W|Gnomeregan: Electrocutioner 6000
H|50|11469|W|Quest: The Captain's Chest (Stranglethorn Vale)
A|50|275021|G|Quest: Dunston Checks Out (Riverglades)
H|50|16738|G|Quest: The Dunemaul Compound (Tanaris)
B|50|11662|T|Blackrock Depths: Ok'thor the Breaker
B|50|270090|L|Quest: Cracking Maury's Foot (Stranglethorn Vale)
B|50|20641|F|Quest: Southsea Shakedown (Tanaris)
B|50|11824|R|Blackrock Depths: Ok'thor the Breaker
B|50|6440|R|Zul'Farrak: Sergeant Bly
B|50|274615|K|The Drowned City: Primeval Elemental
B|50|20534|K|Quest: Trolls of a Feather
B|50|17719|M|Maraudon: Tinkerer Gizlock
A|50|270112|O|Quest: Saving Sharpbeak (The Hinterlands)
H|50|7685|O|Scarlet Monastery: Bloodmage Thalnos
B|50|11748|D|Blackrock Depths: Pyromancer Loregrain
B|55|18727|H|Stratholme: Magistrate Barthilas
A|55|7673|N|Quest: Restoring the Necklace (Uldaman)
H|55|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|55|11624|S|Blackrock Depths: High Interrogator Gerstahn
B|55|11623|B|Blackrock Depths: Houndmaster Grebmar
B|55|280057|C|Blackmaw Hold: Impaan the Imprisoner
B|55|11962|W|Quest: The Love Potion (Blackrock Depths)
A|55|275021|G|Quest: Dunston Checks Out (Riverglades)
H|55|18306|G|Dire Maul: Zevrim Thornhoof
B|55|11662|T|Blackrock Depths: Ok'thor the Breaker
A|55|279826|L|Quest: A Bit of Wet Work (Alcaz Prison)
H|55|279826|L|Quest: A Little Payback (Alcaz Prison)
B|55|11822|F|Blackrock Depths: Golem Lord Argelmach
B|55|18314|R|Dire Maul: Alzzin the Wildshaper
B|55|11824|R|Blackrock Depths: Ok'thor the Breaker
B|55|274615|K|The Drowned City: Primeval Elemental
B|55|18354|K|Dire Maul: Pimgib
B|55|11784|M|Blackrock Depths: Warder Stilgiss
B|55|18316|O|Dire Maul: Pusillin
B|55|18301|D|Dire Maul: Lethtendris
B|60|22267|H|Blackrock Spire: General Drakkisath
B|60|19426|N|Quest: 1200 Tickets - Orb of the Darkmoon
B|60|273942|S|Crafted: Tailoring
B|60|15421|B|Quest: In Dreams (Western Plaguelands)
B|60|14153|C|Crafted: Tailoring
B|60|254123|W|Crafted: Tailoring
B|60|13253|G|Blackrock Spire: Quartermaster Zigris
B|60|18405|T|Crafted: Tailoring
B|60|273940|L|Crafted: Tailoring
B|60|273943|F|Crafted: Tailoring
B|60|22339|R|Blackrock Spire: Lord Valthalak
B|60|275738|R|Quest: Return to Jereman (Mount Hyjal)
B|60|274615|K|The Drowned City: Primeval Elemental
B|60|18354|K|Dire Maul: Pimgib
B|60|22383|M|Crafted: Blacksmithing
B|60|22253|O|Blackrock Spire: General Drakkisath
B|60|279246|D|Crafted: Enchanting
]])

------------------------------------------------------------------------
-- Priester: Disziplin-Heiler
------------------------------------------------------------------------
Gear("PRIEST", "disc_heal",
    { "Einstieg", "Zauberstab", "Heiliges Feuer", "Sühne", "Heiler", "Endspurt" },
    {
        { "Schattenwort: Schmerz ab 4, Machtwort: Schild ab 6", "Viel mit dem Zauberstab arbeiten" },
        { "Schild, Schattenwort: Schmerz, Gedankenschlag, Zauberstab", "Talente: Zauberstab, Willensentzug, Twin Disciplines" },
        { "Ab 20 mit Heiliges Feuer pullen", "Blitzheilung ab 20" },
        { "Ab 35 Sühne auf Abklingzeit (Schaden und Heilung)", "Schattenwort: Tod ab 32 als Finisher" },
        { "Ab 40 Heiler-Build 36 / 15 / 0 für Dungeons", "Große Heilung ab 40, solo ist Schatten schneller" },
        { "Göttlicher Furor ab 50", "Mit 60 auf 31 / 20 / 0 (Raid) oder 33 / 18 / 0 (Dungeon)" },
    }, [[
A|5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
H|5|4958|B|Quest: Rite of Vision (Mulgore)
A|5|16604|C|Quest: Garments of the Moon
H|5|16607|C|Quest: Garments of Darkness
A|5|11187|W|Quest: The Balance of Nature (Teldrassil)
H|5|6060|W|Quest: The Damned (Tirisfal Glades)
A|5|5606|G|Quest: Timberling Sprouts (Teldrassil)
H|5|12299|G|Quest: Proof of Demise (Tirisfal Glades)
A|5|277037|T|Crafted: Tailoring
H|5|4919|T|Quest: Sting of the Scorpid (Durotar)
B|5|263422|L|Quest: The Criminal Element (Zephras Isle)
B|5|2959|F|Vendor: Sheddle Glossgleam (City of Dalaran)
A|5|248008|M|Quest: Rare Books (Elwynn Forest)
A|5|263428|D|Quest: A Magical Affront (Zephras Isle)
H|5|11287|D|Crafted: Enchanting
A|10|281250|B|Quest: Teldrassil (Teldrassil)
H|10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
A|10|270000|C|Quest: WANTED: "Hogger" (Elwynn Forest)
H|10|263332|C|Quest: Unfortunate News (Zephras Isle)
B|10|263336|W|Quest: Breaking the Breaker (Zephras Isle)
B|10|273876|G|Quest: Desperate Times (Zephras Isle)
A|10|263402|T|Quest: Avenged Tenfold (Zephras Isle)
H|10|3442|T|Quest: A New Plague (Tirisfal Glades)
A|10|10549|L|Quest: Protecting the Herd (Dun Morogh)
H|10|281283|L|Quest: Hides for the Forsaken (Tirisfal Glades)
B|10|263406|F|Quest: Confront Lorthuna (Zephras Isle)
H|10|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|10|5587|M|Quest: Ursal the Mauler (Teldrassil)
H|10|281274|M|Quest: Stormy Potential (Durotar)
A|10|263428|D|Quest: A Magical Affront (Zephras Isle)
H|10|11287|D|Crafted: Enchanting
A|15|270227|N|The Hall of Thanes: Faldrim Anvilmar
A|15|271097|B|The Hall of Thanes: Faldrim Anvilmar
H|15|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
A|15|270261|C|The Hall of Thanes: Durgen Dirgehammer
H|15|14150|C|Ragefire Chasm: Jergosh the Invoker
A|15|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|15|14148|W|Ragefire Chasm: Taragaman the Hungerer
A|15|5337|G|Quest: Stolen Booty (The Barrens)
H|15|281315|G|Quest: Arugal's Folly (Silverpine Forest)
A|15|3344|T|Quest: Captain Sander's Hidden Treasure (Westfall)
H|15|10820|T|Quest: Mura Runetotem (The Barrens)
A|15|1832|L|Quest: In Defense of the King's Lands (Loch Modan)
H|15|15449|L|Quest: The Power to Destroy... (Ragefire Chasm)
B|15|263406|F|Quest: Confront Lorthuna (Zephras Isle)
H|15|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|15|271095|M|The Hall of Thanes: Magmatus
H|15|272996|M|Ragefire Chasm: Oggleflint
A|15|279898|O|Quest: Important Heirlooms (The Hall of Thanes)
A|15|279896|D|Quest: Old Ironforge Incursion (The Hall of Thanes)
H|15|5242|D|Quest: Arugal's Folly (Silverpine Forest)
B|20|253949|H|Crafted: Tailoring
A|20|270227|N|The Hall of Thanes: Faldrim Anvilmar
H|20|273457|N|Shadowfang Keep: Rethilgore
B|20|6461|S|Wailing Caverns: Mutanus the Devourer
A|20|271097|B|The Hall of Thanes: Faldrim Anvilmar
H|20|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
A|20|5202|C|The Deadmines: Edwin VanCleef
H|20|6226|C|Shadowfang Keep: Razorclaw the Butcher
A|20|271096|W|The Hall of Thanes: Faldrim Anvilmar
H|20|251486|W|Quest: A Frightened Request (Ruins of Lordaeron)
B|20|5970|G|Wailing Caverns: Lord Serpentis
A|20|11936|T|Quest: The Absent Minded Prospector (Darkshore)
H|20|271210|T|Ruins of Lordaeron: Bjork
A|20|273289|L|The Deadmines: Rhahk'Zor
H|20|271207|L|Ruins of Lordaeron: The Abandoned
A|20|6191|F|Quest: WANTED: Chok'sul (Loch Modan)
H|20|271214|F|Ruins of Lordaeron: Rath'mael
A|20|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|20|279867|R|Quest: Unending Torment (Undercity)
A|20|1156|R|The Deadmines: Gilnid
H|20|6463|R|Wailing Caverns: Mutanus the Devourer
A|20|273298|K|The Deadmines: Cookie
A|20|2042|M|Quest: The Defias Brotherhood (The Deadmines)
H|20|6631|M|Wailing Caverns: Verdan the Everliving
A|20|5198|D|The Deadmines: Cookie
H|20|8071|D|Quest: Deviate Eradication (Wailing Caverns)
B|25|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|25|270227|N|The Hall of Thanes: Faldrim Anvilmar
H|25|273457|N|Shadowfang Keep: Rethilgore
A|25|3748|S|Shadowfang Keep: Wolf Master Nandos
H|25|3324|S|Quest: Deathstalkers in Shadowfang (Shadowfang Keep)
B|25|6901|B|Blackfathom Deeps: Old Serra'kis
B|25|6324|C|Shadowfang Keep: Archmage Arugal
A|25|273808|W|The Stockade: Kam Deepfury
H|25|251486|W|Quest: A Frightened Request (Ruins of Lordaeron)
A|25|270029|G|Quest: Crime and Punishment (The Stockade)
H|25|270030|G|Quest: The Book of Ur (Shadowfang Keep)
B|25|6392|T|Shadowfang Keep: Archmage Arugal
A|25|273289|L|The Deadmines: Rhahk'Zor
H|25|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|25|6998|F|Quest: Twilight Falls (Blackfathom Deeps)
H|25|271214|F|Ruins of Lordaeron: Rath'mael
A|25|273806|R|The Stockade: Targorr the Dread
H|25|5313|R|Quest: Revenge of Gann (The Barrens)
A|25|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|25|281673|R|Quest: The Offering of Blood (Silverpine Forest)
B|25|274152|K|Razorfen Kraul: Roogug
B|25|273643|K|Shadowfang Keep: Commander Springvale
B|25|6318|M|Shadowfang Keep: Odo the Blindwatcher
B|25|7001|D|Quest: Blackfathom Villainy (Blackfathom Deeps)
B|30|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|30|281321|N|Quest: Gleaning Our Future (Wetlands)
H|30|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|30|6685|S|Razorfen Kraul: Death Speaker Jargba
A|30|273825|B|The Stockade: Bazil Thredd
H|30|6901|B|Blackfathom Deeps: Old Serra'kis
B|30|6682|C|Razorfen Kraul: Death Speaker Jargba
A|30|9448|W|Gnomeregan: Electrocutioner 6000
H|30|271740|W|Quest: Open the Maw (Excavation Site: Wetlands)
A|30|9609|G|Quest: Gyrodrillmatic Excavationators (Gnomeregan)
H|30|270030|G|Quest: The Book of Ur (Shadowfang Keep)
B|30|6392|T|Shadowfang Keep: Archmage Arugal
A|30|273289|L|The Deadmines: Rhahk'Zor
H|30|6903|L|Blackfathom Deeps: Twilight Lord Kelris
A|30|273024|F|Excavation Site: Wetlands: Saltspine
H|30|271214|F|Ruins of Lordaeron: Rath'mael
B|30|273031|R|City of Dalaran: Arcane Anomaly
A|30|9447|R|Gnomeregan: Electrocutioner 6000
H|30|6750|R|Quest: Willix the Importer (Razorfen Kraul)
B|30|274152|K|Razorfen Kraul: Roogug
B|30|273643|K|Shadowfang Keep: Commander Springvale
B|30|2816|M|Razorfen Kraul: Death Speaker Jargba
A|30|2943|O|Quest: Cleansing the Eye (Wetlands)
H|30|273027|O|Excavation Site: Wetlands: Shadetooth
B|30|273043|D|City of Dalaran: Arcanic Enigma
A|35|9492|H|Gnomeregan: Mekgineer Thermaplugg
H|35|273645|H|Shadowfang Keep: Odo the Blindwatcher
A|35|281321|N|Quest: Gleaning Our Future (Wetlands)
H|35|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|35|7712|S|Scarlet Monastery: Arcanist Doan
B|35|274613|B|The Drowned City: Var'Taka
A|35|9623|C|Quest: The Grand Betrayal (Gnomeregan)
H|35|9623|C|Quest: Rig Wars (Gnomeregan)
A|35|9448|W|Gnomeregan: Electrocutioner 6000
H|35|271740|W|Quest: Open the Maw (Excavation Site: Wetlands)
A|35|9609|G|Quest: Gyrodrillmatic Excavationators (Gnomeregan)
H|35|270030|G|Quest: The Book of Ur (Shadowfang Keep)
B|35|274605|T|The Drowned City: Captain Dreadrise
A|35|273289|L|The Deadmines: Rhahk'Zor
H|35|6903|L|Blackfathom Deeps: Twilight Lord Kelris
B|35|274294|F|Scarlet Monastery: Arcanist Doan
B|35|273031|R|City of Dalaran: Arcane Anomaly
A|35|9447|R|Gnomeregan: Electrocutioner 6000
H|35|279845|R|Quest: Opportunistic Education (City of Dalaran)
B|35|274615|K|The Drowned City: Primeval Elemental
B|35|274152|K|Razorfen Kraul: Roogug
B|35|2816|M|Razorfen Kraul: Death Speaker Jargba
B|35|273052|O|City of Dalaran: Shade of the Archmage
A|35|16789|D|Quest: Claim Rackmore's Treasure! (Desolace)
H|35|6806|D|Quest: Final Passage (Thousand Needles)
B|40|7720|H|Scarlet Monastery: High Inquisitor Whitemane
B|40|10769|N|Razorfen Downs: Mordresh Fire Eye
B|40|19507|S|Scarlet Monastery: High Inquisitor Fairbanks
B|40|274613|B|The Drowned City: Var'Taka
A|40|9623|C|Quest: The Grand Betrayal (Gnomeregan)
H|40|9623|C|Quest: Rig Wars (Gnomeregan)
A|40|9448|W|Gnomeregan: Electrocutioner 6000
H|40|4545|W|Quest: Foul Magics (Arathi Highlands)
A|40|270059|G|Quest: Agmond's Fate (Uldaman)
H|40|270030|G|Quest: The Book of Ur (Shadowfang Keep)
B|40|274605|T|The Drowned City: Captain Dreadrise
B|40|9407|L|Uldaman: Ironaya
B|40|274294|F|Scarlet Monastery: Arcanist Doan
B|40|286428|R|Krol'dok Stronghold: Bossman Toof
B|40|274295|R|Scarlet Monastery: Herod
B|40|274615|K|The Drowned City: Primeval Elemental
B|40|274152|K|Razorfen Kraul: Roogug
B|40|7721|M|Scarlet Monastery: High Inquisitor Whitemane
A|40|11262|O|Quest: In the Name of the Light (Scarlet Monastery)
H|40|6803|O|Quest: Into The Scarlet Monastery (Scarlet Monastery)
B|40|274425|D|Uldaman: Obsidian Sentinel
B|45|7720|H|Scarlet Monastery: High Inquisitor Whitemane
B|45|10769|N|Razorfen Downs: Mordresh Fire Eye
B|45|19507|S|Scarlet Monastery: High Inquisitor Fairbanks
B|45|274613|B|The Drowned City: Var'Taka
B|45|9415|C|Uldaman: Grimlok
A|45|9448|W|Gnomeregan: Electrocutioner 6000
H|45|11469|W|Quest: The Captain's Chest (Stranglethorn Vale)
A|45|275021|G|Quest: Dunston Checks Out (Riverglades)
H|45|270086|G|Quest: Overlord Mok'Morokk's Concern (Dustwallow Marsh)
B|45|274605|T|The Drowned City: Captain Dreadrise
B|45|9407|L|Uldaman: Ironaya
B|45|274294|F|Scarlet Monastery: Arcanist Doan
B|45|286428|R|Krol'dok Stronghold: Bossman Toof
B|45|274295|R|Scarlet Monastery: Herod
B|45|274615|K|The Drowned City: Primeval Elemental
B|45|274641|K|Zul'Farrak: Theka the Martyr
B|45|7721|M|Scarlet Monastery: High Inquisitor Whitemane
A|45|11262|O|Quest: In the Name of the Light (Scarlet Monastery)
H|45|6803|O|Quest: Into The Scarlet Monastery (Scarlet Monastery)
B|45|274655|D|Zul'Farrak: Ruuzlu
B|50|7720|H|Scarlet Monastery: High Inquisitor Whitemane
B|50|10769|N|Razorfen Downs: Mordresh Fire Eye
B|50|22234|S|Blackrock Depths: Lord Roccor
B|50|11623|B|Blackrock Depths: Houndmaster Grebmar
B|50|12462|C|The Temple of Atal'Hakkar: Shade of Hakkar
A|50|9448|W|Gnomeregan: Electrocutioner 6000
H|50|11469|W|Quest: The Captain's Chest (Stranglethorn Vale)
A|50|11634|G|Blackrock Depths: Hedrum the Creeper
H|50|19116|G|Quest: Separation Anxiety (The Hinterlands)
B|50|274605|T|The Drowned City: Captain Dreadrise
B|50|9407|L|Uldaman: Ironaya
B|50|17748|F|Maraudon: Razorlash
B|50|286428|R|Krol'dok Stronghold: Bossman Toof
B|50|274295|R|Scarlet Monastery: Herod
B|50|274615|K|The Drowned City: Primeval Elemental
B|50|276744|K|Alcaz Prison: Blazeroar
B|50|17710|M|Maraudon: Princess Theradras
A|50|11262|O|Quest: In the Name of the Light (Scarlet Monastery)
H|50|6803|O|Quest: Into The Scarlet Monastery (Scarlet Monastery)
B|50|276735|D|Alcaz Prison: Tidemistress Ca'zass
B|55|260212|H|Quest: Deadliest Catch (Azshara)
B|55|10769|N|Razorfen Downs: Mordresh Fire Eye
B|55|22234|S|Blackrock Depths: Lord Roccor
B|55|11623|B|Blackrock Depths: Houndmaster Grebmar
B|55|12462|C|The Temple of Atal'Hakkar: Shade of Hakkar
B|55|276884|W|Blackrock Depths: Verek
A|55|11634|G|Blackrock Depths: Hedrum the Creeper
H|55|19116|G|Quest: Separation Anxiety (The Hinterlands)
B|55|18327|T|Dire Maul: Alzzin the Wildshaper
B|55|11841|L|Blackrock Depths: Fineous Darkvire
B|55|11822|F|Blackrock Depths: Golem Lord Argelmach
B|55|286428|R|Krol'dok Stronghold: Bossman Toof
B|55|22257|R|Blackrock Depths: Gorosh the Dervish
B|55|274615|K|The Drowned City: Primeval Elemental
B|60|14140|H|Crafted: Tailoring
B|60|18723|N|Stratholme: Ramstein the Gorger
B|60|273926|S|Crafted: Tailoring
B|60|18510|B|Crafted: Leatherworking
B|60|14154|C|Crafted: Tailoring
B|60|254061|W|Crafted: Tailoring
B|60|18409|G|Crafted: Tailoring
B|60|19047|T|Crafted: Tailoring
B|60|273924|L|Crafted: Tailoring
B|60|275609|F|Crafted: Tailoring
B|60|16058|R|Quest: In Dreams (Western Plaguelands)
A|60|18395|R|Dire Maul: Prince Tortheldrin
H|60|18022|R|Quest: Ramstein (Stratholme)
B|60|18469|K|Quest: Holy Bologna: What the Light Won't Tell You (Dire Maul)
B|60|274615|K|The Drowned City: Primeval Elemental
B|60|22315|M|Dire Maul: Isalien
B|60|22319|O|Blackrock Spire: Mor Grayhoof
B|60|279246|D|Crafted: Enchanting
]])

------------------------------------------------------------------------
-- Krieger: Furor
------------------------------------------------------------------------
Gear("WARRIOR", "fury",
    { "Einstieg", "Grausamkeit", "Beidhändig", "Todeswunsch", "Blutdurst", "Endspurt" },
    {
        { "Furor ist früh schwach: bis 20 notfalls als Schutz leveln", "Sturmangriff und Verwunden ab 4" },
        { "Grausamkeit 5/5, dann Unbridled Wrath", "Kampfhaltung für Überwältigen und Verwunden" },
        { "Ab 20 zwei Waffen tragen", "Siegesrausch ab 20, Hinrichten ab 24" },
        { "Todeswunsch ab 30, Flurry ab 35", "Wirbelwind ab 36 für Gruppen (Berserkerhaltung)" },
        { "Ab 40 Blutdurst auf Abklingzeit", "Siegesrausch nach jedem Kill" },
        { "Mit 60 auf 17 / 34 / 0 umskillen", "Hinrichten unter 20 %, Heldenhafter Stoß ab 65 Wut" },
    }, [[
A|5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
H|5|4958|B|Quest: Rite of Vision (Mulgore)
A|5|263410|C|Quest: The Cirrusfly Queen (Zephras Isle)
H|5|4922|C|Quest: Burning Blade Medallion (Durotar)
A|5|6061|W|Quest: Timberling Sprouts (Teldrassil)
H|5|11849|W|Quest: Scavenging Deathknell (Tirisfal Glades)
A|5|2547|G|Quest: Dwarven Outfitters (Dun Morogh)
H|5|4910|G|Quest: The Hunt Begins (Mulgore)
A|5|2172|T|Quest: A New Threat (Dun Morogh)
H|5|3437|T|Quest: Proof of Demise (Tirisfal Glades)
B|5|263423|L|Quest: The Criminal Element (Zephras Isle)
A|5|5399|F|Quest: The Woodland Protector (Teldrassil)
H|5|257257|F|Quest: Aggressive Encroachment (Zephras Isle)
A|5|248006|M|Quest: Rare Books (Elwynn Forest)
H|5|1383|M|Quest: Rite of Strength (Mulgore)
A|5|248007|O|Quest: Rare Books (Elwynn Forest)
H|5|4925|O|Quest: Vile Familiars (Durotar)
A|5|276685|D|Quest: Rare Books (Elwynn Forest)
H|5|4362|D|Crafted: Engineering
A|10|281250|B|Quest: Teldrassil (Teldrassil)
H|10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
A|10|263401|C|Quest: Avenged Tenfold (Zephras Isle)
H|10|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
B|10|263338|W|Quest: Tower Defense (Zephras Isle)
B|10|263337|G|Quest: Breaking the Breaker (Zephras Isle)
B|10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
A|10|6084|L|Quest: WANTED: "Hogger" (Elwynn Forest)
H|10|257342|L|Quest: Desperate Times (Zephras Isle)
A|10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
H|10|281285|F|Quest: Hides for the Forsaken (Tirisfal Glades)
H|10|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|10|6979|M|Quest: Dead-tooth Jack
H|10|7326|M|Quest: Forged Steel
A|10|6981|O|Quest: Grey Iron Weapons
H|10|7327|O|Quest: Forged Steel
A|10|287059|D|Quest: Riverpaw Gnoll Bounty (Elwynn Forest)
H|10|277255|D|Quest: Leonid's Letter (Tirisfal Glades)
A|15|271097|B|The Hall of Thanes: Faldrim Anvilmar
H|15|14149|B|Ragefire Chasm: Taragaman the Hungerer
A|15|271098|C|The Hall of Thanes: Plunder
H|15|271205|C|Ruins of Lordaeron: The Baron
A|15|280095|W|Quest: The Restless Dead (The Hall of Thanes)
H|15|271202|W|Ruins of Lordaeron: Witherfang
A|15|270231|G|The Hall of Thanes: Magmatus
H|15|263337|G|Quest: Breaking the Breaker (Zephras Isle)
A|15|263405|T|Quest: Confront Lorthuna (Zephras Isle)
H|15|271201|T|Ruins of Lordaeron: Witherfang
A|15|1436|L|Quest: In Defense of the King's Lands (Loch Modan)
H|15|15451|L|Quest: The Power to Destroy... (Ragefire Chasm)
A|15|270229|F|The Hall of Thanes: Plunder
H|15|5320|F|Quest: Stolen Booty (The Barrens)
H|15|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|15|270256|M|The Hall of Thanes: Durgen Dirgehammer
H|15|15445|M|Quest: Hidden Enemies (Orgrimmar)
A|15|2089|O|Quest: Red Silk Bandanas (The Deadmines)
H|15|271204|O|Ruins of Lordaeron: The Baron
A|15|287059|D|Quest: Riverpaw Gnoll Bounty (Elwynn Forest)
H|15|277255|D|Quest: Leonid's Letter (Tirisfal Glades)
B|20|250528|H|Crafted: Blacksmithing
B|20|273088|N|Wailing Caverns: Lady Anacondra
B|20|5404|S|Wailing Caverns: Lady Anacondra
B|20|6449|B|Wailing Caverns: Skum
B|20|6627|C|Wailing Caverns: Mutanus the Devourer
A|20|270015|W|Quest: Underground Assault (The Deadmines)
H|20|270010|W|Quest: Earthen Arise (Stonetalon Mountains)
B|20|10413|G|Wailing Caverns: Druid of the Fang
B|20|6460|T|Wailing Caverns: Lord Cobrahn
A|20|6087|L|Quest: The Defias Brotherhood (The Deadmines)
H|20|10410|L|Wailing Caverns: Lord Cobrahn
A|20|270229|F|The Hall of Thanes: Plunder
H|20|271211|F|Ruins of Lordaeron: Viktor the Vile
A|20|284715|R|The Deadmines: Mr. Smite
H|20|5351|R|Quest: Hezrul Bloodmark (The Barrens)
A|20|1156|R|The Deadmines: Gilnid
H|20|3235|R|Quest: A Husband's Revenge (Silverpine Forest)
A|20|5191|M|The Deadmines: Edwin VanCleef
H|20|1292|M|Shadowfang Keep: Razorclaw the Butcher
A|20|1292|O|Shadowfang Keep: Razorclaw the Butcher
H|20|6633|O|Shadowfang Keep: Razorclaw the Butcher
A|20|285292|D|The Deadmines: Sneed's Shredder
H|20|5309|D|Quest: The Guns of Northwatch (The Barrens)
B|25|274155|H|Razorfen Kraul: Roogug
A|25|281290|N|Quest: Gleaming Crescent Necklace (Ashenvale)
H|25|273088|N|Wailing Caverns: Lady Anacondra
A|25|273804|S|The Stockade: Targorr the Dread
H|25|5404|S|Wailing Caverns: Lady Anacondra
B|25|6314|B|Shadowfang Keep: Wolf Master Nandos
B|25|6627|C|Wailing Caverns: Mutanus the Devourer
B|25|6902|W|Blackfathom Deeps: Old Serra'kis
A|25|6906|G|Blackfathom Deeps: Gelihast
H|25|16978|G|Quest: Warsong Supplies (Ashenvale)
B|25|6460|T|Wailing Caverns: Lord Cobrahn
A|25|6087|L|Quest: The Defias Brotherhood (The Deadmines)
H|25|273647|L|Shadowfang Keep: Wolf Master Nandos
A|25|277234|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
H|25|273646|F|Shadowfang Keep: Fenrus the Devourer
A|25|6321|R|Shadowfang Keep: Baron Silverlaine
H|25|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
A|25|284715|R|The Deadmines: Mr. Smite
H|25|6321|R|Shadowfang Keep: Baron Silverlaine
A|25|273809|M|The Stockade: Hamhock
H|25|6323|M|Shadowfang Keep: Baron Silverlaine
B|25|6220|O|Shadowfang Keep: Archmage Arugal
A|25|285292|D|The Deadmines: Sneed's Shredder
H|25|217315|D|Quest: Scramble (Stonetalon Mountains)
B|30|6686|H|Razorfen Kraul: Overlord Ramtusk
A|30|274068|N|Gnomeregan: Crowd Pummeler 9-60
H|30|273088|N|Wailing Caverns: Lady Anacondra
B|30|273047|S|City of Dalaran: Unstable Sentinel
A|30|281319|B|Quest: Gleaning Our Future (Wetlands)
H|30|273045|B|City of Dalaran: Arcanic Enigma
B|30|273035|C|City of Dalaran: Arcane Anomaly
B|30|6902|W|Blackfathom Deeps: Old Serra'kis
B|30|286992|G|City of Dalaran: Fragmented Sentry
B|30|273023|T|Excavation Site: Wetlands: Saltspine
B|30|273048|L|City of Dalaran: Unstable Sentinel
B|30|273042|F|City of Dalaran: Mana Devourer
A|30|2933|R|Quest: An Audience with the King (Stormwind City)
H|30|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
B|30|6321|R|Shadowfang Keep: Baron Silverlaine
B|30|6692|M|Razorfen Kraul: Charlga Razorflank
B|30|7683|O|Scarlet Monastery: Interrogator Vishas
B|30|273029|D|Excavation Site: Wetlands: Relic Guardian
B|35|6686|H|Razorfen Kraul: Overlord Ramtusk
B|35|273049|N|City of Dalaran: Shade of the Archmage
B|35|15698|S|Quest: Kodo Roundup (Desolace)
B|35|274612|B|The Drowned City: Primeval Elemental
B|35|273035|C|City of Dalaran: Arcane Anomaly
B|35|274599|W|The Drowned City: Zul'Alai
B|35|286992|G|City of Dalaran: Fragmented Sentry
B|35|273023|T|Excavation Site: Wetlands: Saltspine
A|35|9624|L|Quest: The Grand Betrayal (Gnomeregan)
H|35|9624|L|Quest: Rig Wars (Gnomeregan)
B|35|273042|F|City of Dalaran: Mana Devourer
B|35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
A|35|270053|R|Quest: The Legend of Stalvan (Duskwood)
H|35|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
B|35|274603|M|The Drowned City: Captain Dreadrise
B|35|274598|O|The Drowned City: Zul'Alai
B|35|274604|D|The Drowned City: Captain Dreadrise
B|40|277235|H|Quest: No Honor Among Thieves (Desolace)
A|40|17772|N|Quest: Shadowshard Fragments (Maraudon)
H|40|274955|N|Quest: Jom-jom's Escape (Riverglades)
B|40|250541|S|Crafted: Blacksmithing
B|40|274612|B|The Drowned City: Primeval Elemental
B|40|10775|C|Razorfen Downs: Tuten'kash
B|40|7938|G|Crafted: Blacksmithing
B|40|7926|L|Crafted: Blacksmithing
B|40|275003|F|Krol'dok Stronghold: War Handler Ashka
A|40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
H|40|18585|R|Quest: Service to the Horde (Dustwallow Marsh)
A|40|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
H|40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
B|40|274995|M|Krol'dok Stronghold: Slavecrusher Grox
A|40|10823|O|Quest: Bring the Light (Razorfen Downs)
H|40|10823|O|Quest: Bring the End (Razorfen Downs)
B|40|9400|D|Uldaman: Baelog
B|45|275006|H|Krol'dok Stronghold: Nar'gurk
A|45|281302|N|Quest: Whelps are the Worst! (Dustwallow Marsh)
H|45|4430|N|Quest: The Crown of Will (Hillsbrad Foothills)
B|45|9476|S|Zul'Farrak: Chief Ukorz Sandscalp
B|45|274612|B|The Drowned City: Primeval Elemental
B|45|10775|C|Razorfen Downs: Tuten'kash
A|45|18447|W|Vendor: Officer Areyn (Stormwind City)
H|45|18430|W|Vendor: Sergeant Ba'sha (Orgrimmar)
B|45|17770|G|Quest: Vyletongue Corruption (Maraudon)
B|45|12406|T|Crafted: Blacksmithing
B|45|250544|L|Crafted: Blacksmithing
B|45|9637|F|Quest: Deliver to MacKinley (Tanaris)
A|45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
H|45|275044|R|Quest: Bloodmaster's Ring (Riverglades)
A|45|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
H|45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
B|45|275009|K|Krol'dok Stronghold: Overlord Mugg
B|45|9478|M|Zul'Farrak: Chief Ukorz Sandscalp
B|45|17752|O|Maraudon: Lord Vyletongue
B|45|274643|D|Zul'Farrak: Nekrum Gutchewer
B|50|20521|H|Quest: Voodoo Feathers
B|50|276740|N|Alcaz Prison: Katerina the Cleaner
B|50|20517|S|Quest: Voodoo Feathers
B|50|11626|B|Blackrock Depths: High Interrogator Gerstahn
A|50|11195|C|Quest: Tremors of the Earth (Badlands)
H|50|11195|C|Quest: Broken Alliances (Badlands)
A|50|18447|W|Vendor: Officer Areyn (Stormwind City)
H|50|270105|W|Quest: Dark Heart (Feralas)
A|50|9656|G|Quest: Wandering Shay (Feralas)
H|50|19126|G|Quest: Curse These Fat Fingers (Searing Gorge)
B|50|10798|T|The Temple of Atal'Hakkar: Atal'alarion
A|50|10740|L|Quest: Rise, Obsidion! (Searing Gorge)
H|50|17711|L|Maraudon: Princess Theradras
B|50|9637|F|Quest: Deliver to MacKinley (Tanaris)
B|50|17713|R|Maraudon: Princess Theradras
A|50|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
H|50|11862|R|Quest: Bone-Bladed Weapons (Orgrimmar)
A|50|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
H|50|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|50|275009|K|Krol'dok Stronghold: Overlord Mugg
B|50|10805|M|The Temple of Atal'Hakkar: Ogom the Wretched
B|50|276738|O|Alcaz Prison: Katerina the Cleaner
B|50|11628|D|Blackrock Depths: Houndmaster Grebmar
B|55|20521|H|Quest: Voodoo Feathers
B|55|276740|N|Alcaz Prison: Katerina the Cleaner
B|55|16729|S|Blackrock Spire: The Beast
B|55|11626|B|Blackrock Depths: High Interrogator Gerstahn
A|55|11195|C|Quest: Tremors of the Earth (Badlands)
H|55|11195|C|Quest: Broken Alliances (Badlands)
B|55|280061|W|Blackmaw Hold: Bonesnout the Unbroken
B|55|11745|G|Blackrock Depths: Phalanx
B|55|260184|T|Quest: Blackmaw Counter-Offensive (Azshara)
B|55|21316|L|Quest: Deadwood of the North (Blackmaw Hold)
B|55|9637|F|Quest: Deliver to MacKinley (Tanaris)
B|55|17713|R|Maraudon: Princess Theradras
B|55|18314|R|Dire Maul: Alzzin the Wildshaper
A|55|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
H|55|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|55|280060|K|Blackmaw Hold: Bonesnout the Unbroken
B|55|10847|M|The Temple of Atal'Hakkar: Shade of Eranikus
B|55|18310|O|Dire Maul: Alzzin the Wildshaper
B|55|18323|D|Dire Maul: Zevrim Thornhoof
B|60|12640|H|Crafted: Blacksmithing
B|60|22150|N|Quest: Falrin's Vendetta (Dire Maul)
B|60|12927|S|Blackrock Spire: Pyroguard Emberseer
B|60|13340|B|Stratholme: Baron Rivendare
B|60|252483|C|Crafted: Leatherworking
B|60|12936|W|Blackrock Spire: Warchief Rend Blackhand
A|60|13963|G|Quest: Maxwell's Mission (Blackrock Spire)
H|60|13963|G|Quest: Warlord's Command (Blackrock Spire)
B|60|13142|T|Blackrock Spire: General Drakkisath
B|60|22385|L|Crafted: Blacksmithing
B|60|273947|F|Crafted: Blacksmithing
B|60|17713|R|Maraudon: Princess Theradras
B|60|280015|R|The Shaper's Terrace: Venomridge
B|60|13213|K|Blackrock Spire: Mother Smolderweb
A|60|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
H|60|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|60|22384|M|Crafted: Blacksmithing
B|60|279259|O|Crafted: Blacksmithing
B|60|18323|D|Dire Maul: Zevrim Thornhoof
]])

------------------------------------------------------------------------
-- Krieger: Waffen
------------------------------------------------------------------------
Gear("WARRIOR", "arms",
    { "Einstieg", "Überwältigen", "Tiefe Wunden", "Weitreichende Stöße", "Tödlicher Stoß", "Endspurt" },
    {
        { "Waffen ist solo langsam: bis 35-40 notfalls als Schutz", "Mit Sturmangriff eröffnen, Schlachtruf halten" },
        { "Verbessertes Verwunden, dann Verbessertes Überwältigen", "In Kampfhaltung bleiben, ein bis zwei Gegner ziehen" },
        { "Zweihandwaffe tragen, Tiefe Wunden ab 21", "Verwunden, Überwältigen, Heldenhafter Stoß erst ab 40 Wut" },
        { "Ab 30 Weitreichende Stöße: zwei Gegner lohnen sich", "Vor Doppel-Pulls Wut sammeln (60 für beide Fähigkeiten)" },
        { "Ab 40 Tödlicher Stoß auf Abklingzeit", "Gruppen: Verwunden, Weitreichende Stöße, Tödlicher Stoß" },
        { "Mit 60 auf 32 / 17 / 2 umskillen", "Trefferwertung bis 8 %, Hinrichten unter 20 %" },
    }, [[
A|5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
H|5|4958|B|Quest: Rite of Vision (Mulgore)
A|5|263410|C|Quest: The Cirrusfly Queen (Zephras Isle)
H|5|4922|C|Quest: Burning Blade Medallion (Durotar)
A|5|6061|W|Quest: Timberling Sprouts (Teldrassil)
H|5|11849|W|Quest: Scavenging Deathknell (Tirisfal Glades)
A|5|2547|G|Quest: Dwarven Outfitters (Dun Morogh)
H|5|4910|G|Quest: The Hunt Begins (Mulgore)
A|5|2172|T|Quest: A New Threat (Dun Morogh)
H|5|3437|T|Quest: Proof of Demise (Tirisfal Glades)
B|5|263423|L|Quest: The Criminal Element (Zephras Isle)
A|5|5399|F|Quest: The Woodland Protector (Teldrassil)
H|5|257257|F|Quest: Aggressive Encroachment (Zephras Isle)
A|5|248005|M|Quest: Rare Books (Elwynn Forest)
H|5|5777|M|Quest: Rite of Strength (Mulgore)
A|5|276685|D|Quest: Rare Books (Elwynn Forest)
H|5|4362|D|Crafted: Engineering
A|10|281250|B|Quest: Teldrassil (Teldrassil)
H|10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
A|10|263401|C|Quest: Avenged Tenfold (Zephras Isle)
H|10|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
B|10|263338|W|Quest: Tower Defense (Zephras Isle)
B|10|263337|G|Quest: Breaking the Breaker (Zephras Isle)
B|10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
A|10|6084|L|Quest: WANTED: "Hogger" (Elwynn Forest)
H|10|257342|L|Quest: Desperate Times (Zephras Isle)
A|10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
H|10|281285|F|Quest: Hides for the Forsaken (Tirisfal Glades)
H|10|281268|R|Quest: Forgotten Loa Idols (Durotar)
B|10|263407|M|Quest: Confront Lorthuna (Zephras Isle)
A|10|287059|D|Quest: Riverpaw Gnoll Bounty (Elwynn Forest)
H|10|277255|D|Quest: Leonid's Letter (Tirisfal Glades)
A|15|271097|B|The Hall of Thanes: Faldrim Anvilmar
H|15|14149|B|Ragefire Chasm: Taragaman the Hungerer
A|15|271098|C|The Hall of Thanes: Plunder
H|15|271205|C|Ruins of Lordaeron: The Baron
A|15|280095|W|Quest: The Restless Dead (The Hall of Thanes)
H|15|271202|W|Ruins of Lordaeron: Witherfang
A|15|270231|G|The Hall of Thanes: Magmatus
H|15|263337|G|Quest: Breaking the Breaker (Zephras Isle)
A|15|263405|T|Quest: Confront Lorthuna (Zephras Isle)
H|15|271201|T|Ruins of Lordaeron: Witherfang
A|15|1436|L|Quest: In Defense of the King's Lands (Loch Modan)
H|15|15451|L|Quest: The Power to Destroy... (Ragefire Chasm)
A|15|270229|F|The Hall of Thanes: Plunder
H|15|5320|F|Quest: Stolen Booty (The Barrens)
H|15|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|15|279895|M|Quest: Old Ironforge Incursion (The Hall of Thanes)
H|15|271203|M|Ruins of Lordaeron: Witherfang
A|15|287059|D|Quest: Riverpaw Gnoll Bounty (Elwynn Forest)
H|15|277255|D|Quest: Leonid's Letter (Tirisfal Glades)
B|20|250528|H|Crafted: Blacksmithing
B|20|273088|N|Wailing Caverns: Lady Anacondra
B|20|5404|S|Wailing Caverns: Lady Anacondra
B|20|6449|B|Wailing Caverns: Skum
B|20|6627|C|Wailing Caverns: Mutanus the Devourer
A|20|270015|W|Quest: Underground Assault (The Deadmines)
H|20|270010|W|Quest: Earthen Arise (Stonetalon Mountains)
B|20|10413|G|Wailing Caverns: Druid of the Fang
B|20|6460|T|Wailing Caverns: Lord Cobrahn
A|20|6087|L|Quest: The Defias Brotherhood (The Deadmines)
H|20|10410|L|Wailing Caverns: Lord Cobrahn
A|20|270229|F|The Hall of Thanes: Plunder
H|20|271211|F|Ruins of Lordaeron: Viktor the Vile
A|20|284715|R|The Deadmines: Mr. Smite
H|20|5351|R|Quest: Hezrul Bloodmark (The Barrens)
A|20|1156|R|The Deadmines: Gilnid
H|20|3235|R|Quest: A Husband's Revenge (Silverpine Forest)
A|20|7230|M|The Deadmines: Mr. Smite
H|20|270018|M|Quest: Leaders of the Fang (Wailing Caverns)
A|20|285292|D|The Deadmines: Sneed's Shredder
H|20|5309|D|Quest: The Guns of Northwatch (The Barrens)
B|25|274155|H|Razorfen Kraul: Roogug
A|25|281290|N|Quest: Gleaming Crescent Necklace (Ashenvale)
H|25|273088|N|Wailing Caverns: Lady Anacondra
A|25|273804|S|The Stockade: Targorr the Dread
H|25|5404|S|Wailing Caverns: Lady Anacondra
B|25|6314|B|Shadowfang Keep: Wolf Master Nandos
B|25|6627|C|Wailing Caverns: Mutanus the Devourer
B|25|6902|W|Blackfathom Deeps: Old Serra'kis
A|25|6906|G|Blackfathom Deeps: Gelihast
H|25|16978|G|Quest: Warsong Supplies (Ashenvale)
B|25|6460|T|Wailing Caverns: Lord Cobrahn
A|25|6087|L|Quest: The Defias Brotherhood (The Deadmines)
H|25|273647|L|Shadowfang Keep: Wolf Master Nandos
A|25|277234|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
H|25|273646|F|Shadowfang Keep: Fenrus the Devourer
A|25|6321|R|Shadowfang Keep: Baron Silverlaine
H|25|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
A|25|284715|R|The Deadmines: Mr. Smite
H|25|6321|R|Shadowfang Keep: Baron Silverlaine
A|25|273817|M|The Stockade: Dextren Ward
H|25|6905|M|Blackfathom Deeps: Gelihast
A|25|285292|D|The Deadmines: Sneed's Shredder
H|25|217315|D|Quest: Scramble (Stonetalon Mountains)
B|30|6686|H|Razorfen Kraul: Overlord Ramtusk
A|30|274068|N|Gnomeregan: Crowd Pummeler 9-60
H|30|273088|N|Wailing Caverns: Lady Anacondra
B|30|273047|S|City of Dalaran: Unstable Sentinel
A|30|281319|B|Quest: Gleaning Our Future (Wetlands)
H|30|273045|B|City of Dalaran: Arcanic Enigma
B|30|273035|C|City of Dalaran: Arcane Anomaly
B|30|6902|W|Blackfathom Deeps: Old Serra'kis
B|30|286992|G|City of Dalaran: Fragmented Sentry
B|30|273023|T|Excavation Site: Wetlands: Saltspine
B|30|273048|L|City of Dalaran: Unstable Sentinel
B|30|273042|F|City of Dalaran: Mana Devourer
A|30|2933|R|Quest: An Audience with the King (Stormwind City)
H|30|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
B|30|6321|R|Shadowfang Keep: Baron Silverlaine
B|30|6687|M|Razorfen Kraul: Overlord Ramtusk
B|30|273029|D|Excavation Site: Wetlands: Relic Guardian
B|35|6686|H|Razorfen Kraul: Overlord Ramtusk
B|35|273049|N|City of Dalaran: Shade of the Archmage
B|35|15698|S|Quest: Kodo Roundup (Desolace)
B|35|274612|B|The Drowned City: Primeval Elemental
B|35|273035|C|City of Dalaran: Arcane Anomaly
B|35|274599|W|The Drowned City: Zul'Alai
B|35|286992|G|City of Dalaran: Fragmented Sentry
B|35|273023|T|Excavation Site: Wetlands: Saltspine
A|35|9624|L|Quest: The Grand Betrayal (Gnomeregan)
H|35|9624|L|Quest: Rig Wars (Gnomeregan)
B|35|273042|F|City of Dalaran: Mana Devourer
B|35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
A|35|270053|R|Quest: The Legend of Stalvan (Duskwood)
H|35|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
B|35|274601|M|The Drowned City: Var'Taka
B|35|274604|D|The Drowned City: Captain Dreadrise
B|40|277235|H|Quest: No Honor Among Thieves (Desolace)
A|40|17772|N|Quest: Shadowshard Fragments (Maraudon)
H|40|274955|N|Quest: Jom-jom's Escape (Riverglades)
B|40|250541|S|Crafted: Blacksmithing
B|40|274612|B|The Drowned City: Primeval Elemental
B|40|10775|C|Razorfen Downs: Tuten'kash
B|40|7938|G|Crafted: Blacksmithing
B|40|7926|L|Crafted: Blacksmithing
B|40|275003|F|Krol'dok Stronghold: War Handler Ashka
A|40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
H|40|18585|R|Quest: Service to the Horde (Dustwallow Marsh)
A|40|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
H|40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
B|40|275001|M|Krol'dok Stronghold: War Handler Ashka
B|40|9400|D|Uldaman: Baelog
B|45|275006|H|Krol'dok Stronghold: Nar'gurk
A|45|281302|N|Quest: Whelps are the Worst! (Dustwallow Marsh)
H|45|4430|N|Quest: The Crown of Will (Hillsbrad Foothills)
B|45|9476|S|Zul'Farrak: Chief Ukorz Sandscalp
B|45|274612|B|The Drowned City: Primeval Elemental
B|45|10775|C|Razorfen Downs: Tuten'kash
A|45|18447|W|Vendor: Officer Areyn (Stormwind City)
H|45|18430|W|Vendor: Sergeant Ba'sha (Orgrimmar)
B|45|17770|G|Quest: Vyletongue Corruption (Maraudon)
B|45|12406|T|Crafted: Blacksmithing
B|45|250544|L|Crafted: Blacksmithing
B|45|9637|F|Quest: Deliver to MacKinley (Tanaris)
A|45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
H|45|275044|R|Quest: Bloodmaster's Ring (Riverglades)
A|45|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
H|45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
B|45|275009|K|Krol'dok Stronghold: Overlord Mugg
B|45|9413|M|Uldaman: Archaedas
B|45|274643|D|Zul'Farrak: Nekrum Gutchewer
B|50|20521|H|Quest: Voodoo Feathers
B|50|276740|N|Alcaz Prison: Katerina the Cleaner
B|50|20517|S|Quest: Voodoo Feathers
B|50|11626|B|Blackrock Depths: High Interrogator Gerstahn
A|50|11195|C|Quest: Tremors of the Earth (Badlands)
H|50|11195|C|Quest: Broken Alliances (Badlands)
A|50|18447|W|Vendor: Officer Areyn (Stormwind City)
H|50|270105|W|Quest: Dark Heart (Feralas)
A|50|9656|G|Quest: Wandering Shay (Feralas)
H|50|19126|G|Quest: Curse These Fat Fingers (Searing Gorge)
B|50|10798|T|The Temple of Atal'Hakkar: Atal'alarion
A|50|10740|L|Quest: Rise, Obsidion! (Searing Gorge)
H|50|17711|L|Maraudon: Princess Theradras
B|50|9637|F|Quest: Deliver to MacKinley (Tanaris)
B|50|17713|R|Maraudon: Princess Theradras
A|50|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
H|50|11862|R|Quest: Bone-Bladed Weapons (Orgrimmar)
A|50|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
H|50|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|50|275009|K|Krol'dok Stronghold: Overlord Mugg
B|50|276732|M|Alcaz Prison: Overseer Wrex
B|50|11628|D|Blackrock Depths: Houndmaster Grebmar
B|55|20521|H|Quest: Voodoo Feathers
B|55|276740|N|Alcaz Prison: Katerina the Cleaner
B|55|16729|S|Blackrock Spire: The Beast
B|55|11626|B|Blackrock Depths: High Interrogator Gerstahn
A|55|11195|C|Quest: Tremors of the Earth (Badlands)
H|55|11195|C|Quest: Broken Alliances (Badlands)
B|55|280061|W|Blackmaw Hold: Bonesnout the Unbroken
B|55|11745|G|Blackrock Depths: Phalanx
B|55|260184|T|Quest: Blackmaw Counter-Offensive (Azshara)
B|55|21316|L|Quest: Deadwood of the North (Blackmaw Hold)
B|55|9637|F|Quest: Deliver to MacKinley (Tanaris)
B|55|17713|R|Maraudon: Princess Theradras
B|55|18314|R|Dire Maul: Alzzin the Wildshaper
A|55|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
H|55|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|55|280060|K|Blackmaw Hold: Bonesnout the Unbroken
B|55|280056|M|Blackmaw Hold: Impaan the Imprisoner
B|55|18323|D|Dire Maul: Zevrim Thornhoof
B|60|12640|H|Crafted: Blacksmithing
B|60|22150|N|Quest: Falrin's Vendetta (Dire Maul)
B|60|12927|S|Blackrock Spire: Pyroguard Emberseer
B|60|13340|B|Stratholme: Baron Rivendare
B|60|252483|C|Crafted: Leatherworking
B|60|12936|W|Blackrock Spire: Warchief Rend Blackhand
A|60|13963|G|Quest: Maxwell's Mission (Blackrock Spire)
H|60|13963|G|Quest: Warlord's Command (Blackrock Spire)
B|60|13142|T|Blackrock Spire: General Drakkisath
B|60|22385|L|Crafted: Blacksmithing
B|60|273947|F|Crafted: Blacksmithing
B|60|17713|R|Maraudon: Princess Theradras
B|60|280015|R|The Shaper's Terrace: Venomridge
B|60|13213|K|Blackrock Spire: Mother Smolderweb
A|60|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
H|60|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|60|279260|M|Crafted: Blacksmithing
B|60|18323|D|Dire Maul: Zevrim Thornhoof
]])

------------------------------------------------------------------------
-- Paladin: Schutz
------------------------------------------------------------------------
Gear("PALADIN", "prot",
    { "Einstieg", "Zorn der Gerechtigkeit", "Weihe", "Bollwerk", "Heiliger Schild", "Endspurt" },
    {
        { "Richturteil ab 4, Holy Strike ab 6", "Viel mit Schild und Einhandwaffe questen" },
        { "Vor dem Pull: Zorn der Gerechtigkeit, Aura, Seal of Fury", "Siegel richten zum Spotten, Holy Strike auf Abklingzeit" },
        { "Ab 20 Weihe, bevor die Gruppe ankommt", "Exorzismus gegen Untote und Dämonen" },
        { "Templar's Bulwark ab 32 für große Gruppen", "Kein Unterbrecher: bei Zauberern vorsichtig ziehen" },
        { "Heiliger Schild ab 40, Hammer des Zorns ab 44", "Reckoning für Extraangriffe" },
        { "Heiliger Zorn ab 50 gegen Untote und Dämonen", "Mit 60 auf 0 / 35 / 16 (Raid) oder 0 / 32 / 19 (Dungeon)" },
    }, [[
A|5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
H|5|4958|B|Quest: Rite of Vision (Mulgore)
A|5|263410|C|Quest: The Cirrusfly Queen (Zephras Isle)
H|5|4922|C|Quest: Burning Blade Medallion (Durotar)
A|5|6061|W|Quest: Timberling Sprouts (Teldrassil)
H|5|11849|W|Quest: Scavenging Deathknell (Tirisfal Glades)
A|5|2547|G|Quest: Dwarven Outfitters (Dun Morogh)
H|5|4910|G|Quest: The Hunt Begins (Mulgore)
A|5|2172|T|Quest: A New Threat (Dun Morogh)
H|5|3437|T|Quest: Proof of Demise (Tirisfal Glades)
B|5|263423|L|Quest: The Criminal Element (Zephras Isle)
A|5|5399|F|Quest: The Woodland Protector (Teldrassil)
H|5|257257|F|Quest: Aggressive Encroachment (Zephras Isle)
A|5|248006|M|Quest: Rare Books (Elwynn Forest)
H|5|1383|M|Quest: Rite of Strength (Mulgore)
A|5|6176|O|Quest: The Stolen Journal (Dun Morogh)
H|5|4911|O|Quest: Attack on Camp Narache (Mulgore)
A|10|281250|B|Quest: Teldrassil (Teldrassil)
H|10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
B|10|263333|C|Quest: Unfortunate News (Zephras Isle)
B|10|263338|W|Quest: Tower Defense (Zephras Isle)
B|10|263337|G|Quest: Breaking the Breaker (Zephras Isle)
A|10|263335|T|Quest: Breaking the Breaker (Zephras Isle)
H|10|286731|T|Quest: Threat from Below (Durotar)
B|10|263340|L|Quest: Tower Defense (Zephras Isle)
A|10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
H|10|281285|F|Quest: Hides for the Forsaken (Tirisfal Glades)
H|10|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|10|1009|M|Quest: A Pilot's Revenge (Dun Morogh)
H|10|246164|M|Quest: Murlocs at the Gates
A|10|5593|O|Quest: Mist (Teldrassil)
H|10|246265|O|Quest: Making Repairs
A|15|279899|B|Quest: An Ancient Grudge (The Hall of Thanes)
H|15|273005|B|Ragefire Chasm: Bazzalan
A|15|271098|C|The Hall of Thanes: Plunder
H|15|263333|C|Quest: Unfortunate News (Zephras Isle)
A|15|280095|W|Quest: The Restless Dead (The Hall of Thanes)
H|15|271202|W|Ruins of Lordaeron: Witherfang
A|15|15405|G|Quest: Fruit of the Sea (Darkshore)
H|15|263337|G|Quest: Breaking the Breaker (Zephras Isle)
A|15|270230|T|The Hall of Thanes: Magmatus
H|15|271201|T|Ruins of Lordaeron: Witherfang
A|15|270260|L|The Hall of Thanes: Durgen Dirgehammer
H|15|6480|L|Quest: Deviate Hides (Wailing Caverns)
A|15|15406|F|Quest: Fruit of the Sea (Darkshore)
H|15|5320|F|Quest: Stolen Booty (The Barrens)
H|15|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|15|270256|M|The Hall of Thanes: Durgen Dirgehammer
H|15|15445|M|Quest: Hidden Enemies (Orgrimmar)
A|15|6187|O|Quest: In Defense of the King's Lands (Loch Modan)
H|15|5325|O|Quest: Samophlange (The Barrens)
B|20|250532|H|Crafted: Blacksmithing
A|20|279870|N|Quest: Remember That I Love You (Duskwood)
H|20|277204|N|Quest: Friend of the Library
A|20|6189|S|Quest: WANTED: Chok'sul (Loch Modan)
H|20|276720|S|Quest: WANTED: Syndicate Personnel (Hillsbrad Foothills)
B|20|6629|B|Wailing Caverns: Verdan the Everliving
A|20|10399|C|The Deadmines: Edwin VanCleef
H|20|6627|C|Wailing Caverns: Mutanus the Devourer
A|20|273293|W|The Deadmines: Sneed
H|20|279875|W|Quest: Light's Justice (Ruins of Lordaeron)
A|20|6481|G|Quest: Deviate Eradication (Wailing Caverns)
H|20|5299|G|Quest: Cry of the Thunderhawk (The Barrens)
A|20|270230|T|The Hall of Thanes: Magmatus
H|20|271201|T|Ruins of Lordaeron: Witherfang
A|20|6087|L|Quest: The Defias Brotherhood (The Deadmines)
H|20|10410|L|Wailing Caverns: Lord Cobrahn
B|20|6459|F|Wailing Caverns: Lord Serpentis
A|20|284715|R|The Deadmines: Mr. Smite
H|20|3235|R|Quest: A Husband's Revenge (Silverpine Forest)
A|20|279867|R|Quest: Abominable Creatures (Ruins of Lordaeron)
H|20|279867|R|Quest: Unending Torment (Undercity)
A|20|273297|M|The Deadmines: Gilnid
H|20|6504|M|Quest: Leaders of the Fang (Wailing Caverns)
B|20|13245|O|Wailing Caverns: Kresh
B|25|274155|H|Razorfen Kraul: Roogug
A|25|279870|N|Quest: Remember That I Love You (Duskwood)
H|25|277204|N|Quest: Friend of the Library
A|25|6189|S|Quest: WANTED: Chok'sul (Loch Modan)
H|25|270024|S|Quest: Deathstalkers in Shadowfang (Shadowfang Keep)
B|25|6340|B|Shadowfang Keep: Fenrus the Devourer
A|25|10399|C|The Deadmines: Edwin VanCleef
H|25|6627|C|Wailing Caverns: Mutanus the Devourer
B|25|3230|W|Shadowfang Keep: Fenrus the Devourer
A|25|273810|G|The Stockade: Hamhock
H|25|6906|G|Blackfathom Deeps: Gelihast
B|25|6911|T|Blackfathom Deeps: Aku'mai
B|25|270031|L|Quest: Blackfathom Villainy (Blackfathom Deeps)
B|25|273842|F|Blackfathom Deeps: Lorgus Jett
A|25|273806|R|The Stockade: Targorr the Dread
H|25|6414|R|Quest: Arugal Must Die (Shadowfang Keep)
A|25|284715|R|The Deadmines: Mr. Smite
H|25|273839|R|Blackfathom Deeps: Ghamoo-ra
B|25|273637|M|Shadowfang Keep: Baron Silverlaine
B|25|7002|O|Quest: Blackfathom Villainy (Blackfathom Deeps)
B|30|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
A|30|18442|N|Vendor: Officer Areyn (Stormwind City)
H|30|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|30|273028|S|Excavation Site: Wetlands: Relic Guardian
A|30|18440|B|Vendor: Officer Areyn (Stormwind City)
H|30|18427|B|Vendor: Sergeant Ba'sha (Orgrimmar)
B|30|273035|C|City of Dalaran: Arcane Anomaly
B|30|3230|W|Shadowfang Keep: Fenrus the Devourer
A|30|273810|G|The Stockade: Hamhock
H|30|6784|G|Quest: Centaur Bounty (Desolace)
B|30|6911|T|Blackfathom Deeps: Aku'mai
B|30|274161|L|Razorfen Kraul: Overlord Ramtusk
A|30|9450|F|Gnomeregan: Crowd Pummeler 9-60
H|30|273025|F|Excavation Site: Wetlands: Shadetooth
A|30|281320|R|Quest: Gleaning Our Future (Wetlands)
H|30|6414|R|Quest: Arugal Must Die (Shadowfang Keep)
A|30|273806|R|The Stockade: Targorr the Dread
H|30|274078|R|Quest: Willix the Importer (Razorfen Kraul)
A|30|273827|M|The Stockade: Bazil Thredd
H|30|6692|M|Razorfen Kraul: Charlga Razorflank
B|30|6694|O|Razorfen Kraul: Charlga Razorflank
B|35|274291|H|Scarlet Monastery: Bloodmage Thalnos
A|35|18442|N|Vendor: Officer Areyn (Stormwind City)
H|35|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
B|35|273028|S|Excavation Site: Wetlands: Relic Guardian
A|35|18440|B|Vendor: Officer Areyn (Stormwind City)
H|35|18427|B|Vendor: Sergeant Ba'sha (Orgrimmar)
B|35|273035|C|City of Dalaran: Arcane Anomaly
A|35|10358|W|Quest: Power Stones (Uldaman)
H|35|251965|W|Quest: The Grave Knight (City of Dalaran)
A|35|273810|G|The Stockade: Hamhock
H|35|6784|G|Quest: Centaur Bounty (Desolace)
B|35|6911|T|Blackfathom Deeps: Aku'mai
B|35|287002|L|The Drowned City: Risen Sentry
A|35|9450|F|Gnomeregan: Crowd Pummeler 9-60
H|35|273025|F|Excavation Site: Wetlands: Shadetooth
A|35|9538|R|Quest: Gnome Improvement (Ironforge)
H|35|9588|R|Quest: Nogg's Ring Redo (Orgrimmar)
A|35|281320|R|Quest: Gleaning Our Future (Wetlands)
H|35|281634|R|Quest: Greater Friend of the Library
B|35|274615|K|The Drowned City: Primeval Elemental
B|35|274603|M|The Drowned City: Captain Dreadrise
B|35|6694|O|Razorfen Kraul: Charlga Razorflank
B|40|9394|H|Uldaman: Eric "The Swift"
A|40|274385|N|Razorfen Downs: Glutton
H|40|10711|N|Quest: Into The Scarlet Monastery (Scarlet Monastery)
A|40|277236|S|Quest: Aeonas the Vindicated
H|40|7918|S|Crafted: Blacksmithing
B|40|10776|B|Razorfen Downs: Tuten'kash
B|40|10775|C|Razorfen Downs: Tuten'kash
B|40|7938|G|Crafted: Blacksmithing
B|40|7921|L|Crafted: Blacksmithing
B|40|275003|F|Krol'dok Stronghold: War Handler Ashka
B|40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
A|40|9538|R|Quest: Gnome Improvement (Ironforge)
H|40|9588|R|Quest: Nogg's Ring Redo (Orgrimmar)
B|40|274615|K|The Drowned City: Primeval Elemental
A|40|274995|M|Krol'dok Stronghold: Slavecrusher Grox
H|40|279886|M|Quest: A Tale Spun Around the Fire (Stranglethorn Vale)
B|40|7726|O|Scarlet Monastery: Scarlet Commander Mograine
B|45|20640|H|Quest: Southsea Shakedown (Tanaris)
A|45|7673|N|Quest: Restoring the Necklace (Uldaman)
H|45|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|45|17779|S|Quest: Twisted Evils (Maraudon)
A|45|18441|B|Vendor: Officer Areyn (Stormwind City)
H|45|16341|B|Vendor: Sergeant Ba'sha (Orgrimmar)
B|45|275005|C|Krol'dok Stronghold: Nar'gurk
A|45|18447|W|Vendor: Officer Areyn (Stormwind City)
H|45|250583|W|Crafted: Blacksmithing
B|45|17770|G|Quest: Vyletongue Corruption (Maraudon)
B|45|12406|T|Crafted: Blacksmithing
B|45|7921|L|Crafted: Blacksmithing
A|45|9637|F|Quest: Deliver to MacKinley (Tanaris)
H|45|9662|F|Quest: The Battle Plans (Feralas)
B|45|274642|R|Zul'Farrak: Witch Doctor Zum'rah
B|45|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
B|45|274615|K|The Drowned City: Primeval Elemental
A|45|9419|M|Uldaman: Galgann Firehammer
H|45|279886|M|Quest: A Tale Spun Around the Fire (Stranglethorn Vale)
B|45|275864|O|Maraudon: Lord Vyletongue
B|50|20640|H|Quest: Southsea Shakedown (Tanaris)
A|50|7673|N|Quest: Restoring the Necklace (Uldaman)
H|50|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|50|11632|S|Blackrock Depths: Lord Roccor
B|50|276737|B|Alcaz Prison: Tidemistress Ca'zass
B|50|11633|C|Blackrock Depths: Hedrum the Creeper
A|50|18447|W|Vendor: Officer Areyn (Stormwind City)
H|50|17746|W|Maraudon: Noxxion
B|50|276733|G|Alcaz Prison: Overseer Wrex
B|50|276742|T|Alcaz Prison: The Questioner
B|50|17711|L|Maraudon: Princess Theradras
B|50|9646|F|Quest: Rescue OOX-09/HL! (The Hinterlands)
B|50|274642|R|Zul'Farrak: Witch Doctor Zum'rah
B|50|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
B|50|274615|K|The Drowned City: Primeval Elemental
A|50|1490|K|Quest: Into The Temple of Atal'Hakkar (The Temple of Atal'Hakkar)
H|50|1490|K|Quest: The Temple of Atal'Hakkar (The Temple of Atal'Hakkar)
B|50|17719|M|Maraudon: Tinkerer Gizlock
B|50|11631|O|Blackrock Depths: Lord Roccor
B|55|276071|H|Scholomance: Marduk Blackpool
B|55|11755|N|Blackrock Depths: Verek
B|55|16729|S|Blackrock Spire: The Beast
B|55|276737|B|Alcaz Prison: Tidemistress Ca'zass
B|55|18312|C|Dire Maul: Alzzin the Wildshaper
B|55|280061|W|Blackmaw Hold: Bonesnout the Unbroken
B|55|11745|G|Blackrock Depths: Phalanx
B|55|11703|T|Blackrock Depths: Grizzle
B|55|11910|L|Quest: A Little Help From My Friends (Un'Goro Crater)
B|55|18692|F|Scholomance: Marduk Blackpool
B|55|17713|R|Maraudon: Princess Theradras
B|55|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
B|55|274615|K|The Drowned City: Primeval Elemental
A|55|1490|K|Quest: Into The Temple of Atal'Hakkar (The Temple of Atal'Hakkar)
H|55|1490|K|Quest: The Temple of Atal'Hakkar (The Temple of Atal'Hakkar)
B|55|11784|M|Blackrock Depths: Warder Stilgiss
B|55|280063|O|Blackmaw Hold: Withermaw
B|60|250599|H|Crafted: Blacksmithing
B|60|275736|N|Quest: Work Well Done (Mount Hyjal)
B|60|273918|S|Crafted: Blacksmithing
B|60|279269|B|Crafted: Tailoring
B|60|12895|C|Quest: Breastplate of the Chromatic Flight (Western Plaguelands)
B|60|13951|W|Scholomance: Darkmaster Gandling
B|60|273909|G|Crafted: Blacksmithing
B|60|13142|T|Blackrock Spire: General Drakkisath
B|60|273916|L|Crafted: Blacksmithing
B|60|279263|F|Crafted: Blacksmithing
B|60|22339|R|Blackrock Spire: Lord Valthalak
B|60|280015|R|The Shaper's Terrace: Venomridge
B|60|13213|K|Blackrock Spire: Mother Smolderweb
B|60|274615|K|The Drowned City: Primeval Elemental
B|60|22383|M|Crafted: Blacksmithing
B|60|279262|O|Crafted: Blacksmithing
]])

------------------------------------------------------------------------
-- Schurke: Täuschung
------------------------------------------------------------------------
Gear("ROGUE", "sub",
    { "Einstieg", "Gelegenheit", "Geisterhafter Stoß", "Blutsturz", "Ausbau", "Endspurt" },
    {
        { "Aus der Verstohlenheit angreifen", "Finsterer Stoß aufbauen, Ausweiden mit vielen Punkten" },
        { "Talente bis 18 in Gelegenheit (Erdrosseln, Hinterhalt)", "Hinterhalt ab 18, braucht einen Dolch" },
        { "Blutung ab 20 für lange Kämpfe, Shank auf Abklingzeit", "Ab 29: Geisterhafter Stoß, dann Hinterhalt in 7 Sekunden" },
        { "Ab 34 Blutsturz statt Finsterer Stoß", "Gute Dolche um 30 machen Täuschung stark" },
        { "Verschwinden für einen zweiten Hinterhalt", "Gegen blutungsimmune Gegner Hinterhalt und Ausweiden" },
        { "Klingenwirbel ab 53 (nur ein Zusatzziel)", "Mit 60 auf 12 / 8 / 31 umskillen" },
    }, [[
A|5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
H|5|4958|B|Quest: Rite of Vision (Mulgore)
B|5|263421|C|Quest: The Criminal Element (Zephras Isle)
A|5|6070|W|Quest: Wolves Across the Border (Elwynn Forest)
H|5|3435|W|Quest: Proof of Demise (Tirisfal Glades)
A|5|6171|G|Quest: Dwarven Outfitters (Dun Morogh)
H|5|4914|G|Quest: Cutting Teeth (Durotar)
A|5|6058|T|Quest: The Balance of Nature (Teldrassil)
H|5|281266|T|Quest: Chakuyak (Mulgore)
A|5|61|L|Quest: The Boar Hunter (Dun Morogh)
H|5|4921|L|Quest: Burning Blade Medallion (Durotar)
A|5|2302|F|Crafted: Leatherworking
H|5|4906|F|Quest: Rite of Vision (Mulgore)
A|5|248007|M|Quest: Rare Books (Elwynn Forest)
H|5|4925|M|Quest: Vile Familiars (Durotar)
A|5|286733|O|Quest: An Enticing Offer (Elwynn Forest)
H|5|2137|O|Quest: Rite of Strength (Mulgore)
A|5|276685|D|Quest: Rare Books (Elwynn Forest)
H|5|4362|D|Crafted: Engineering
A|10|281250|B|Quest: Teldrassil (Teldrassil)
H|10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
A|10|263401|C|Quest: Avenged Tenfold (Zephras Isle)
H|10|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
B|10|263338|W|Quest: Tower Defense (Zephras Isle)
A|10|3152|G|Quest: Operation Recombobulation (Dun Morogh)
H|10|4940|G|Quest: Zalazane (Durotar)
B|10|263405|T|Quest: Confront Lorthuna (Zephras Isle)
B|10|263330|L|Quest: Unfortunate News (Zephras Isle)
B|10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
H|10|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|10|7298|M|Quest: Destiny Calls · Quest: Snatch and Grab · Quest: Onin's Report
H|10|257346|M|Quest: Return to Valanaar (Zephras Isle)
A|10|257346|O|Quest: Return to Valanaar (Zephras Isle)
H|10|4974|O|Quest: Supervisor Fizsprocket (Mulgore)
A|10|276685|D|Quest: Rare Books (Elwynn Forest)
H|10|3079|D|Quest: The Demon Scarred Cloak (Mulgore)
A|15|271097|B|The Hall of Thanes: Faldrim Anvilmar
H|15|279899|B|Quest: An Ancient Grudge (The Hall of Thanes)
A|15|263401|C|Quest: Avenged Tenfold (Zephras Isle)
H|15|281284|C|Quest: Hides for the Forsaken (Tirisfal Glades)
A|15|263338|W|Quest: Tower Defense (Zephras Isle)
H|15|271202|W|Ruins of Lordaeron: Witherfang
A|15|270231|G|The Hall of Thanes: Magmatus
H|15|263306|G|Quest: Mercy Falls on Deaf Ears (Zephras Isle)
B|15|263405|T|Quest: Confront Lorthuna (Zephras Isle)
A|15|270260|L|The Hall of Thanes: Durgen Dirgehammer
H|15|6480|L|Quest: Deviate Hides (Wailing Caverns)
A|15|263309|F|Quest: Free the Hollows (Zephras Isle)
H|15|273007|F|Ragefire Chasm: Bazzalan
H|15|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|15|2089|M|Quest: Red Silk Bandanas (The Deadmines)
H|15|271204|M|Ruins of Lordaeron: The Baron
A|15|2074|O|Quest: Red Silk Bandanas (The Deadmines)
H|15|14151|O|Ragefire Chasm: Jergosh the Invoker
A|15|276695|D|Quest: The Killing Fields (Westfall)
H|15|3079|D|Quest: The Demon Scarred Cloak (Mulgore)
B|20|252504|H|Crafted: Leatherworking
B|20|277204|N|Quest: Friend of the Library
B|20|5404|S|Wailing Caverns: Lady Anacondra
B|20|6449|B|Wailing Caverns: Skum
A|20|2041|C|Quest: The Defias Brotherhood (The Deadmines)
H|20|271212|C|Ruins of Lordaeron: Viktor the Vile
A|20|270015|W|Quest: Underground Assault (The Deadmines)
H|20|271202|W|Ruins of Lordaeron: Witherfang
B|20|10413|G|Wailing Caverns: Druid of the Fang
A|20|10403|T|The Deadmines: Captain Greenskin
H|20|10412|T|Wailing Caverns: Lady Anacondra
B|20|10410|L|Wailing Caverns: Lord Cobrahn
B|20|10411|F|Wailing Caverns: Lord Serpentis
A|20|284715|R|The Deadmines: Mr. Smite
H|20|5351|R|Quest: Hezrul Bloodmark (The Barrens)
A|20|1156|R|The Deadmines: Gilnid
H|20|3235|R|Quest: A Husband's Revenge (Silverpine Forest)
B|20|6448|M|Wailing Caverns: Skum
A|20|5191|O|The Deadmines: Edwin VanCleef
H|20|6633|O|Shadowfang Keep: Razorclaw the Butcher
A|20|285292|D|The Deadmines: Sneed's Shredder
H|20|5309|D|Quest: The Guns of Northwatch (The Barrens)
B|25|274155|H|Razorfen Kraul: Roogug
A|25|281290|N|Quest: Gleaming Crescent Necklace (Ashenvale)
H|25|277204|N|Quest: Friend of the Library
A|25|273804|S|The Stockade: Targorr the Dread
H|25|5404|S|Wailing Caverns: Lady Anacondra
B|25|6449|B|Wailing Caverns: Skum
A|25|2041|C|Quest: The Defias Brotherhood (The Deadmines)
H|25|17005|C|Quest: King of the Foulweald (Ashenvale)
B|25|270032|W|Quest: Blackfathom Villainy (Blackfathom Deeps)
B|25|10413|G|Wailing Caverns: Druid of the Fang
A|25|10403|T|The Deadmines: Captain Greenskin
H|25|16659|T|Quest: Je'neu of the Earthen Ring (Ashenvale)
B|25|273647|L|Shadowfang Keep: Wolf Master Nandos
A|25|10411|F|Wailing Caverns: Lord Serpentis
H|25|16977|F|Quest: Warsong Supplies (Ashenvale)
B|25|277210|R|Quest: The Horn of Xelthos
A|25|6321|R|Shadowfang Keep: Baron Silverlaine
H|25|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
B|25|6220|M|Shadowfang Keep: Archmage Arugal
B|25|6904|O|Blackfathom Deeps: Old Serra'kis
A|25|285292|D|The Deadmines: Sneed's Shredder
H|25|217315|D|Quest: Scramble (Stonetalon Mountains)
B|30|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
A|30|274068|N|Gnomeregan: Crowd Pummeler 9-60
H|30|277204|N|Quest: Friend of the Library
B|30|273047|S|City of Dalaran: Unstable Sentinel
B|30|273045|B|City of Dalaran: Arcanic Enigma
A|30|2041|C|Quest: The Defias Brotherhood (The Deadmines)
H|30|6670|C|Quest: The Den (Stonetalon Mountains)
B|30|270032|W|Quest: Blackfathom Villainy (Blackfathom Deeps)
B|30|274159|G|Razorfen Kraul: Aggem Thorncurse
A|30|273041|T|City of Dalaran: Mana Devourer
H|30|16659|T|Quest: Je'neu of the Earthen Ring (Ashenvale)
B|30|6690|L|Razorfen Kraul: Agathelos the Raging
A|30|10411|F|Wailing Caverns: Lord Serpentis
H|30|16977|F|Quest: Warsong Supplies (Ashenvale)
B|30|277210|R|Quest: The Horn of Xelthos
A|30|2933|R|Quest: An Audience with the King (Stormwind City)
H|30|17694|R|Quest: Allegiance to the Old Gods (Blackfathom Deeps)
B|30|6681|M|Razorfen Kraul: Aggem Thorncurse
B|30|7683|O|Scarlet Monastery: Interrogator Vishas
B|30|273029|D|Excavation Site: Wetlands: Relic Guardian
A|35|4724|H|Drop: Dun Garok Rifleman (Hillsbrad Foothills)
H|35|6720|H|Quest: Frostmaw (Thunder Bluff)
B|35|273049|N|City of Dalaran: Shade of the Archmage
B|35|273047|S|City of Dalaran: Unstable Sentinel
B|35|274612|B|The Drowned City: Primeval Elemental
A|35|2041|C|Quest: The Defias Brotherhood (The Deadmines)
H|35|6670|C|Quest: The Den (Stonetalon Mountains)
B|35|274599|W|The Drowned City: Zul'Alai
B|35|7756|G|Scarlet Monastery: Houndmaster Loksey
A|35|273041|T|City of Dalaran: Mana Devourer
H|35|16659|T|Quest: Je'neu of the Earthen Ring (Ashenvale)
B|35|9624|L|Quest: Rig Wars (Gnomeregan) (Horde) · Quest: The Grand Betrayal (Gnomeregan) (Alliance)
A|35|10411|F|Wailing Caverns: Lord Serpentis
H|35|16977|F|Quest: Warsong Supplies (Ashenvale)
B|35|277210|R|Quest: The Horn of Xelthos
B|35|270052|R|Quest: Jarl Needs a Blade (Dustwallow Marsh)
A|35|281314|M|Quest: Stopping the Cycle (Wetlands)
H|35|6681|M|Razorfen Kraul: Aggem Thorncurse
B|35|277246|O|Quest: The Eye of Bhossca
B|35|273029|D|Excavation Site: Wetlands: Relic Guardian
B|40|275002|H|Krol'dok Stronghold: War Handler Ashka
B|40|17772|N|Quest: Shadowshard Fragments (Maraudon)
A|40|279879|S|Quest: The Web of Magic (Alterac Mountains)
H|40|10774|S|Razorfen Downs: Glutton
B|40|274612|B|The Drowned City: Primeval Elemental
A|40|2041|C|Quest: The Defias Brotherhood (The Deadmines)
H|40|6670|C|Quest: The Den (Stonetalon Mountains)
B|40|274599|W|The Drowned City: Zul'Alai
B|40|287010|G|Krol'dok Stronghold: Twilight Outrider
A|40|273041|T|City of Dalaran: Mana Devourer
H|40|16659|T|Quest: Je'neu of the Earthen Ring (Ashenvale)
B|40|9624|L|Quest: Rig Wars (Gnomeregan) (Horde) · Quest: The Grand Betrayal (Gnomeregan) (Alliance)
B|40|9398|F|Uldaman: Eric "The Swift"
B|40|277210|R|Quest: The Horn of Xelthos
B|40|275000|R|Krol'dok Stronghold: Twilight Commander Zarmok
A|40|6831|M|Quest: In the Name of the Light (Scarlet Monastery)
H|40|10761|M|Razorfen Downs: Amnennar the Coldbringer
B|40|10823|O|Quest: Bring the Light (Razorfen Downs) (Alliance) · Quest: Bring the End (Razorfen Downs) (Horde)
B|40|273029|D|Excavation Site: Wetlands: Relic Guardian
A|45|275002|H|Krol'dok Stronghold: War Handler Ashka
H|45|20643|H|Quest: Oran's Gratitude (The Hinterlands)
A|45|17772|N|Quest: Shadowshard Fragments (Maraudon)
H|45|4430|N|Quest: The Crown of Will (Hillsbrad Foothills)
B|45|9647|S|Quest: Rescue OOX-22/FE! (Feralas)
B|45|9512|B|Zul'Farrak: Sergeant Bly
A|45|2041|C|Quest: The Defias Brotherhood (The Deadmines)
H|45|277221|C|Quest: Lost for Words (Feralas)
B|45|274599|W|The Drowned City: Zul'Alai
B|45|287010|G|Krol'dok Stronghold: Twilight Outrider
B|45|17778|T|Quest: Vyletongue Corruption (Maraudon)
B|45|9624|L|Quest: Rig Wars (Gnomeregan) (Horde) · Quest: The Grand Betrayal (Gnomeregan) (Alliance)
B|45|9398|F|Uldaman: Eric "The Swift"
B|45|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
A|45|277210|R|Quest: The Horn of Xelthos
H|45|275044|R|Quest: Bloodmaster's Ring (Riverglades)
B|45|275009|K|Krol'dok Stronghold: Overlord Mugg
B|45|17752|M|Maraudon: Lord Vyletongue
B|45|9379|O|Zul'Farrak: Antu'sul
B|45|277254|D|Quest: Greater Friend of the Library
B|50|19984|H|Quest: The Azure Key
B|50|276740|N|Alcaz Prison: Katerina the Cleaner
B|50|276741|S|Alcaz Prison: The Questioner
B|50|11626|B|Blackrock Depths: High Interrogator Gerstahn
B|50|11193|C|Quest: Broken Alliances (Badlands) (Horde) · Quest: Tremors of the Earth (Badlands) (Alliance)
B|50|274599|W|The Drowned City: Zul'Alai
B|50|287010|G|Krol'dok Stronghold: Twilight Outrider
B|50|17778|T|Quest: Vyletongue Corruption (Maraudon)
B|50|276746|L|Alcaz Prison: Blazeroar
B|50|17728|F|Maraudon: Rotgrip
B|50|17713|R|Maraudon: Princess Theradras
B|50|9533|R|Quest: Divino-matic Rod (Zul'Farrak)
A|50|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
H|50|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|50|275009|K|Krol'dok Stronghold: Overlord Mugg
B|50|276738|M|Alcaz Prison: Katerina the Cleaner
B|50|10804|O|The Temple of Atal'Hakkar: Ogom the Wretched
B|50|11629|D|Blackrock Depths: Houndmaster Grebmar
B|55|13404|H|Stratholme: The Unforgiven
B|55|276740|N|Alcaz Prison: Katerina the Cleaner
B|55|22241|S|Blackrock Depths: Warder Stilgiss
B|55|11626|B|Blackrock Depths: High Interrogator Gerstahn
B|55|11193|C|Quest: Broken Alliances (Badlands) (Horde) · Quest: Tremors of the Earth (Badlands) (Alliance)
B|55|274599|W|The Drowned City: Zul'Alai
B|55|260211|G|Quest: Deadliest Catch (Azshara)
B|55|11686|T|Blackrock Depths: Eviscerator
B|55|276746|L|Alcaz Prison: Blazeroar
B|55|17728|F|Maraudon: Rotgrip
B|55|17713|R|Maraudon: Princess Theradras
B|55|18314|R|Dire Maul: Alzzin the Wildshaper
A|55|270275|K|Quest: Saving Sharpbeak (The Hinterlands)
H|55|19120|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|55|275009|K|Krol'dok Stronghold: Overlord Mugg
B|55|279474|M|Quest: Shaw Needs To Know (Stormwind City) (Alliance) · Quest: Thrall Needs to Know (Alcaz Prison) (Horde)
B|55|18310|O|Dire Maul: Alzzin the Wildshaper
B|55|18323|D|Dire Maul: Zevrim Thornhoof
B|60|13404|H|Stratholme: The Unforgiven
B|60|22150|N|Quest: Falrin's Vendetta (Dire Maul)
B|60|12927|S|Blackrock Spire: Pyroguard Emberseer
B|60|13340|B|Stratholme: Baron Rivendare
B|60|252483|C|Crafted: Leatherworking
B|60|12966|W|Blackrock Spire: The Beast
B|60|21278|G|Crafted: Leatherworking
B|60|19044|T|Crafted: Leatherworking
B|60|273928|L|Crafted: Leatherworking
B|60|273931|F|Crafted: Leatherworking
B|60|17713|R|Maraudon: Princess Theradras
B|60|280015|R|The Shaper's Terrace: Venomridge
B|60|18465|K|Quest: Garona: A Study on Stealth and Treachery (Dire Maul)
B|60|13213|K|Blackrock Spire: Mother Smolderweb
B|60|19166|M|Crafted: Blacksmithing
B|60|279261|O|Crafted: Blacksmithing
B|60|18323|D|Dire Maul: Zevrim Thornhoof
]])

------------------------------------------------------------------------
-- Druide: Gleichgewicht
------------------------------------------------------------------------
Gear("DRUID", "balance",
    { "Einstieg", "Wucherwurzeln", "Sternenfeuer", "Insektenschwarm", "Mondkin", "Endspurt" },
    {
        { "Mondfeuer ab 4, Zorn und Dornen ab 6", "Wucherwurzeln ab 8" },
        { "Immer nur einen Gegner ziehen", "Wer zu nah kommt: Wucherwurzeln, zwischen Kämpfen trinken" },
        { "Ab 20: einmal Zorn, dann zweimal Sternenfeuer", "Freie Zauber von Omen der Klarsicht für Sternenfeuer" },
        { "Ab 30 Insektenschwarm beim Pull", "Bis vier Gegner: Schwarm und Mondfeuer auf jeden" },
        { "Ab 40 Mondkingestalt vor dem Pull", "Hurrikan ab 5 Gegnern" },
        { "Bei wenig Mana nur Zorn wirken", "Mit 60 auf 35 / 0 / 16 (Raid) oder 38 / 0 / 13 (Dungeon)" },
    }, [[
A|5|4662|B|Vendor: Norvin Alderman (City of Dalaran)
H|5|4958|B|Quest: Rite of Vision (Mulgore)
B|5|263421|C|Quest: The Criminal Element (Zephras Isle)
A|5|6070|W|Quest: Wolves Across the Border (Elwynn Forest)
H|5|3435|W|Quest: Proof of Demise (Tirisfal Glades)
A|5|6171|G|Quest: Dwarven Outfitters (Dun Morogh)
H|5|4914|G|Quest: Cutting Teeth (Durotar)
A|5|6058|T|Quest: The Balance of Nature (Teldrassil)
H|5|281266|T|Quest: Chakuyak (Mulgore)
A|5|61|L|Quest: The Boar Hunter (Dun Morogh)
H|5|4921|L|Quest: Burning Blade Medallion (Durotar)
A|5|2302|F|Crafted: Leatherworking
H|5|4906|F|Quest: Rite of Vision (Mulgore)
A|5|248008|M|Quest: Rare Books (Elwynn Forest)
A|10|281250|B|Quest: Teldrassil (Teldrassil)
H|10|257943|B|Quest: WANTED: Vulgara the Insatiable (Zephras Isle)
A|10|6085|C|Quest: WANTED: "Hogger" (Elwynn Forest)
H|10|257344|C|Quest: Desperate Times (Zephras Isle)
B|10|263338|W|Quest: Tower Defense (Zephras Isle)
A|10|3152|G|Quest: Operation Recombobulation (Dun Morogh)
H|10|4940|G|Quest: Zalazane (Durotar)
B|10|263335|T|Quest: Breaking the Breaker (Zephras Isle)
B|10|263330|L|Quest: Unfortunate News (Zephras Isle)
B|10|273875|F|Quest: Confront Lorthuna (Zephras Isle)
H|10|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|10|5587|M|Quest: Ursal the Mauler (Teldrassil)
H|10|281274|M|Quest: Stormy Potential (Durotar)
A|15|270227|N|The Hall of Thanes: Faldrim Anvilmar
A|15|286427|B|Quest: Exploring the Alliance (Stormwind City)
H|15|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
B|15|5341|C|Quest: Root Samples
A|15|263338|W|Quest: Tower Defense (Zephras Isle)
H|15|271202|W|Ruins of Lordaeron: Witherfang
A|15|15405|G|Quest: Fruit of the Sea (Darkshore)
H|15|263306|G|Quest: Mercy Falls on Deaf Ears (Zephras Isle)
A|15|15399|T|Quest: Washed Ashore (Darkshore)
H|15|5275|T|Quest: The Disruption Ends (The Barrens)
A|15|270260|L|The Hall of Thanes: Durgen Dirgehammer
H|15|15450|L|Quest: The Power to Destroy... (Ragefire Chasm)
A|15|270006|F|Quest: The People's Militia (Westfall)
H|15|273007|F|Ragefire Chasm: Bazzalan
H|15|281268|R|Quest: Forgotten Loa Idols (Durotar)
A|15|271095|M|The Hall of Thanes: Magmatus
H|15|15444|M|Quest: Hidden Enemies (Orgrimmar)
A|15|279898|O|Quest: Important Heirlooms (The Hall of Thanes)
B|20|252448|H|Crafted: Leatherworking
A|20|279870|N|Quest: Remember That I Love You (Duskwood)
H|20|273457|N|Shadowfang Keep: Rethilgore
B|20|5404|S|Wailing Caverns: Lady Anacondra
A|20|6629|B|Wailing Caverns: Verdan the Everliving
H|20|3449|B|Quest: Pyrewood Ambush (Silverpine Forest)
B|20|6473|C|Wailing Caverns: Lord Pythas
A|20|15403|W|Quest: WANTED: Murkdeep! (Darkshore)
H|20|271202|W|Ruins of Lordaeron: Witherfang
A|20|5630|G|Quest: The Absent Minded Prospector (Darkshore)
H|20|5299|G|Quest: Cry of the Thunderhawk (The Barrens)
B|20|16608|T|Quest: Aquatic Form
A|20|270016|L|Quest: Underground Assault (The Deadmines)
H|20|15450|L|Quest: The Power to Destroy... (Ragefire Chasm)
A|20|270006|F|Quest: The People's Militia (Westfall)
H|20|5311|F|Quest: Free From the Hold (The Barrens)
A|20|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|20|279867|R|Quest: Unending Torment (Undercity)
A|20|1156|R|The Deadmines: Gilnid
H|20|6463|R|Wailing Caverns: Mutanus the Devourer
A|20|273298|K|The Deadmines: Cookie
A|20|5201|M|The Deadmines: Captain Greenskin
H|20|6505|M|Quest: Leaders of the Fang (Wailing Caverns)
B|25|274155|H|Razorfen Kraul: Roogug
A|25|279870|N|Quest: Remember That I Love You (Duskwood)
H|25|273457|N|Shadowfang Keep: Rethilgore
A|25|273804|S|The Stockade: Targorr the Dread
H|25|270023|S|Quest: Deathstalkers in Shadowfang (Shadowfang Keep)
B|25|274149|B|Razorfen Kraul: Roogug
A|25|6473|C|Wailing Caverns: Lord Pythas
H|25|5316|C|Quest: Betrayal from Within (The Barrens)
A|25|3230|W|Shadowfang Keep: Fenrus the Devourer
H|25|271202|W|Ruins of Lordaeron: Witherfang
A|25|5630|G|Quest: The Absent Minded Prospector (Darkshore)
H|25|888|G|Blackfathom Deeps: Lady Sarevess
B|25|6911|T|Blackfathom Deeps: Aku'mai
B|25|270031|L|Quest: Blackfathom Villainy (Blackfathom Deeps)
A|25|277226|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
H|25|5311|F|Quest: Free From the Hold (The Barrens)
A|25|273806|R|The Stockade: Targorr the Dread
H|25|6414|R|Quest: Arugal Must Die (Shadowfang Keep)
A|25|1449|R|Quest: WANTED: Chok'sul (Loch Modan)
H|25|281673|R|Quest: The Offering of Blood (Silverpine Forest)
B|25|273643|K|Shadowfang Keep: Commander Springvale
B|25|274152|K|Razorfen Kraul: Roogug
B|25|1155|M|Blackfathom Deeps: Twilight Lord Kelris
B|30|274155|H|Razorfen Kraul: Roogug
A|30|18442|N|Vendor: Officer Areyn (Stormwind City)
H|30|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
A|30|270039|S|Quest: Ormer's Revenge (Wetlands)
H|30|273047|S|City of Dalaran: Unstable Sentinel
B|30|274149|B|Razorfen Kraul: Roogug
A|30|273026|C|Excavation Site: Wetlands: Shadetooth
H|30|5316|C|Quest: Betrayal from Within (The Barrens)
A|30|270042|W|Quest: A Fine Mess (Gnomeregan)
H|30|271202|W|Ruins of Lordaeron: Witherfang
A|30|5630|G|Quest: The Absent Minded Prospector (Darkshore)
H|30|16741|G|Quest: The Lost Pages (Ashenvale)
B|30|6911|T|Blackfathom Deeps: Aku'mai
B|30|270031|L|Quest: Blackfathom Villainy (Blackfathom Deeps)
A|30|277226|F|Quest: WANTED: Incinerator Gar'im (Redridge Mountains)
H|30|15458|F|Quest: Grimtotem Spying (Thousand Needles)
B|30|273030|R|Excavation Site: Wetlands: Relic Guardian
B|30|6750|R|Quest: Willix the Importer (Razorfen Kraul)
B|30|273643|K|Shadowfang Keep: Commander Springvale
B|30|274152|K|Razorfen Kraul: Roogug
B|30|6691|M|Razorfen Kraul: Agathelos the Raging
B|30|273027|O|Excavation Site: Wetlands: Shadetooth
A|35|4124|H|Quest: Return to Corporal Kaleb (Stranglethorn Vale)
H|35|274155|H|Razorfen Kraul: Roogug
A|35|18442|N|Vendor: Officer Areyn (Stormwind City)
H|35|15200|N|Vendor: Sergeant Ba'sha (Orgrimmar)
A|35|270039|S|Quest: Ormer's Revenge (Wetlands)
H|35|273047|S|City of Dalaran: Unstable Sentinel
B|35|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|35|273038|C|City of Dalaran: Fel Ancient
H|35|5316|C|Quest: Betrayal from Within (The Barrens)
B|35|274599|W|The Drowned City: Zul'Alai
A|35|9698|G|Quest: Return to Vahlarriel (Desolace)
H|35|16741|G|Quest: The Lost Pages (Ashenvale)
B|35|6911|T|Blackfathom Deeps: Aku'mai
B|35|270031|L|Quest: Blackfathom Villainy (Blackfathom Deeps)
A|35|279840|F|Quest: Heart of Disruption (City of Dalaran)
H|35|15458|F|Quest: Grimtotem Spying (Thousand Needles)
B|35|281635|R|Quest: Greater Friend of the Library
B|35|273030|R|Excavation Site: Wetlands: Relic Guardian
B|35|274615|K|The Drowned City: Primeval Elemental
B|35|273643|K|Shadowfang Keep: Commander Springvale
B|35|7714|M|Scarlet Monastery: Arcanist Doan
B|35|7685|O|Scarlet Monastery: Bloodmage Thalnos
A|40|270067|H|Quest: WANTED: Marez Cowl (Arathi Highlands)
H|40|4543|H|Quest: Foul Magics (Arathi Highlands)
B|40|7722|N|Scarlet Monastery: High Inquisitor Whitemane
A|40|270039|S|Quest: Ormer's Revenge (Wetlands)
H|40|10774|S|Razorfen Downs: Glutton
B|40|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|40|273038|C|City of Dalaran: Fel Ancient
H|40|5316|C|Quest: Betrayal from Within (The Barrens)
A|40|274932|W|Quest: Fit for a Princess (Riverglades)
H|40|274599|W|The Drowned City: Zul'Alai
A|40|4980|G|Quest: Agmond's Fate (Uldaman)
H|40|277223|G|Quest: No Honor Among Thieves (Desolace)
B|40|6911|T|Blackfathom Deeps: Aku'mai
B|40|270031|L|Quest: Blackfathom Villainy (Blackfathom Deeps)
A|40|279840|F|Quest: Heart of Disruption (City of Dalaran)
H|40|15458|F|Quest: Grimtotem Spying (Thousand Needles)
B|40|281635|R|Quest: Greater Friend of the Library
B|40|270081|R|Quest: Bring the Light (Razorfen Downs) (Alliance) · Quest: Bring the End (Razorfen Downs) (Horde)
B|40|274615|K|The Drowned City: Primeval Elemental
B|40|273643|K|Shadowfang Keep: Commander Springvale
B|40|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
B|40|7685|O|Scarlet Monastery: Bloodmage Thalnos
A|45|270067|H|Quest: WANTED: Marez Cowl (Arathi Highlands)
H|45|4543|H|Quest: Foul Magics (Arathi Highlands)
A|45|7673|N|Quest: Restoring the Necklace (Uldaman)
H|45|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
A|45|270039|S|Quest: Ormer's Revenge (Wetlands)
H|45|277220|S|Quest: Lost for Words (Feralas)
B|45|277206|B|Quest: Strahnbrad Mystery (Alterac Mountains)
A|45|9473|C|Zul'Farrak: Shadowpriest Sezz'ziz
H|45|5316|C|Quest: Betrayal from Within (The Barrens)
B|45|274599|W|The Drowned City: Zul'Alai
A|45|4980|G|Quest: Agmond's Fate (Uldaman)
H|45|277223|G|Quest: No Honor Among Thieves (Desolace)
B|45|6911|T|Blackfathom Deeps: Aku'mai
B|45|274657|L|Zul'Farrak: Gahz'rilla
A|45|279840|F|Quest: Heart of Disruption (City of Dalaran)
H|45|15458|F|Quest: Grimtotem Spying (Thousand Needles)
B|45|6440|R|Zul'Farrak: Sergeant Bly
A|45|281635|R|Quest: Greater Friend of the Library
H|45|275043|R|Quest: Bloodmaster's Ring (Riverglades)
B|45|274615|K|The Drowned City: Primeval Elemental
B|45|274641|K|Zul'Farrak: Theka the Martyr
B|45|274998|M|Krol'dok Stronghold: Twilight Commander Zarmok
B|45|7685|O|Scarlet Monastery: Bloodmage Thalnos
B|50|17740|H|Maraudon: Celebras the Cursed
A|50|7673|N|Quest: Restoring the Necklace (Uldaman)
H|50|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|50|16739|S|Quest: The Dunemaul Compound (Tanaris)
B|50|11623|B|Blackrock Depths: Houndmaster Grebmar
B|50|11747|C|Blackrock Depths: Pyromancer Loregrain
B|50|274599|W|The Drowned City: Zul'Alai
B|50|11665|G|Blackrock Depths: Ok'thor the Breaker
A|50|260182|T|Quest: Murloc Thieves (Azshara)
H|50|6911|T|Blackfathom Deeps: Aku'mai
B|50|17751|L|Maraudon: Razorlash
A|50|279840|F|Quest: Heart of Disruption (City of Dalaran)
H|50|270104|F|Quest: Dark Heart (Feralas)
B|50|11824|R|Blackrock Depths: Ok'thor the Breaker
B|50|6440|R|Zul'Farrak: Sergeant Bly
B|50|274615|K|The Drowned City: Primeval Elemental
A|50|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
H|50|270225|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|50|17780|M|Maraudon: Princess Theradras
A|50|270112|O|Quest: Saving Sharpbeak (The Hinterlands)
H|50|7685|O|Scarlet Monastery: Bloodmage Thalnos
B|55|17740|H|Maraudon: Celebras the Cursed
A|55|7673|N|Quest: Restoring the Necklace (Uldaman)
H|55|7888|N|Quest: Necklace Recovery, Take 3 (Uldaman)
B|55|11685|S|Blackrock Depths: Eviscerator
B|55|11623|B|Blackrock Depths: Houndmaster Grebmar
B|55|11747|C|Blackrock Depths: Pyromancer Loregrain
B|55|260183|W|Quest: Blackmaw Counter-Offensive (Azshara)
B|55|280064|G|Blackmaw Hold: Withermaw
A|55|260182|T|Quest: Murloc Thieves (Azshara)
H|55|260179|T|Quest: Ley of the Land (Azshara)
B|55|11823|L|Blackrock Depths: Golem Lord Argelmach
B|55|18322|F|Dire Maul: Hydrospawn
B|55|18314|R|Dire Maul: Alzzin the Wildshaper
B|55|11824|R|Blackrock Depths: Ok'thor the Breaker
B|55|274615|K|The Drowned City: Primeval Elemental
A|55|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
H|55|270225|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|55|18321|M|Dire Maul: Alzzin the Wildshaper
B|55|18316|O|Dire Maul: Pusillin
B|60|13404|H|Stratholme: The Unforgiven
B|60|19426|N|Quest: 1200 Tickets - Orb of the Darkmoon
B|60|15067|S|Crafted: Leatherworking
B|60|279270|B|Crafted: Tailoring
B|60|18373|C|Dire Maul: Prince Tortheldrin
B|60|252542|W|Crafted: Leatherworking
B|60|273885|G|Crafted: Leatherworking
B|60|18504|T|Crafted: Leatherworking
B|60|252486|L|Crafted: Leatherworking
B|60|273887|F|Crafted: Leatherworking
B|60|22339|R|Blackrock Spire: Lord Valthalak
B|60|22433|R|Scholomance: Darkmaster Gandling
B|60|274615|K|The Drowned City: Primeval Elemental
A|60|270276|K|Quest: Saving Sharpbeak (The Hinterlands)
H|60|270225|K|Quest: Job Opening: Guard Captain of Revantusk Village (The Hinterlands)
B|60|18048|M|Blackrock Spire: Goraluk Anvilcrack
B|60|22253|O|Blackrock Spire: General Drakkisath
]])

------------------------------------------------------------------------
-- Werte-Gewichtung pro Build (für Upgrade-Vergleich und Beute-Hinweis).
-- Builds ohne Eintrag nutzen die Gewichtung der Klasse aus Classes.lua.
------------------------------------------------------------------------
local W = {
    MAGE = {
        fire  = { ITEM_MOD_SPELL_POWER_SHORT = 1.0, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0, ITEM_MOD_INTELLECT_SHORT = 0.7,
                  ITEM_MOD_CRIT_SPELL_RATING_SHORT = 1.0, ITEM_MOD_CRIT_RATING_SHORT = 0.9, ITEM_MOD_HIT_SPELL_RATING_SHORT = 1.0,
                  ITEM_MOD_HIT_RATING_SHORT = 0.9, ITEM_MOD_MANA_REGENERATION_SHORT = 0.8, ITEM_MOD_SPIRIT_SHORT = 0.2,
                  ITEM_MOD_STAMINA_SHORT = 0.3 },
        frost = { ITEM_MOD_SPELL_POWER_SHORT = 1.0, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0, ITEM_MOD_INTELLECT_SHORT = 0.7,
                  ITEM_MOD_HIT_SPELL_RATING_SHORT = 1.1, ITEM_MOD_HIT_RATING_SHORT = 1.0, ITEM_MOD_CRIT_SPELL_RATING_SHORT = 0.7,
                  ITEM_MOD_CRIT_RATING_SHORT = 0.6, ITEM_MOD_MANA_REGENERATION_SHORT = 0.8, ITEM_MOD_SPIRIT_SHORT = 0.3,
                  ITEM_MOD_STAMINA_SHORT = 0.4 },
    },
    WARLOCK = {
        demo   = { ITEM_MOD_SPELL_POWER_SHORT = 0.9, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 0.9, ITEM_MOD_STAMINA_SHORT = 0.8,
                   ITEM_MOD_INTELLECT_SHORT = 0.7, ITEM_MOD_SPIRIT_SHORT = 0.4, ITEM_MOD_HIT_SPELL_RATING_SHORT = 0.9,
                   ITEM_MOD_HIT_RATING_SHORT = 0.8, ITEM_MOD_CRIT_SPELL_RATING_SHORT = 0.5, ITEM_MOD_CRIT_RATING_SHORT = 0.4,
                   ITEM_MOD_MANA_REGENERATION_SHORT = 0.8 },
        destro = { ITEM_MOD_SPELL_POWER_SHORT = 1.0, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0, ITEM_MOD_CRIT_SPELL_RATING_SHORT = 1.0,
                   ITEM_MOD_CRIT_RATING_SHORT = 0.9, ITEM_MOD_HIT_SPELL_RATING_SHORT = 1.0, ITEM_MOD_HIT_RATING_SHORT = 0.9,
                   ITEM_MOD_INTELLECT_SHORT = 0.6, ITEM_MOD_STAMINA_SHORT = 0.5, ITEM_MOD_MANA_REGENERATION_SHORT = 0.7,
                   ITEM_MOD_SPIRIT_SHORT = 0.2 },
    },
    PRIEST = {
        shadow    = { ITEM_MOD_SPELL_POWER_SHORT = 1.0, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0, ITEM_MOD_HIT_SPELL_RATING_SHORT = 1.0,
                      ITEM_MOD_HIT_RATING_SHORT = 0.9, ITEM_MOD_INTELLECT_SHORT = 0.6, ITEM_MOD_SPIRIT_SHORT = 0.6,
                      ITEM_MOD_STAMINA_SHORT = 0.4, ITEM_MOD_CRIT_SPELL_RATING_SHORT = 0.4, ITEM_MOD_CRIT_RATING_SHORT = 0.3,
                      ITEM_MOD_MANA_REGENERATION_SHORT = 0.8 },
        disc_heal = { ITEM_MOD_SPELL_HEALING_DONE_SHORT = 1.0, ITEM_MOD_SPELL_POWER_SHORT = 0.9, ITEM_MOD_INTELLECT_SHORT = 1.0,
                      ITEM_MOD_SPIRIT_SHORT = 0.8, ITEM_MOD_MANA_REGENERATION_SHORT = 1.2, ITEM_MOD_CRIT_SPELL_RATING_SHORT = 0.5,
                      ITEM_MOD_CRIT_RATING_SHORT = 0.4, ITEM_MOD_STAMINA_SHORT = 0.3, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 0.2 },
    },
    WARRIOR = {
        prot = { ITEM_MOD_STRENGTH_SHORT = 0.9, ITEM_MOD_STAMINA_SHORT = 0.8, ITEM_MOD_AGILITY_SHORT = 0.6,
                 ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 0.6, ITEM_MOD_HIT_RATING_SHORT = 0.8, ITEM_MOD_CRIT_RATING_SHORT = 0.6,
                 ITEM_MOD_ATTACK_POWER_SHORT = 0.4, ITEM_MOD_DODGE_RATING_SHORT = 0.5, ITEM_MOD_PARRY_RATING_SHORT = 0.5,
                 ITEM_MOD_BLOCK_RATING_SHORT = 0.4, ITEM_MOD_BLOCK_VALUE_SHORT = 0.3 },
        fury = { ITEM_MOD_STRENGTH_SHORT = 1.0, ITEM_MOD_AGILITY_SHORT = 0.8, ITEM_MOD_ATTACK_POWER_SHORT = 0.5,
                 ITEM_MOD_HIT_RATING_SHORT = 1.1, ITEM_MOD_CRIT_RATING_SHORT = 1.0, ITEM_MOD_STAMINA_SHORT = 0.3 },
        arms = { ITEM_MOD_STRENGTH_SHORT = 1.0, ITEM_MOD_AGILITY_SHORT = 0.7, ITEM_MOD_ATTACK_POWER_SHORT = 0.5,
                 ITEM_MOD_HIT_RATING_SHORT = 1.0, ITEM_MOD_CRIT_RATING_SHORT = 1.0, ITEM_MOD_STAMINA_SHORT = 0.4 },
    },
    PALADIN = {
        prot = { ITEM_MOD_STAMINA_SHORT = 0.9, ITEM_MOD_STRENGTH_SHORT = 0.7, ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 0.7,
                 ITEM_MOD_SPELL_POWER_SHORT = 0.6, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 0.6, ITEM_MOD_INTELLECT_SHORT = 0.5,
                 ITEM_MOD_AGILITY_SHORT = 0.4, ITEM_MOD_HIT_RATING_SHORT = 0.6, ITEM_MOD_BLOCK_RATING_SHORT = 0.4,
                 ITEM_MOD_BLOCK_VALUE_SHORT = 0.4, ITEM_MOD_DODGE_RATING_SHORT = 0.4, ITEM_MOD_PARRY_RATING_SHORT = 0.4,
                 ITEM_MOD_MANA_REGENERATION_SHORT = 0.5 },
    },
    SHAMAN = {
        enh      = { ITEM_MOD_STRENGTH_SHORT = 1.0, ITEM_MOD_AGILITY_SHORT = 0.7, ITEM_MOD_ATTACK_POWER_SHORT = 0.5,
                     ITEM_MOD_HIT_RATING_SHORT = 0.9, ITEM_MOD_CRIT_RATING_SHORT = 0.8, ITEM_MOD_INTELLECT_SHORT = 0.3,
                     ITEM_MOD_STAMINA_SHORT = 0.4 },
        enh_mana = { ITEM_MOD_STRENGTH_SHORT = 0.9, ITEM_MOD_AGILITY_SHORT = 0.6, ITEM_MOD_ATTACK_POWER_SHORT = 0.45,
                     ITEM_MOD_INTELLECT_SHORT = 0.6, ITEM_MOD_SPELL_POWER_SHORT = 0.4, ITEM_MOD_MANA_REGENERATION_SHORT = 0.5,
                     ITEM_MOD_HIT_RATING_SHORT = 0.8, ITEM_MOD_CRIT_RATING_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.4 },
    },
    DRUID = {
        feral   = { ITEM_MOD_STRENGTH_SHORT = 1.0, ITEM_MOD_AGILITY_SHORT = 0.9, ITEM_MOD_ATTACK_POWER_SHORT = 0.5,
                    ITEM_MOD_HIT_RATING_SHORT = 0.8, ITEM_MOD_CRIT_RATING_SHORT = 0.8, ITEM_MOD_STAMINA_SHORT = 0.5,
                    ITEM_MOD_INTELLECT_SHORT = 0.2 },
        balance = { ITEM_MOD_SPELL_POWER_SHORT = 1.0, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0, ITEM_MOD_INTELLECT_SHORT = 0.8,
                    ITEM_MOD_CRIT_SPELL_RATING_SHORT = 0.8, ITEM_MOD_CRIT_RATING_SHORT = 0.7, ITEM_MOD_HIT_SPELL_RATING_SHORT = 0.9,
                    ITEM_MOD_HIT_RATING_SHORT = 0.8, ITEM_MOD_SPIRIT_SHORT = 0.4, ITEM_MOD_MANA_REGENERATION_SHORT = 0.9,
                    ITEM_MOD_STAMINA_SHORT = 0.3 },
    },
}
for classFile, list in pairs(W) do
    local C = ns.CLASSES[classFile]
    for _, b in ipairs((C and C.builds) or {}) do
        if list[b.key] then b.weights = list[b.key] end
    end
end