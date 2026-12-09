-- LevelGuide: Level-Guide für alle Klassen (WoW Forever)
-- /lg  öffnet/schließt das Fenster  ·  /lg reset  setzt die Position zurück

local ADDON, ns = ...

-- WoW-Forever-Stil: Blizzard-Gold, Logo-Blau, Stein und dunkles Holz
local GOLD   = "|cffffd100"
local ARCANE = "|cff6fb6ff"
local FIRE   = "|cffff8a55"
local FROST  = "|cff7fd0ff"
local GREEN  = "|cff5fdc6a"
local GREY   = "|cffa8a8a8"
local R      = "|r"
local NAME   = ARCANE .. "Level" .. R .. GOLD .. "Guide" .. R

-- Kurzform der Spezialisierung für die Titelleiste
local SPEC_SHORT = {
    MAGE = "Arkan", WARLOCK = "Gebrechen", PRIEST = "Schatten", WARRIOR = "Schutz", PALADIN = "Vergeltung",
    HUNTER = "Tierherrschaft", ROGUE = "Kampf", SHAMAN = "Verstärkung", DRUID = "Wildheit",
}
local function TitleText(classFile)
    local spec = SPEC_SHORT[classFile or ""]
    return NAME .. (spec and (GREY .. "  ·  " .. R .. "|cffffffff" .. spec .. R) or "")
end
-- Gewählter Build (nur für die eigene Klasse; fremde Klassen zeigen ihren Standard-Build)
function ns.ActiveBuild(C)
    if not C or C ~= ns.own or not C.builds then return nil end
    local key = LevelGuideCharDB and LevelGuideCharDB.build
    local def
    for _, b in ipairs(C.builds) do
        if b.key == key then return b end
        if b.default then def = b end
    end
    return def or C.builds[1]
end

-- Übernimmt Talentziel, Reihenfolge und Kurzname des gewählten Builds in die Klassendaten
function ns.ApplyBuild()
    local C, cf = ns.own, ns.ownClass
    if not C or not C.builds then return end
    if not C._base then
        C._base = { target = C.target, talentOrder = C.talentOrder, short = SPEC_SHORT[cf] }
    end
    local b = ns.ActiveBuild(C)
    C.target = (b and b.target) or C._base.target
    C.talentOrder = (b and b.talentOrder) or C._base.talentOrder
    SPEC_SHORT[cf] = (b and b.short) or C._base.short
end

-- Tipps eines Abschnitts, beim eigenen Charakter passend zum Build
function ns.BandTips(C, index, band)
    local b = ns.ActiveBuild(C)
    if b and b.tips and b.tips[index] then return b.tips[index] end
    return band.tips or {}
end

-- Item-Listen passend zur Fraktion des eingeloggten Charakters
function ns.BandsOf(C, faction)
    if not C then return ns.GENERIC_BANDS end
    local ally = (faction or ns.faction) == "Alliance"
    local b = ns.ActiveBuild(C)
    if b and b.bands then
        if ally and b.bandsAlliance then return b.bandsAlliance end
        return b.bands
    end
    if ally and C.bandsAlliance then return C.bandsAlliance end
    return C.bands or ns.GENERIC_BANDS
end

local function ClassColor(classFile)
    local c = RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile or ""]
    if c and c.colorStr then return "|c" .. c.colorStr end
    if c then return string.format("|cff%02x%02x%02x", c.r * 255, c.g * 255, c.b * 255) end
    return "|cffffffff"
end

local DEFAULTS = { minimapAngle = 210, showMinimap = true }

local frame, rows, viewIndex, pinned = nil, {}, nil, false
local lastBand

-- Kompatibilität: moderne Clients haben viele Item-Funktionen nach C_Item verschoben
local C_Item = C_Item or {}
local GetItemInfo = C_Item.GetItemInfo or GetItemInfo
local GetItemInfoInstant = C_Item.GetItemInfoInstant or GetItemInfoInstant
local GetItemIcon = C_Item.GetItemIconByID or GetItemIcon
local GetItemQualityColor = C_Item.GetItemQualityColor or GetItemQualityColor

----------------------------------------------------------------------
-- Hilfsfunktionen
----------------------------------------------------------------------
local function Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage(NAME .. ": " .. msg)
end

local function BandIndexForLevel(level)
    for i, b in ipairs(ns.BANDS) do
        if level >= b.min and level <= b.max then return i end
    end
    return #ns.BANDS
end

local function TalentTotal(level)
    if level < 10 then return 0 end
    return math.min(level - 9, 51)
end

-- Punkte pro Talentbaum (Magier: 1 = Arkan, 2 = Feuer, 3 = Frost)
-- GetTalentTabInfo liefert je nach Client-Version andere Rückgabewerte.
-- Talent-Funktionen können in neueren Clients in C_SpecializationInfo / C_Talent liegen
local function TalentAPI(name)
    if _G[name] then return _G[name] end
    for _, ns2 in ipairs({ "C_SpecializationInfo", "C_Talent", "C_TalentInfo" }) do
        local t = _G[ns2]
        if type(t) == "table" and type(t[name]) == "function" then return t[name] end
    end
    return nil
end
local GetTalentTabInfo = TalentAPI("GetTalentTabInfo")
local GetNumTalents = TalentAPI("GetNumTalents")
local GetTalentInfo = TalentAPI("GetTalentInfo")
local UnitCharacterPoints = UnitCharacterPoints
if not UnitCharacterPoints and GetNumUnspentTalents then
    UnitCharacterPoints = function() return GetNumUnspentTalents() end
end

-- Neuer Weg (WoW Forever): C_SpecializationInfo.GetTalentInfo(query) liefert eine Tabelle
local CSI = C_SpecializationInfo
local function RankOf(info)
    if type(info) ~= "table" then return nil end
    local r = info.rank or info.currentRank or info.pointsSpent or info.ranksPurchased
    if r == nil and info.selected ~= nil then r = info.selected and 1 or 0 end
    return tonumber(r)
end
local queryShape -- welche Abfrageform funktioniert, wird einmal ermittelt
local function ActiveGroup()
    local f = GetActiveTalentGroup or (CSI and CSI.GetActiveSpecGroup) or GetActiveSpecGroup
    local ok, g = pcall(f or function() return 1 end)
    return (ok and tonumber(g)) or 1
end
local SHAPES = {
    function(tab, i) return { specializationIndex = tab, talentIndex = i, groupIndex = ActiveGroup(), isInspect = false, isPet = false, target = "player" } end,
    function(tab, i) return { specializationIndex = tab, talentIndex = i, groupIndex = ActiveGroup() } end,
    function(tab, i) return { specializationIndex = tab, talentIndex = i } end,
    function(tab, i) return { tabIndex = tab, talentIndex = i } end,
    function(tab, i) return { specIndex = tab, index = i } end,
    function(tab, i) return { tier = math.floor((i - 1) / 4) + 1, column = ((i - 1) % 4) + 1, specializationIndex = tab, groupIndex = 1 } end,
}
local function NewSpent(tab)
    if not (CSI and CSI.GetTalentInfo) then return nil end
    local shapes = queryShape and { SHAPES[queryShape] } or SHAPES
    for si, make in ipairs(shapes) do
        local sum, hits = 0, 0
        for i = 1, 44 do
            local ok, info = pcall(CSI.GetTalentInfo, make(tab, i))
            local r = ok and RankOf(info)
            if r then sum = sum + r; hits = hits + 1 end
        end
        if hits > 0 then
            if not queryShape then
                for k, f in ipairs(SHAPES) do if f == make then queryShape = k end end
            end
            return sum
        end
    end
    return nil
end
ns.DebugTalentQuery = function()
    if not (CSI and CSI.GetTalentInfo) then return "C_SpecializationInfo.GetTalentInfo fehlt" end
    local out = {}
    for si, make in ipairs(SHAPES) do
        local ok, info = pcall(CSI.GetTalentInfo, make(1, 1))
        local s = "Form " .. si .. ": "
        if not ok then s = s .. "Fehler " .. tostring(info):sub(1, 80)
        elseif type(info) == "table" then
            local kv = {}
            for k, v in pairs(info) do kv[#kv + 1] = tostring(k) .. "=" .. tostring(v) end
            table.sort(kv)
            s = s .. table.concat(kv, ", ")
        else s = s .. tostring(info) end
        out[#out + 1] = s
    end
    return table.concat(out, "\n")
end

-- So macht es Blizzards eigenes Classic-Talentfenster:
-- C_SpecializationInfo.GetSpecializationInfo(tab, inspect, pet, nil, nil, gruppe) -> 7. Wert = verteilte Punkte
local function BlizzSpent(tab)
    if not (CSI and CSI.GetSpecializationInfo) then return nil end
    local ok, _, _, _, _, _, _, points = pcall(CSI.GetSpecializationInfo, tab, false, false, nil, nil, ActiveGroup())
    if ok then return tonumber(points) end
    return nil
end
if GetUnspentTalentPoints then
    UnitCharacterPoints = function()
        local ok, n = pcall(GetUnspentTalentPoints, false, false, ActiveGroup())
        if ok and tonumber(n) then return tonumber(n) end
        return GetNumUnspentTalents and GetNumUnspentTalents() or nil
    end
end

-- Modernes Talentsystem (C_Traits): Knoten einsammeln und nach Teilbaum bzw. Position in drei Bäume teilen
local traitCache, traitTime, traitInfo = nil, 0, ""
local function TraitSpent()
    if GetTime and traitCache and GetTime() - traitTime < 1 then return traitCache end
    traitCache = nil
    if not (C_ClassTalents and C_ClassTalents.GetActiveConfigID and C_Traits and C_Traits.GetConfigInfo) then
        traitInfo = "C_ClassTalents/C_Traits fehlt"
        return nil
    end
    local configID = C_ClassTalents.GetActiveConfigID()
    if not configID then traitInfo = "keine aktive Konfiguration"; return nil end
    local cfg = C_Traits.GetConfigInfo(configID)
    if not cfg or not cfg.treeIDs then traitInfo = "keine Bäume"; return nil end
    local groups, nodesTotal, bought = {}, 0, 0
    local byTree = #cfg.treeIDs >= 3
    for ti, treeID in ipairs(cfg.treeIDs) do
        for _, nodeID in ipairs(C_Traits.GetTreeNodes(treeID) or {}) do
            local n = C_Traits.GetNodeInfo(configID, nodeID)
            if n and n.ID and n.ID ~= 0 then
                nodesTotal = nodesTotal + 1
                local rank = n.ranksPurchased or n.activeRank or n.currentRank or 0
                local key = byTree and ("T" .. ti) or (n.subTreeID and n.subTreeID ~= 0 and ("S" .. n.subTreeID)) or nil
                if not key then key = "X" .. math.floor((n.posX or 0) / 1) end
                local g = groups[key] or { pts = 0, x = 0, cnt = 0 }
                g.pts = g.pts + rank
                g.x = g.x + (n.posX or ti * 1000)
                g.cnt = g.cnt + 1
                groups[key] = g
                bought = bought + rank
            end
        end
    end
    -- Gruppen zu drei Bäumen zusammenfassen: nach durchschnittlicher X-Position sortieren
    local list = {}
    for k, g in pairs(groups) do g.key = k; g.avg = g.x / math.max(g.cnt, 1); list[#list + 1] = g end
    table.sort(list, function(a, b) return a.avg < b.avg end)
    local res = { 0, 0, 0 }
    if #list >= 3 and (byTree or list[1].key:sub(1, 1) == "S") then
        for i = 1, #list do res[math.min(i, 3)] = res[math.min(i, 3)] + list[i].pts end
    elseif #list > 0 then
        -- nur Positionen: Bereich in Drittel teilen
        local minX, maxX = list[1].avg, list[#list].avg
        local span = math.max(maxX - minX, 1)
        for _, g in ipairs(list) do
            local idx = math.min(3, math.floor((g.avg - minX) / span * 3) + 1)
            res[idx] = res[idx] + g.pts
        end
    end
    traitInfo = "Konfig " .. configID .. ", Bäume " .. #cfg.treeIDs .. ", Knoten " .. nodesTotal .. ", gekauft " .. bought ..
                ", Gruppen " .. #list .. " -> " .. res[1] .. "/" .. res[2] .. "/" .. res[3]
    if nodesTotal == 0 then return nil end
    traitCache, traitTime = res, (GetTime and GetTime() or 0)
    return res
end
ns.TraitDebug = function() TraitSpent(); return traitInfo end

local function SpentPoints(tab)
    local tr = TraitSpent()
    if tr then return tr[tab] end
    local b = BlizzSpent(tab)
    if b and b > 0 then return b end
    local n = NewSpent(tab)
    if n then return n end
    if GetTalentTabInfo then
        local ok, a, b, c, d, e = pcall(GetTalentTabInfo, tab)
        if ok and type(a) == "table" then
            return tonumber(a.pointsSpent or a.points or a.spent)
        end
        if ok then
            if type(a) == "number" and tonumber(e) then return tonumber(e) end -- id, name, desc, icon, points
            if tonumber(c) then return tonumber(c) end                          -- name, icon, points
        end
    end
    -- Ausweichweg: Ränge aller Talente im Baum aufsummieren
    if GetNumTalents and GetTalentInfo then
        local ok, num = pcall(GetNumTalents, tab)
        if ok and type(num) == "number" and num > 0 then
            local sum = 0
            for i = 1, num do
                local ok2, _, _, _, _, rank = pcall(GetTalentInfo, tab, i)
                if ok2 and tonumber(rank) then sum = sum + tonumber(rank) end
            end
            return sum
        end
    end
    return nil
end

local function FreePoints()
    if UnitCharacterPoints then
        local ok, n = pcall(UnitCharacterPoints, "player")
        if ok and type(n) == "number" then return n end
    end
    return nil
end

local function ItemIcon(id)
    if GetItemInfoInstant then
        local _, _, _, _, icon = GetItemInfoInstant(id)
        if icon then return icon end
    end
    if GetItemIcon then
        local icon = GetItemIcon(id)
        if icon then return icon end
    end
    return "Interface\\Icons\\INV_Misc_QuestionMark"
end

local function RequestItem(id)
    if C_Item and C_Item.RequestLoadItemDataByID then
        C_Item.RequestLoadItemDataByID(id)
    end
end

-- Name, Qualität, Gegenstandsstufe (nil, solange der Client das Item noch nicht kennt)
local function ItemData(id)
    local name, _, quality, ilvl = GetItemInfo(id)
    if not name then RequestItem(id) end
    return name, quality, ilvl
end

local function QualityColor(quality)
    if quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality] and ITEM_QUALITY_COLORS[quality].hex then
        return ITEM_QUALITY_COLORS[quality].hex
    end
    if quality and GetItemQualityColor then
        local _, _, _, hex = GetItemQualityColor(quality)
        if hex then return "|c" .. hex end
    end
    return "|cffffffff"
end

----------------------------------------------------------------------
-- Werte-Bewertung (Gewichtung pro Klasse in Classes.lua)
----------------------------------------------------------------------
local GetItemStatsF = C_Item.GetItemStats or GetItemStats
local EquipItem = C_Item.EquipItemByName or EquipItemByName

-- Gewichtung: Zaubermacht und Trefferwertung zählen am meisten, Intelligenz knapp dahinter
local WEIGHTS = {
    ITEM_MOD_SPELL_POWER_SHORT = 1.0,
    ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0,
    ITEM_MOD_INTELLECT_SHORT = 0.8,
    ITEM_MOD_HIT_SPELL_RATING_SHORT = 1.0,
    ITEM_MOD_HIT_RATING_SHORT = 0.9,
    ITEM_MOD_CRIT_SPELL_RATING_SHORT = 0.8,
    ITEM_MOD_CRIT_RATING_SHORT = 0.7,
    ITEM_MOD_MANA_REGENERATION_SHORT = 1.0,
    ITEM_MOD_SPIRIT_SHORT = 0.3,
    ITEM_MOD_STAMINA_SHORT = 0.3,
}
local SHORT = {
    { "Stä",  { "ITEM_MOD_STRENGTH_SHORT" } },
    { "Bew",  { "ITEM_MOD_AGILITY_SHORT" } },
    { "AK",   { "ITEM_MOD_ATTACK_POWER_SHORT" } },
    { "Int",  { "ITEM_MOD_INTELLECT_SHORT" } },
    { "ZM",   { "ITEM_MOD_SPELL_POWER_SHORT", "ITEM_MOD_SPELL_DAMAGE_DONE_SHORT" } },
    { "Krit", { "ITEM_MOD_CRIT_SPELL_RATING_SHORT", "ITEM_MOD_CRIT_RATING_SHORT" } },
    { "Tref", { "ITEM_MOD_HIT_SPELL_RATING_SHORT", "ITEM_MOD_HIT_RATING_SHORT" } },
    { "Heil", { "ITEM_MOD_SPELL_HEALING_DONE_SHORT" } },
    { "MP5",  { "ITEM_MOD_MANA_REGENERATION_SHORT" } },
    { "Vert", { "ITEM_MOD_DEFENSE_SKILL_RATING_SHORT" } },
    { "Ausd", { "ITEM_MOD_STAMINA_SHORT" } },
    { "DPS",  { "ITEM_MOD_DAMAGE_PER_SECOND_SHORT" } },
}

local function Stats(link)
    if not link or not GetItemStatsF then return nil end
    local ok, s = pcall(GetItemStatsF, link)
    if ok and type(s) == "table" then return s end
    return nil
end

-- Gewichtung: eigener Build (falls er eigene Werte hat), sonst Klasse, sonst Zauberer-Standard
function ns.WeightsOf(C)
    local b = C and ns.ActiveBuild(C)
    return (b and b.weights) or (C and C.weights) or WEIGHTS
end

-- Waffen-DPS: zählt für Nahkämpfer viel, für Zauberer nur beim Zauberstab, für Druiden (Gestalten) nicht
local RANGED_LOC = { INVTYPE_RANGED = true, INVTYPE_RANGEDRIGHT = true, INVTYPE_THROWN = true }
function ns.DpsWeight(C, equipLoc)
    if not C or C == ns.CLASSES.DRUID then return 0 end
    local w = ns.WeightsOf(C)
    local melee = math.max(w.ITEM_MOD_STRENGTH_SHORT or 0, w.ITEM_MOD_AGILITY_SHORT or 0)
    local ranged = RANGED_LOC[equipLoc or ""]
    if melee < 0.6 then return (equipLoc == "INVTYPE_RANGEDRIGHT") and 2 or 0 end
    if C == ns.CLASSES.HUNTER then return ranged and melee * 5 or melee * 1.5 end
    return ranged and melee or melee * 5
end

-- Wertung eines Items; C = Klasse (Standard: angezeigte Klasse), link für den DPS-Anteil
local function Score(stats, link, C)
    if not stats then return 0 end
    C = C or ns.C
    local sum = 0
    for k, w in pairs(ns.WeightsOf(C)) do sum = sum + (stats[k] or 0) * w end
    local dps = stats.ITEM_MOD_DAMAGE_PER_SECOND_SHORT
    if dps and link then
        local _, _, _, equipLoc = GetItemInfoInstant(link)
        sum = sum + dps * ns.DpsWeight(C, equipLoc)
    end
    return sum
end

local function StatValue(stats, keys)
    local v = 0
    for _, k in ipairs(keys) do v = v + ((stats and stats[k]) or 0) end
    return v
end

-- Kurzer Text mit den Unterschieden, z. B. "+5 Int, +8 ZM"
local function DeltaText(new, old)
    local parts = {}
    for _, e in ipairs(SHORT) do
        local d = StatValue(new, e[2]) - StatValue(old, e[2])
        if math.abs(d) >= 0.05 then
            local num = (d == math.floor(d)) and tostring(d) or string.format("%.1f", d)
            parts[#parts + 1] = (d > 0 and "+" or "") .. num .. " " .. e[1]
        end
    end
    return table.concat(parts, ", ")
end

-- Bewertet das schwächste getragene Teil in den angegebenen Plätzen
local function EquippedWorst(slots, C)
    local worstScore, worstStats, worstIlvl, empty, worstLink
    for _, slot in ipairs(slots) do
        local link = GetInventoryItemLink("player", slot)
        if not link then
            empty = true
        else
            local st = Stats(link)
            local sc = Score(st, link, C)
            if not worstScore or sc < worstScore then
                worstScore, worstStats, worstLink = sc, st, link
                local _, _, _, il = GetItemInfo(link)
                worstIlvl = il or 0
            end
        end
    end
    return empty, worstScore or 0, worstStats, worstIlvl or 0, worstLink
end

-- Vergleicht ein Item (Link) mit dem Getragenen. Rückgabe: istBesser, Text
local function CompareLink(link, slots)
    local newStats = Stats(link)
    local newScore = Score(newStats, link)
    local empty, oldScore, oldStats, oldIlvl = EquippedWorst(slots)
    if empty then return true, "Slot leer" end
    if newScore > 0 or oldScore > 0 then
        if newScore > oldScore + 0.5 then
            local d = DeltaText(newStats, oldStats)
            return true, d ~= "" and d or ("+" .. math.floor(newScore - oldScore + 0.5) .. " Wertung")
        end
        return false, "Getragenes ist besser"
    end
    local _, _, _, newIlvl = GetItemInfo(link)
    if (newIlvl or 0) > oldIlvl then return true, "Stufe " .. oldIlvl .. " > " .. newIlvl end
    return false, "Getragenes ist gleich gut"
end

local function IsDone(id)
    return LevelGuideCharDB and LevelGuideCharDB.done and LevelGuideCharDB.done[id]
end

-- Fortschrittsbalken mit Prozentzahl in der Mitte (Fenster und Kompakt-Leiste)
function ns.CreateProgressBar(parent)
    local bar = CreateFrame("StatusBar", nil, parent, "BackdropTemplate")
    bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
    bar:SetMinMaxValues(0, 100)
    bar:SetValue(0)
    local bg = bar:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0.12, 0.1, 0.07, 0.9)
    if bar.SetBackdrop then
        bar:SetBackdrop({ edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
        bar:SetBackdropBorderColor(0.72, 0.58, 0.22, 0.8)
    end
    bar.text = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    bar.text:SetPoint("CENTER", 0, 0)
    return bar
end

-- Anteil der abgehakten Teile einer Liste; doppelte IDs (zwei gleiche Ringe) zählen einmal
local function ListProgress(items)
    local seen, total, done = {}, 0, 0
    for _, item in ipairs(items or {}) do
        if not seen[item.id] then
            seen[item.id] = true
            total = total + 1
            if IsDone(item.id) then done = done + 1 end
        end
    end
    return done, total
end

function ns.SetProgress(bar, items)
    local done, total = ListProgress(items)
    if total == 0 then bar:Hide(); return false end
    local pct = math.floor(done * 100 / total + 0.5)
    bar:SetValue(pct)
    if pct >= 100 then
        bar:SetStatusBarColor(0.25, 0.8, 0.3, 0.95)
    else
        bar:SetStatusBarColor(0.85, 0.65, 0.15, 0.95)
    end
    bar.text:SetText(pct .. " %")
    bar:Show()
    return true
end

-- Ausrüstungs-Check pro Listeneintrag. Rückgabe: Text, istUpgrade
local function GearStatus(item)
    for _, slot in ipairs(item.slots) do
        if GetInventoryItemID("player", slot) == item.id then
            return GREEN .. "Angelegt" .. R, false
        end
    end
    if IsDone(item.id) then return GREY .. "Abgehakt" .. R, false end
    local _, link = GetItemInfo(item.id)
    if not link then return GREY .. "lädt ..." .. R, false end
    local better, text = CompareLink(link, item.slots)
    if better then return GOLD .. "Upgrade: " .. text .. R, true end
    return GREY .. text .. R, false
end

----------------------------------------------------------------------
-- Fundort auf der Karte
----------------------------------------------------------------------
local mapIdCache = {}

-- Sucht die Karten-ID einer Zone anhand ihres Namens (deutsch oder englisch)
local function FindMapID(names)
    local key = table.concat(names, "|")
    if mapIdCache[key] ~= nil then return mapIdCache[key] or nil end
    local found = false
    if C_Map and C_Map.GetMapInfo then
        local wanted = {}
        for _, n in ipairs(names) do wanted[n:lower()] = true end
        for id = 1, 3000 do
            local info = C_Map.GetMapInfo(id)
            if info and info.name and wanted[info.name:lower()] then
                -- Zonen (mapType 3) bevorzugen, Städte (mapType 3/4/5) sind auch ok
                if not found or info.mapType == 3 then found = id end
                if info.mapType == 3 then break end
            end
        end
    end
    mapIdCache[key] = found
    return found or nil
end

local function FindLocation(src)
    if not src then return nil end
    local side = ns.viewFaction or ns.faction
    for _, loc in ipairs(ns.SOURCE_LOCS or {}) do
        if src:find(loc.find, 1, true) and (not loc.faction or loc.faction == side) then return loc end
    end
    -- Rückfall: Zonenname aus der Quelle lesen, "(Zone)" oder "Zone: Boss", und im Client nach der Karte suchen
    local zone = src:match("%(([^%)]+)%)") or src:match("^([^:]+):")
    if zone and not zone:find("Quest") and not zone:find("Hergestellt") and not zone:find("Händler") then
        local z = zone:gsub("^Excavation Site: ", "")
        return { label = z, zones = { z, (z:gsub("^City of ", "")), (z:gsub("^The ", "")) } }
    end
    return nil
end

function ns.ShowSource(item)
    local loc = FindLocation(item.src)
    local name = GetItemInfo(item.id) or ("Item " .. item.id)
    if not loc then
        Print("Für " .. GOLD .. name .. R .. " ist noch kein Ort hinterlegt. Quelle: " .. (item.src or "unbekannt"))
        return
    end
    local mapID
    if loc.map and C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(loc.map) then
        mapID = loc.map
    else
        mapID = FindMapID(loc.zones)
    end
    if not mapID then
        Print("Zone für " .. GOLD .. loc.label .. R .. " nicht gefunden (" .. table.concat(loc.zones, " / ") .. ").")
        return
    end

    if loc.x and loc.y and C_Map.SetUserWaypoint and UiMapPoint then
        local point = UiMapPoint.CreateFromCoordinates(mapID, loc.x / 100, loc.y / 100)
        C_Map.SetUserWaypoint(point)
        if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
            C_SuperTrack.SetSuperTrackedUserWaypoint(true)
        end
        Print(GOLD .. name .. R .. ": Wegpunkt gesetzt bei " .. loc.label .. " (" .. loc.x .. ", " .. loc.y .. ").")
    else
        Print(GOLD .. name .. R .. ": " .. loc.label .. ". Genaue Koordinaten fehlen noch, die Zonenkarte ist geöffnet.")
    end

    if OpenWorldMap then
        OpenWorldMap(mapID)
    elseif WorldMapFrame then
        if not WorldMapFrame:IsShown() then ToggleWorldMap() end
        WorldMapFrame:SetMapID(mapID)
    end
end

----------------------------------------------------------------------
-- Fenster
----------------------------------------------------------------------
-- Knopf im WoW-Forever-Stil: dunkles Holz, goldener Rand, beim Überfahren heller
local BTN_BORDER = { 0.72, 0.58, 0.22 }
local function ArcaneButton(parent)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    if b.SetBackdrop then
        b:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8x8",
            edgeFile = "Interface\\Buttons\\WHITE8x8",
            edgeSize = 1,
        })
        b:SetBackdropColor(0.16, 0.11, 0.06, 0.95)
        b:SetBackdropBorderColor(BTN_BORDER[1], BTN_BORDER[2], BTN_BORDER[3], 1)
    end
    b:SetNormalFontObject("GameFontNormalSmall")
    b:SetHighlightFontObject("GameFontHighlightSmall")
    b:SetDisabledFontObject("GameFontDisableSmall")
    local hl = b:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetColorTexture(1, 0.82, 0, 0.15)
    b:HookScript("OnEnter", function(self)
        if self.SetBackdropBorderColor then self:SetBackdropBorderColor(1, 0.82, 0, 1) end
    end)
    b:HookScript("OnLeave", function(self)
        if self.SetBackdropBorderColor then self:SetBackdropBorderColor(BTN_BORDER[1], BTN_BORDER[2], BTN_BORDER[3], 1) end
    end)
    b:HookScript("OnDisable", function(self) self:SetAlpha(0.4) end)
    b:HookScript("OnEnable", function(self) self:SetAlpha(1) end)
    return b
end

local function CreateRow(parent, index)
    local row = CreateFrame("Frame", nil, parent)
    row:SetSize(400, 44)
    -- abwechselnd getönter Hintergrund mit goldenem Akzentstreifen
    row.bg = row:CreateTexture(nil, "BACKGROUND")
    row.bg:SetAllPoints()
    row.bg:SetColorTexture(0.55, 0.45, 0.25, (index % 2 == 0) and 0.06 or 0.13)
    row.accent = row:CreateTexture(nil, "BORDER")
    row.accent:SetPoint("TOPLEFT")
    row.accent:SetPoint("BOTTOMLEFT")
    row.accent:SetWidth(2)
    row.accent:SetColorTexture(0.72, 0.58, 0.22, 0.8)

    local btn = CreateFrame("Button", nil, row)
    btn:SetSize(36, 36)
    btn:SetPoint("LEFT", 8, 0)
    btn.icon = btn:CreateTexture(nil, "ARTWORK")
    btn.icon:SetAllPoints()
    btn.border = btn:CreateTexture(nil, "OVERLAY")
    btn.border:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
    btn.border:SetBlendMode("ADD")
    btn.border:SetSize(64, 64)
    btn.border:SetPoint("CENTER")
    btn.border:SetVertexColor(1, 0.82, 0.3, 0.5)
    btn:SetScript("OnEnter", function(self)
        if not self.itemId then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        if GameTooltip.SetItemByID then
            GameTooltip:SetItemByID(self.itemId)
        else
            GameTooltip:SetHyperlink("item:" .. self.itemId)
        end
        if self.src then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine("Quelle: " .. self.src, 1, 0.82, 0, true)
        end
        GameTooltip:AddLine("Klick: Karte · Shift-Klick: Link · Rechtsklick: abhaken", 0.6, 0.6, 0.6, true)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    -- Klick: Fundort auf der Karte · Shift-Klick: Item-Link in den Chat · Rechtsklick: abhaken
    btn:SetScript("OnClick", function(self, button)
        if button == "RightButton" and self.itemId then
            local done = LevelGuideCharDB.done
            done[self.itemId] = not done[self.itemId] or nil
            -- von Hand wieder in die Liste genommen: nicht erneut automatisch abhaken
            LevelGuideCharDB.noAuto = LevelGuideCharDB.noAuto or {}
            LevelGuideCharDB.noAuto[self.itemId] = (not done[self.itemId]) or nil
            local name = GetItemInfo(self.itemId) or ("Item " .. self.itemId)
            Print(GOLD .. name .. R .. (done[self.itemId] and " abgehakt." or " wieder in der Liste."))
            ns.Refresh()
        elseif IsModifiedClick and IsModifiedClick("CHATLINK") and self.itemId then
            local _, link = GetItemInfo(self.itemId)
            if link then ChatEdit_InsertLink(link) end
        elseif self.item then
            ns.ShowSource(self.item)
        end
    end)
    row.btn = btn

    local map = ArcaneButton(row)
    map:SetSize(56, 18)
    map:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -4, 2)
    map:SetText("Karte")
    map:SetScript("OnClick", function() if btn.item then ns.ShowSource(btn.item) end end)
    row.map = map

    row.part = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    row.part:SetPoint("TOPLEFT", btn, "TOPRIGHT", 8, 1)
    row.part:SetTextColor(0.7, 0.7, 0.7)

    row.status = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    row.status:SetPoint("TOPRIGHT", row, "TOPRIGHT", -4, 1)
    row.status:SetJustifyH("RIGHT")

    row.name = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    row.name:SetPoint("TOPLEFT", row.part, "BOTTOMLEFT", 0, -2)
    row.name:SetPoint("RIGHT", row, "RIGHT", -4, 0)
    row.name:SetJustifyH("LEFT")
    row.name:SetWordWrap(false)

    row.src = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.src:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -2)
    row.src:SetPoint("RIGHT", row, "RIGHT", -64, 0)
    row.src:SetJustifyH("LEFT")
    row.src:SetWordWrap(false)
    row.src:SetTextColor(0.85, 0.82, 0.74)

    rows[index] = row
    return row
end

local function CreateMainFrame()
    local f = CreateFrame("Frame", "LevelGuideFrame", UIParent, "BackdropTemplate")
    f:SetSize(460, 640)
    -- WoW-Forever-Stil: klassischer Dialograhmen aus Stein, dunkler Grund, Kopfleiste im Logo-Blau
    if f.SetBackdrop then
        f:SetBackdrop({
            bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
            edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
            tile = true, tileSize = 32, edgeSize = 24,
            insets = { left = 6, right = 6, top = 6, bottom = 6 },
        })
        f:SetBackdropColor(1, 1, 1, 0.97)
        f:SetBackdropBorderColor(1, 1, 1, 1)
    end
    local head = f:CreateTexture(nil, "BACKGROUND", nil, 1)
    head:SetPoint("TOPLEFT", 6, -6)
    head:SetPoint("TOPRIGHT", -6, -6)
    head:SetHeight(96)
    head:SetTexture("Interface\\Buttons\\WHITE8x8")
    if head.SetGradient and CreateColor then
        pcall(head.SetGradient, head, "VERTICAL", CreateColor(0, 0, 0, 0), CreateColor(0.1, 0.25, 0.5, 0.5))
    else
        head:SetVertexColor(0.1, 0.25, 0.5, 0.35)
    end
    local glow = f:CreateTexture(nil, "BACKGROUND", nil, 2)
    glow:SetPoint("TOPLEFT", 8, -29)
    glow:SetPoint("TOPRIGHT", -8, -29)
    glow:SetHeight(1)
    glow:SetColorTexture(1, 0.82, 0, 0.6)
    -- Titelleiste: dunkles Band mit feiner Goldkante unten
    local bar = f:CreateTexture(nil, "BACKGROUND", nil, 2)
    bar:SetPoint("TOPLEFT", 7, -7)
    bar:SetPoint("BOTTOMRIGHT", glow, "TOPRIGHT", 0, 0)
    bar:SetTexture("Interface\\Buttons\\WHITE8x8")
    if bar.SetGradient and CreateColor then
        pcall(bar.SetGradient, bar, "VERTICAL", CreateColor(0.02, 0.05, 0.12, 0.85), CreateColor(0.08, 0.16, 0.32, 0.85))
    else
        bar:SetVertexColor(0.05, 0.1, 0.2, 0.8)
    end

    local logo = f:CreateTexture(nil, "ARTWORK")
    logo:SetTexture("Interface\\AddOns\\LevelGuide\\Media\\minimap")
    logo:SetSize(20, 20)
    logo:SetPoint("TOP", f, "TOP", -96, -4)

    f.close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    f.close:SetPoint("TOPRIGHT", 0, 0)
    f.close:SetScript("OnClick", function() f:Hide() end)

    -- Klassenauswahl oben rechts: erst Fraktion, beim Drüberfahren klappt die Klassenliste daneben auf
    f.classBtn = ArcaneButton(f)
    f.classBtn:SetSize(116, 18)
    f.classBtn:SetPoint("RIGHT", f.close, "LEFT", -2, 0)
    local function MenuFrame(w, h)
        local m = CreateFrame("Frame", nil, f, "BackdropTemplate")
        m:SetSize(w, h)
        m:SetFrameStrata("DIALOG")
        if m.SetBackdrop then
            m:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
            m:SetBackdropColor(0.06, 0.05, 0.04, 0.97)
            m:SetBackdropBorderColor(0.72, 0.58, 0.22, 1)
        end
        m:Hide()
        return m
    end
    local FACTIONS = {
        { key = "Horde", label = "|cffff4040" .. "Horde" .. R },
        { key = "Alliance", label = "|cff4a9eff" .. "Allianz" .. R },
    }
    local menu = MenuFrame(112, #FACTIONS * 19 + 8)
    menu:SetPoint("TOPRIGHT", f.classBtn, "BOTTOMRIGHT", 0, -2)
    local sub = MenuFrame(112, #ns.CLASS_ORDER * 19 + 8)
    local subButtons, subFaction = {}, nil
    for i, cf in ipairs(ns.CLASS_ORDER) do
        local b = ArcaneButton(sub)
        b:SetSize(104, 17)
        b:SetPoint("TOP", sub, "TOP", 0, -4 - (i - 1) * 19)
        b:SetScript("OnClick", function()
            sub:Hide(); menu:Hide()
            ns.ApplyClass(cf, nil, subFaction)
        end)
        subButtons[cf] = b
    end
    local function ShowSub(anchor, faction)
        subFaction = faction
        for cf, b in pairs(subButtons) do
            local C = ns.CLASSES[cf]
            local has = (faction == "Alliance" and C.bandsAlliance) or C.bands or cf == "MAGE"
            local cur = (cf == ns.viewClass and faction == ns.viewFaction)
            b:SetText((cur and "|cffffd100» " .. R or "") .. ClassColor(cf) .. ns.CLASS_NAMES[cf] .. R
                .. (has and "" or GREY .. " (leer)" .. R))
        end
        sub:ClearAllPoints()
        sub:SetPoint("TOPRIGHT", anchor, "TOPLEFT", -4, 4) -- links daneben, damit es im Fenster bleibt
        sub:Show()
    end
    menu.buttons = {}
    for i, fa in ipairs(FACTIONS) do
        local b = ArcaneButton(menu)
        b:SetSize(104, 17)
        b:SetPoint("TOP", menu, "TOP", 0, -4 - (i - 1) * 19)
        b.faction = fa
        b:HookScript("OnEnter", function(self) ShowSub(self, fa.key) end)
        b:SetScript("OnClick", function(self) ShowSub(self, fa.key) end)
        menu.buttons[i] = b
    end
    local function OpenMenu()
        for _, b in ipairs(menu.buttons) do
            local fa = b.faction
            b:SetText(GREY .. "<  " .. R .. fa.label .. (fa.key == ns.faction and GREY .. " (du)" .. R or ""))
        end
        sub:Hide()
        menu:Show()
    end
    -- Menü schließt sich, wenn die Maus eine Weile weder über Knopf, Menü noch Klassenliste ist
    local away = 0
    menu:SetScript("OnUpdate", function(self, elapsed)
        if self:IsMouseOver() or sub:IsMouseOver() or f.classBtn:IsMouseOver() then
            away = 0
        else
            away = away + elapsed
            if away > 0.8 then away = 0; sub:Hide(); self:Hide() end
        end
    end)
    menu:SetScript("OnHide", function() sub:Hide() end)
    f.classBtn:SetScript("OnClick", function()
        if menu:IsShown() then menu:Hide() else OpenMenu() end
    end)
    f.classBtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
        GameTooltip:AddLine("Fraktion und Klasse wählen")
        GameTooltip:AddLine("Zeigt Ausrüstung, Talentziel und Tipps einer anderen Klasse oder Fraktion.", 0.7, 0.7, 0.7, true)
        GameTooltip:AddLine("* = nicht deine eigene Klasse/Fraktion", 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    f.classBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    f:SetPoint("CENTER")
    f:SetMovable(true)
    f:EnableMouse(true)
    f:SetClampedToScreen(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetFrameStrata("HIGH")
    f:Hide()
    tinsert(UISpecialFrames, "LevelGuideFrame") -- mit ESC schließen

    f.title = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    f.title:SetPoint("TOP", f, "TOP", 0, -12)
    logo:ClearAllPoints()
    logo:SetSize(18, 18)
    logo:SetPoint("RIGHT", f.title, "LEFT", -5, 0)
    f.title:SetText(TitleText(ns.viewClass))

    -- Optik: kleiner / größer, Kompakt-Leiste; Shift + Mausrad = Transparenz
    local function look(dScale)
        LevelGuideDB.scale = math.max(0.6, math.min(1.5, (LevelGuideDB.scale or 1) + dScale))
        ns.ApplyLook()
    end
    f.smaller = ArcaneButton(f)
    f.smaller:SetSize(22, 18)
    f.smaller:SetPoint("TOPLEFT", 10, -8)
    f.smaller:SetText("-")
    f.smaller:SetScript("OnClick", function() look(-0.1) end)
    f.bigger = ArcaneButton(f)
    f.bigger:SetSize(22, 18)
    f.bigger:SetPoint("LEFT", f.smaller, "RIGHT", 2, 0)
    f.bigger:SetText("+")
    f.bigger:SetScript("OnClick", function() look(0.1) end)
    f.miniBtn = ArcaneButton(f)
    f.miniBtn:SetSize(52, 18)
    f.miniBtn:SetPoint("LEFT", f.bigger, "RIGHT", 4, 0)
    f.miniBtn:SetText("Leiste")
    f.miniBtn:SetScript("OnClick", function() ns.ToggleMini() end)
    f.miniBtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:AddLine("Kompakt-Leiste an/aus")
        GameTooltip:AddLine("-/+: Größe · Shift + Mausrad: Transparenz", 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    f.miniBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    f:EnableMouseWheel(true)
    f:SetScript("OnMouseWheel", function(_, delta)
        if not IsShiftKeyDown() then return end
        LevelGuideDB.alpha = math.max(0.3, math.min(1, (LevelGuideDB.alpha or 1) + delta * 0.1))
        ns.ApplyLook()
    end)

    -- Kopfzeile: Stufenbereich mit Blättern
    f.prev = ArcaneButton(f)
    f.prev:SetSize(28, 22)
    f.prev:SetPoint("TOPLEFT", 14, -32)
    f.prev:SetText("<")
    f.prev:SetScript("OnClick", function() ns.Browse(-1) end)

    f.next = ArcaneButton(f)
    f.next:SetSize(28, 22)
    f.next:SetPoint("TOPRIGHT", -14, -32)
    f.next:SetText(">")
    f.next:SetScript("OnClick", function() ns.Browse(1) end)

    f.band = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    f.band:SetPoint("TOP", f, "TOP", 0, -34)

    f.sub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.sub:SetPoint("TOP", f.band, "BOTTOM", 0, -4)

    f.current = ArcaneButton(f)
    f.current:SetSize(90, 20)
    f.current:SetPoint("TOP", f.sub, "BOTTOM", 0, -4)
    f.current:SetText("Mein Level")
    f.current:SetScript("OnClick", function() pinned = false; viewIndex = nil; ns.Refresh() end)

    -- Abschnittsüberschrift mit goldener Trennlinie
    local function Section(anchor, yOff, text)
        local fs = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        if anchor then
            fs:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, yOff)
        else
            fs:SetPoint("TOPLEFT", 18, yOff)
        end
        fs:SetText(GOLD .. text .. R)
        local line = f:CreateTexture(nil, "ARTWORK")
        line:SetHeight(1)
        line:SetPoint("LEFT", fs, "RIGHT", 8, 0)
        line:SetPoint("RIGHT", f, "RIGHT", -18, 0)
        line:SetColorTexture(1, 0.82, 0, 0.35)
        return fs
    end

    -- Talente: drei Fortschrittsbalken
    f.talentHead = Section(nil, -110, "Talente")
    f.bars = {}
    local barDefs = {
        { "Arkan", 0.76, 0.6, 1 }, { "Feuer", 1, 0.54, 0.33 }, { "Frost", 0.5, 0.82, 1 },
    }
    local prev = f.talentHead
    for i, d in ipairs(barDefs) do
        local bar = CreateFrame("StatusBar", nil, f)
        bar:SetSize(420, 14)
        bar:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, i == 1 and -6 or -4)
        bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
        bar:SetStatusBarColor(d[2], d[3], d[4], 0.9)
        bar:SetMinMaxValues(0, 1)
        local bg = bar:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints()
        bg:SetColorTexture(0.12, 0.1, 0.07, 0.85)
        bar.text = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        bar.text:SetPoint("LEFT", 6, 0)
        bar.name = d[1]
        f.bars[i] = bar
        prev = bar
    end

    f.talents = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.talents:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -5)
    f.talents:SetWidth(420)
    f.talents:SetJustifyH("LEFT")

    -- Tipps
    f.tipHead = Section(f.talents, -12, "Tipps")

    f.tips = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.tips:SetPoint("TOPLEFT", f.tipHead, "BOTTOMLEFT", 0, -4)
    f.tips:SetWidth(420)
    f.tips:SetJustifyH("LEFT")
    f.tips:SetSpacing(3)

    -- Ausrüstung (scrollbar)
    f.gearHead = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    f.gearHead:SetPoint("TOPLEFT", f.tips, "BOTTOMLEFT", 0, -14)
    f.gearHead:SetText(GOLD .. "Beste Ausrüstung" .. R)

    f.doneBtn = ArcaneButton(f)
    f.doneBtn:SetSize(150, 18)
    f.doneBtn:SetPoint("RIGHT", f, "RIGHT", -18, 0)
    f.doneBtn:SetPoint("TOP", f.gearHead, "TOP", 0, 2)
    local gearLine = f:CreateTexture(nil, "ARTWORK")
    gearLine:SetHeight(1)
    gearLine:SetPoint("LEFT", f.gearHead, "RIGHT", 8, 0)
    gearLine:SetPoint("RIGHT", f.doneBtn, "LEFT", -8, 0)
    gearLine:SetColorTexture(1, 0.82, 0, 0.35)
    f.gearLine = gearLine
    -- Fortschritt der angezeigten Liste: Balken mit Prozent in der Mitte (ersetzt die Linie)
    f.progress = ns.CreateProgressBar(f)
    f.progress:SetHeight(14)
    f.progress:SetPoint("LEFT", f.gearHead, "RIGHT", 8, 0)
    f.progress:SetPoint("RIGHT", f.doneBtn, "LEFT", -8, 0)
    f.doneBtn:SetScript("OnClick", function()
        LevelGuideCharDB.showDone = not LevelGuideCharDB.showDone
        ns.Refresh()
    end)

    local scroll = CreateFrame("ScrollFrame", "LevelGuideScroll", f, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", f.gearHead, "BOTTOMLEFT", -4, -6)
    scroll:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -32, 14)
    local child = CreateFrame("Frame", nil, scroll)
    child:SetSize(400, 10)
    scroll:SetScrollChild(child)
    f.scroll, f.child = scroll, child

    f.preHead = child:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    f.preHead:SetText("Pre-Raid-Ausrüstung Level 60")

    f.empty = child:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.empty:SetPoint("TOPLEFT", 4, -4)
    f.empty:SetWidth(390)
    f.empty:SetJustifyH("LEFT")
    if ns.C and ns.C.emptyText then
        f.empty:SetText(GREY .. ns.C.emptyText .. R)
    elseif ns.C and ns.C.hasData then
        f.empty:SetText(GREY .. "Für Stufe 1-9 nennen die Quellen keine Item-Liste. Nimm alles mit Intelligenz mit." .. R)
    else
        f.empty:SetText(GREY .. "Für deine Klasse sind noch keine Item-Listen hinterlegt. Talente, Werte-Vergleich und Beute-Hinweis funktionieren trotzdem." .. R)
    end

    f:SetScript("OnShow", function() pinned = false; viewIndex = nil; ns.Refresh() end)
    return f
end

----------------------------------------------------------------------
-- Quest-Status: steht die Quest im Log oder ist sie schon abgeschlossen?
-- Quest-ID aus SOURCE_LOCS (qid) oder gelernt, sobald die Quest einmal im Log stand.
----------------------------------------------------------------------
local questLog, questDirty = { names = {}, ids = {} }, true
local function ScanQuestLog()
    questDirty = false
    wipe(questLog.names); wipe(questLog.ids)
    local n = (C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetNumQuestLogEntries())
        or (GetNumQuestLogEntries and GetNumQuestLogEntries()) or 0
    for i = 1, n do
        local title, isHeader, qid
        if C_QuestLog and C_QuestLog.GetInfo then
            local info = C_QuestLog.GetInfo(i)
            if info then title, isHeader, qid = info.title, info.isHeader, info.questID end
        elseif GetQuestLogTitle then
            local t, _, _, h, _, _, _, id = GetQuestLogTitle(i)
            title, isHeader, qid = t, h, id
        end
        if title and not isHeader then
            local key = title:lower()
            questLog.names[key] = true
            if qid and qid > 0 then
                questLog.ids[qid] = true
                if LevelGuideDB then
                    LevelGuideDB.questIds = LevelGuideDB.questIds or {}
                    LevelGuideDB.questIds[key] = qid
                end
            end
        end
    end
end
function ns.MarkQuestLogDirty() questDirty = true end

local IsQuestDone = (C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted) or IsQuestFlaggedCompleted

-- Rückgabe: "log", "done" oder nil
function ns.QuestStatus(src)
    if not src or not src:find("^Quest: ") then return nil end
    if questDirty then pcall(ScanQuestLog) end
    local name = (src:match("^Quest: (.-) %([^%(%)]+%)$") or src:match("^Quest: (.+)$") or ""):lower()
    local loc = FindLocation(src)
    local id = (loc and loc.qid) or (LevelGuideDB and LevelGuideDB.questIds and LevelGuideDB.questIds[name])
    if (id and questLog.ids[id]) or questLog.names[name] then return "log" end
    if id and IsQuestDone then
        local ok, done = pcall(IsQuestDone, id)
        if ok and done then return "done" end
    end
    return nil
end

local function FillRow(row, item)
    local name, quality, ilvl = ItemData(item.id)
    row.btn.itemId = item.id
    row.btn.item = item
    row.btn.src = item.src
    row.map:SetShown(item.src ~= nil)
    row.btn.icon:SetTexture(ItemIcon(item.id))
    row.part:SetText(item.part)
    if name then
        row.name:SetText(QualityColor(quality) .. name .. R)
    else
        row.name:SetText(GREY .. "Item " .. item.id .. " lädt ..." .. R)
    end
    local text, upgrade, qstate
    if ns.viewClass and ns.ownClass and ns.viewClass ~= ns.ownClass then
        -- fremde Klasse: kein Vergleich mit deiner eigenen Ausrüstung
        text, upgrade = "", false
    else
        text, upgrade = GearStatus(item)
        -- Quest-Status nur für die eigene Fraktion
        if (ns.viewFaction or ns.faction) == ns.faction then qstate = ns.QuestStatus(item.src) end
    end
    local srcText = item.src or ""
    if qstate == "log" then
        srcText = srcText .. GREEN .. "  · im Questlog" .. R
    elseif qstate == "done" then
        srcText = srcText .. GREY .. "  · Quest erledigt" .. R
    end
    row.src:SetText(srcText)
    row.status:SetText(text)
    -- Akzentstreifen: Gold = Upgrade, Grün = angelegt, Blau = sonst
    if upgrade then
        row.accent:SetColorTexture(1, 0.82, 0, 1)
    elseif text:find("Angelegt") then
        row.accent:SetColorTexture(0.12, 1, 0, 1)
    else
        row.accent:SetColorTexture(0.25, 0.55, 0.9, 0.6)
    end
    -- abgehakt: stark ausgegraut; Quest schon erledigt (Belohnung verpasst oder anders gewählt): leicht ausgegraut
    row:SetAlpha(IsDone(item.id) and 0.45 or (qstate == "done" and not text:find("Angelegt") and 0.6) or 1)
    row:Show()
    return upgrade
end

----------------------------------------------------------------------
-- Dungeon-Planer: welche Dungeons lohnen sich für die aktuelle Liste
----------------------------------------------------------------------
-- Pro Item-Liste (Klasse/Fraktion) gemerkt: welche Quellen Dungeons sind und ab welcher Listen-Stufe sie vorkommen
local dungeonCache = setmetatable({}, { __mode = "k" })
local function DungeonInfo(bands)
    local info = dungeonCache[bands]
    if info then return info end
    info = { names = {}, min = {} }
    local function scan(list, lvl)
        for _, it in ipairs(list or {}) do
            local p = it.src and it.src:match("^([^:]+): ")
            if p and not p:find("Quest") and not p:find("Hergestellt") and not p:find("Händler") and not p:find("Drop") then
                info.names[p] = true
                if not info.min[p] or lvl < info.min[p] then info.min[p] = lvl end
            end
        end
    end
    for _, b in ipairs(bands or {}) do
        for lvl, set in pairs(b.sets or {}) do scan(set, lvl) end
        scan(b.pre60, 60)
    end
    dungeonCache[bands] = info
    return info
end

local function DungeonOf(src)
    if not src then return nil end
    local info = DungeonInfo(ns.BANDS)
    local p = src:match("^([^:]+): ")
    if p and info.names[p] then return p end
    local q = src:match("%(([^%)]+)%)")
    if q and info.names[q] then return q end
    return nil
end

ns.resetDungeons = function() end -- Cache hängt an der jeweiligen Liste, kein Zurücksetzen nötig

-- Dungeon-Empfehlung: zählt offene Teile aus der aktuellen und der nächsten Ausrüstungsliste
local function DungeonTips(refLevel)
    local keys = {}
    for _, b in ipairs(ns.BANDS) do
        for k in pairs(b.sets or {}) do keys[#keys + 1] = k end
    end
    table.sort(keys)
    local cur, nxt
    for _, k in ipairs(keys) do
        if k <= refLevel then cur = k elseif not nxt then nxt = k end
    end
    local function setAt(k)
        if not k then return nil end
        for _, b in ipairs(ns.BANDS) do
            if b.sets and b.sets[k] then return b.sets[k] end
        end
    end
    local info = DungeonInfo(ns.BANDS)
    local count, order, seen = {}, {}, {}
    for _, set in ipairs({ setAt(cur) or {}, setAt(nxt) or {} }) do
        for _, item in ipairs(set) do
            local d = DungeonOf(item.src)
            if d and not seen[item.id] and not IsDone(item.id) then
                seen[item.id] = true
                local text = GearStatus(item)
                if not text:find("Angelegt") and not text:find("Getragenes") then
                    if not count[d] then count[d] = 0; order[#order + 1] = d end
                    count[d] = count[d] + 1
                end
            end
        end
    end
    table.sort(order, function(a, b)
        if count[a] ~= count[b] then return count[a] > count[b] end
        return (info.min[a] or 0) < (info.min[b] or 0)
    end)
    local out = {}
    for i, d in ipairs(order) do out[i] = { name = d, count = count[d], min = info.min[d] } end
    return out
end

local function DungeonPlan(refLevel, maxN)
    local parts = {}
    local level = UnitLevel("player")
    for i, t in ipairs(DungeonTips(refLevel)) do
        if i > (maxN or 3) then break end
        local early = t.min and t.min > level
        parts[#parts + 1] = (early and GREY or GOLD) .. t.name .. R .. " " .. t.count .. (t.count == 1 and " Teil" or " Teile")
            .. (early and (GREY .. " (ab " .. t.min .. ")" .. R) or "")
    end
    return table.concat(parts, GREY .. "  ·  " .. R)
end
ns.DungeonTips = DungeonTips

----------------------------------------------------------------------
-- Anzeige aktualisieren
----------------------------------------------------------------------
local RefreshInner
local lastError
function ns.Refresh(levelOverride)
    if ns.RefreshMini then pcall(ns.RefreshMini) end
    if not frame or not frame:IsShown() then return end
    local ok, err = pcall(RefreshInner, levelOverride)
    if not ok and err ~= lastError then
        lastError = err
        Print("|cffff5555Fehler:|r " .. tostring(err))
    end
end

RefreshInner = function(levelOverride)

    local level = levelOverride or UnitLevel("player")
    local ownIndex = BandIndexForLevel(level)
    local index = (pinned and viewIndex) or ownIndex
    local band = ns.BANDS[index]

    frame.band:SetText(GOLD .. "Stufe " .. band.min .. "-" .. band.max .. ":  " .. band.title .. R)
    if index == ownIndex then
        frame.sub:SetText("Dein Level: " .. GOLD .. level .. R)
        frame.current:Hide()
    else
        frame.sub:SetText("Dein Level: " .. GOLD .. level .. R .. GREY .. "  (du siehst einen anderen Bereich)" .. R)
        frame.current:Show()
    end
    frame.prev:SetEnabled(index > 1)
    frame.next:SetEnabled(index < #ns.BANDS)

    -- Talente
    local total = TalentTotal(level)
    local a, fi, fr = SpentPoints(1), SpentPoints(2), SpentPoints(3)
    local C = ns.C
    local goals = C.target
    local spent = { a or 0, fi or 0, fr or 0 }
    -- Fremde Klasse: nur deren Talentziel zeigen, nicht deine eigenen Punkte
    local foreign = ns.viewClass and ns.ownClass and ns.viewClass ~= ns.ownClass
    for i, bar in ipairs(frame.bars) do
        local tree = C.trees[i]
        bar.name = tree[1]
        bar:SetStatusBarColor(tree[2][1], tree[2][2], tree[2][3], 0.9)
        if foreign then
            local g = goals and goals[i] or 0
            bar:SetMinMaxValues(0, 51)
            bar:SetValue(g)
            bar.text:SetText(bar.name .. "  " .. (goals and (g .. " Punkte") or "kein Ziel hinterlegt"))
        elseif goals then
            bar:SetMinMaxValues(0, goals[i])
            bar:SetValue(math.min(spent[i], goals[i]))
            local done = spent[i] >= goals[i] and (GREEN .. "  fertig" .. R) or ""
            bar.text:SetText(bar.name .. "  " .. spent[i] .. " / " .. goals[i] .. done)
        else
            bar:SetMinMaxValues(0, 51)
            bar:SetValue(spent[i])
            bar.text:SetText(bar.name .. "  " .. spent[i])
        end
    end
    frame.talentHead:SetText(GOLD .. "Talente" .. R .. (goals and (GREY .. "  Ziel " .. table.concat(goals, " / ") .. R) or ""))
    -- Talentbalken nur für den eingeloggten Charakter; bei fremder Klasse ausblenden und Platz schließen
    for _, bar in ipairs(frame.bars) do bar:SetShown(not foreign) end
    -- Überschrift samt Linie bleibt sichtbar; bei fremder Klasse steht der Hinweis mittig zwischen den Linien
    frame.talents:ClearAllPoints()
    if foreign then
        frame.talents:SetPoint("TOPLEFT", frame.talentHead, "BOTTOMLEFT", 0, -12)
        frame.talents:SetJustifyH("CENTER")
        frame.talents:SetText(GREY .. "Talente siehst du nur bei deinem eingeloggten Charakter." .. R)
    else
        frame.talents:SetPoint("TOPLEFT", frame.bars[#frame.bars], "BOTTOMLEFT", 0, -5)
        frame.talents:SetJustifyH("LEFT")
    end
    if foreign then
        -- nichts weiter
    elseif a and fi and fr then
        local line = GREY .. "Punkte verteilt: " .. R .. (a + fi + fr) .. " von " .. total
        local free = FreePoints()
        if free and free > 0 then
            line = line .. "    " .. GOLD .. free .. " frei!" .. R
        end
        local hints = {}
        if goals then
            local s = { a, fi, fr }
            for i = 1, 3 do
                if s[i] < goals[i] then table.insert(hints, "weiter in " .. C.trees[i][1]); break end
            end
        end
        local nxt = ns.NextTalent(C, a + fi + fr)
        if nxt then
            line = line .. "\n" .. GREY .. "Nächster Punkt (Stufe " .. nxt.level .. "): " .. R
                .. "|cffffffff" .. nxt.name .. R .. GREY .. " (" .. (C.trees[nxt.tree] and C.trees[nxt.tree][1] or "?") .. ")" .. R
            if nxt.after then line = line .. GREY .. ", danach " .. nxt.after .. R end
        elseif #hints > 0 then
            line = line .. "\n" .. GREY .. "Nächster Punkt: " .. R .. table.concat(hints, ", ")
        end
        frame.talents:SetText(line)
    else
        frame.talents:SetText(GREY .. "Talentpunkte bis jetzt: " .. total .. " von 51" .. R)
    end

    -- Tipps
    local tipLines = {}
    local trainer = (not foreign) and ns.TrainerHint()
    if trainer then table.insert(tipLines, GOLD .. "- " .. R .. trainer) end
    for _, tip in ipairs(ns.BandTips(C, index, band)) do table.insert(tipLines, GOLD .. "- " .. R .. tip) end
    frame.tips:SetText(table.concat(tipLines, "\n"))

    -- Ausrüstung
    for _, row in ipairs(rows) do row:Hide() end
    frame.preHead:Hide()
    -- passende Liste: höchste Set-Stufe <= eigenes Level (im eigenen Bereich), sonst die erste des Bereichs
    local own = level >= band.min and level <= band.max
    local items, bestKey = nil, nil
    for k, set in pairs(band.sets or {}) do
        if (not own or k <= level) and (not own and (not bestKey or k < bestKey) or own and (not bestKey or k > bestKey)) then
            items, bestKey = set, k
        end
    end
    items = items or {}
    frame.empty:SetShown(#items == 0)
    local hasBar = ns.SetProgress(frame.progress, items)
    frame.gearLine:SetShown(not hasBar)
    local extra = {}
    if bestKey then
        extra[#extra + 1] = GREY .. "Ausrüstung: Empfehlung ab Stufe " .. bestKey .. R
    end
    local plan = foreign and "" or DungeonPlan(own and level or (bestKey or band.min))
    if plan ~= "" then
        extra[#extra + 1] = GREEN .. "Dungeon-Tipp: " .. R .. plan
    end
    if #extra > 0 then
        frame.tips:SetText(frame.tips:GetText() .. "\n" .. table.concat(extra, "\n"))
    end

    local showDone = LevelGuideCharDB.showDone
    local hiddenCount = 0
    local y, n = -4, 0
    for _, item in ipairs(items) do
      if IsDone(item.id) and not showDone then
        hiddenCount = hiddenCount + 1
      else
        n = n + 1
        local row = rows[n] or CreateRow(frame.child, n)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", frame.child, "TOPLEFT", 0, y)
        FillRow(row, item)
        y = y - 48
      end
    end
    frame.doneBtn:SetText(showDone and "Abgehakte ausblenden" or ("Abgehakte zeigen (" .. hiddenCount .. ")"))
    if band.pre60 then
        frame.preHead:ClearAllPoints()
        frame.preHead:SetPoint("TOPLEFT", frame.child, "TOPLEFT", 4, y - 8)
        frame.preHead:Show()
        y = y - 30
        for _, item in ipairs(band.pre60) do
            n = n + 1
            local row = rows[n] or CreateRow(frame.child, n)
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", frame.child, "TOPLEFT", 0, y)
            FillRow(row, item)
            y = y - 48
        end
    end
    frame.child:SetHeight(math.max(-y, 10))
end

----------------------------------------------------------------------
-- Kompakt-Leiste: freie Talentpunkte und die nächsten Upgrades
----------------------------------------------------------------------
local function CurrentSet(level)
    local band = ns.BANDS[BandIndexForLevel(level)]
    local best, key
    for k, set in pairs(band.sets or {}) do
        if k <= level and (not key or k > key) then best, key = set, k end
    end
    return best or {}
end

local mini
local function CreateMini()
    local m = CreateFrame("Frame", "LevelGuideMini", UIParent, "BackdropTemplate")
    m:SetSize(240, 40)
    m:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -240, -200)
    m:SetMovable(true)
    m:EnableMouse(true)
    m:SetClampedToScreen(true)
    m:RegisterForDrag("LeftButton")
    m:SetScript("OnDragStart", m.StartMoving)
    m:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local p, _, rp, x, y = self:GetPoint()
        LevelGuideDB.miniPos = { p, rp, x, y }
    end)
    m:SetScript("OnMouseUp", function(_, b) if b == "RightButton" then ns.Toggle() end end)
    if m.SetBackdrop then
        m:SetBackdrop({
            bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 },
        })
        m:SetBackdropColor(0.04, 0.04, 0.04, 0.85)
        m:SetBackdropBorderColor(0.8, 0.68, 0.35, 0.95)
    end
    m.text = m:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    m.text:SetPoint("TOPLEFT", 8, -7)
    m.text:SetWidth(224)
    m.text:SetJustifyH("LEFT")
    m.text:SetSpacing(2)
    m.progress = ns.CreateProgressBar(m)
    m.progress:SetHeight(12)
    m.progress:SetPoint("TOPLEFT", m.text, "BOTTOMLEFT", 0, -5)
    m.progress:SetPoint("RIGHT", m, "RIGHT", -8, 0)
    if LevelGuideDB.miniPos then
        local p = LevelGuideDB.miniPos
        m:ClearAllPoints()
        m:SetPoint(p[1], UIParent, p[2], p[3], p[4])
    end
    m:SetScale(LevelGuideDB.scale or 1)
    return m
end

local RefreshMiniInner
-- Die Leiste zeigt immer den eigenen Charakter, auch wenn im Fenster eine andere Klasse gewählt ist
function ns.RefreshMini()
    if not mini or not mini:IsShown() then return end
    local viewC, viewBands = ns.C, ns.BANDS
    if ns.own then ns.C = ns.own; ns.BANDS = ns.BandsOf(ns.own) end
    local ok, err = pcall(RefreshMiniInner)
    ns.C, ns.BANDS = viewC, viewBands
    if not ok then error(err) end
end

RefreshMiniInner = function()
    local level = UnitLevel("player")
    local lines = { NAME .. GREY .. "  Stufe " .. level .. R }
    local free = FreePoints()
    local a, fi, fr = SpentPoints(1), SpentPoints(2), SpentPoints(3)
    if free and free > 0 then
        local nxt = a and fi and fr and ns.NextTalent(ns.C, a + fi + fr)
        lines[#lines + 1] = GOLD .. free .. " Talentpunkt" .. (free > 1 and "e" or "") .. " frei!" .. R
            .. (nxt and ("  |cffffffff" .. nxt.name .. R) or "")
    elseif a and fi and fr then
        local g = ns.C and ns.C.target
        lines[#lines + 1] = a .. " / " .. fi .. " / " .. fr .. (g and (GREY .. "  (Ziel " .. table.concat(g, "/") .. ")" .. R) or "")
    end
    local shown = 0
    for _, item in ipairs(CurrentSet(level)) do
        if shown >= 3 then break end
        if not IsDone(item.id) then
            local text, upgrade = GearStatus(item)
            if upgrade then
                local name, quality = ItemData(item.id)
                lines[#lines + 1] = QualityColor(quality) .. (name or ("Item " .. item.id)) .. R .. "  " .. text
                shown = shown + 1
            end
        end
    end
    if shown == 0 then lines[#lines + 1] = GREEN .. "Keine offenen Upgrades" .. R end
    local tips = DungeonTips(level)
    local top = tips[1]
    if top and not (top.min and top.min > level) then
        lines[#lines + 1] = GREY .. "Dungeon: " .. R .. GOLD .. top.name .. R .. GREY .. " (" .. top.count
            .. (top.count == 1 and " Teil)" or " Teile)") .. R
    end
    local trainer = ns.TrainerHint()
    if trainer then lines[#lines + 1] = trainer end
    mini.text:SetText(table.concat(lines, "\n"))
    local hasBar = ns.SetProgress(mini.progress, CurrentSet(level))
    mini:SetHeight(mini.text:GetStringHeight() + 16 + (hasBar and 17 or 0))
end

function ns.ToggleMini(force)
    if not mini then mini = CreateMini() end
    local show
    if force ~= nil then show = force else show = not mini:IsShown() end
    mini:SetShown(show)
    LevelGuideDB.showMini = show
    ns.RefreshMini()
end

-- Größe und Transparenz
function ns.ApplyLook()
    local s, a = LevelGuideDB.scale or 1, LevelGuideDB.alpha or 1
    if frame then frame:SetScale(s); frame:SetAlpha(a) end
    if mini then mini:SetScale(s); mini:SetAlpha(a) end
end

function ns.Browse(dir)
    local level = UnitLevel("player")
    local current = (pinned and viewIndex) or BandIndexForLevel(level)
    viewIndex = math.max(1, math.min(#ns.BANDS, current + dir))
    pinned = true
    ns.Refresh()
end

function ns.Toggle()
    if not frame then frame = CreateMainFrame(); ns.ApplyLook(); ns.ApplyClass(ns.viewClass or ns.ownClass, true) end
    frame:SetShown(not frame:IsShown())
end

----------------------------------------------------------------------
-- Minimap-Knopf
----------------------------------------------------------------------
local function UpdateMinimapPos(btn)
    local angle = math.rad(LevelGuideDB.minimapAngle or 210)
    local r = (Minimap:GetWidth() / 2) + 5
    btn:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * r, math.sin(angle) * r)
end

-- Build-Auswahl: erscheint beim ersten Einloggen eines neuen Charakters, später über Menü oder /lg build
local buildFrame
local function ChooseBuild(key)
    LevelGuideCharDB.build = key
    ns.ApplyBuild()
    ns.ApplyClass(ns.viewClass or ns.ownClass, true)
    local b = ns.ActiveBuild(ns.own)
    if b then
        Print("Build: " .. GOLD .. b.name .. R .. GREY .. "  (" .. (ns.own.target and table.concat(ns.own.target, " / ") or "") .. ")" .. R
            .. ". Talentziel, nächster Punkt und Tipps sind angepasst.")
    end
end

function ns.ShowBuildChooser()
    local C = ns.own
    if not C or not C.builds then
        Print("Für deine Klasse gibt es noch keine Build-Auswahl.")
        return
    end
    if buildFrame then buildFrame:Hide() end
    local f = CreateFrame("Frame", "LevelGuideBuildFrame", UIParent, "BackdropTemplate")
    buildFrame = f
    f:SetFrameStrata("DIALOG")
    f:SetPoint("CENTER", 0, 120)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:SetMovable(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    if f.SetBackdrop then
        f:SetBackdrop({
            bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
            edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
            tile = true, tileSize = 32, edgeSize = 32,
            insets = { left = 11, right = 12, top = 12, bottom = 11 },
        })
    end
    local W = 330
    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOP", 0, -20)
    title:SetText(NAME)
    local sub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    sub:SetPoint("TOP", title, "BOTTOM", 0, -6)
    sub:SetText("Welchen Build spielst du als " .. ClassColor(ns.ownClass) .. (ns.CLASS_NAMES[ns.ownClass] or "") .. R .. "?")
    local y = -64
    local current = LevelGuideCharDB.build and ns.ActiveBuild(C)
    for _, b in ipairs(C.builds) do
        local btn = ArcaneButton(f)
        btn:SetSize(W - 50, 22)
        btn:SetPoint("TOP", f, "TOP", 0, y)
        local mark = (current and current.key == b.key) and (GREEN .. "  (aktuell)" .. R) or ""
        btn:SetText(GOLD .. b.name .. R .. mark)
        btn:SetScript("OnClick", function() f:Hide(); ChooseBuild(b.key) end)
        local d = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        d:SetPoint("TOP", btn, "BOTTOM", 0, -3)
        d:SetWidth(W - 50)
        d:SetText(GREY .. (b.desc or "") .. R)
        y = y - 22 - 3 - d:GetStringHeight() - 10
    end
    local note = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    note:SetPoint("TOP", f, "TOP", 0, y - 2)
    note:SetWidth(W - 50)
    note:SetText("Ändern geht jederzeit: Rechtsklick auf den Minimap-Knopf oder /lg build")
    y = y - 2 - note:GetStringHeight() - 8
    local later = ArcaneButton(f)
    later:SetSize(120, 20)
    later:SetPoint("TOP", f, "TOP", 0, y)
    later:SetText(GREY .. "Später" .. R)
    later:SetScript("OnClick", function() f:Hide() end)
    f:SetSize(W, -y + 20 + 20)
    f:Show()
end

-- Rechtsklick-Menü am Minimap-Knopf: Funktionen an/aus, Größe, Deckkraft, Zurücksetzen
StaticPopupDialogs["LEVELGUIDE_CLEARDONE"] = {
    text = NAME .. "\n\nAlle Haken dieses Charakters entfernen?\n(Auto-Abhaken hakt Getragenes und Taschen-Items danach wieder ab.)",
    button1 = "Entfernen",
    button2 = "Abbrechen",
    OnAccept = function()
        LevelGuideCharDB.done = {}
        LevelGuideCharDB.noAuto = {}
        Print("Alle Haken entfernt.")
        if ns.AutoCheck then ns.AutoCheck() end
        ns.Refresh()
    end,
    timeout = 30,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

local optMenu
local function OnOff(v) return v and (GREEN .. "an" .. R) or ("|cffff5555" .. "aus" .. R) end
local function Slash(cmd) SlashCmdList.LEVELGUIDE(cmd) end

local function BuildOptionsMenu()
    local m = CreateFrame("Frame", "LevelGuideOptionsMenu", UIParent, "BackdropTemplate")
    m:SetFrameStrata("DIALOG")
    m:SetClampedToScreen(true)
    m:EnableMouse(true)
    if m.SetBackdrop then
        m:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
        m:SetBackdropColor(0.06, 0.05, 0.04, 0.97)
        m:SetBackdropBorderColor(0.72, 0.58, 0.22, 1)
    end
    local W, y = 190, -8
    local head = m:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    head:SetPoint("TOP", 0, y)
    head:SetText(NAME .. GREY .. "  Optionen" .. R)
    y = y - 20
    m.rows = {}

    -- Schalter: Text wird bei jedem Öffnen aus dem aktuellen Zustand gebaut
    local function Toggle(label, get, action)
        local b = ArcaneButton(m)
        b:SetSize(W - 12, 17)
        b:SetPoint("TOP", m, "TOP", 0, y)
        b.update = function() b:SetText(label .. ":  " .. OnOff(get())) end
        b:SetScript("OnClick", function() action(); m.Update() end)
        m.rows[#m.rows + 1] = b
        y = y - 19
    end
    local function Action(label, action, keepOpen)
        local b = ArcaneButton(m)
        b:SetSize(W - 12, 17)
        b:SetPoint("TOP", m, "TOP", 0, y)
        b:SetText(label)
        b:SetScript("OnClick", function() if not keepOpen then m:Hide() end; action() end)
        y = y - 19
    end
    local function Stepper(label, get, step)
        local minus = ArcaneButton(m)
        minus:SetSize(22, 17)
        minus:SetPoint("TOPLEFT", m, "TOPLEFT", 6, y)
        minus:SetText("-")
        local plus = ArcaneButton(m)
        plus:SetSize(22, 17)
        plus:SetPoint("TOPRIGHT", m, "TOPRIGHT", -6, y)
        plus:SetText("+")
        local fs = m:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        fs:SetPoint("LEFT", minus, "RIGHT", 4, 0)
        fs:SetPoint("RIGHT", plus, "LEFT", -4, 0)
        local row = { update = function() fs:SetText(label .. ":  " .. GOLD .. math.floor(get() * 100 + 0.5) .. " %" .. R) end }
        minus:SetScript("OnClick", function() step(-1); m.Update() end)
        plus:SetScript("OnClick", function() step(1); m.Update() end)
        m.rows[#m.rows + 1] = row
        y = y - 19
    end
    local function Gap() y = y - 6 end

    Toggle("Auto-Abhaken", function() return LevelGuideDB.autoDone ~= false end, function() Slash("auto") end)
    Toggle("Beute-Hinweis", function() return LevelGuideDB.lootHint ~= false end, function() Slash("beute") end)
    Toggle("Tooltip-Hinweis", function() return LevelGuideDB.tooltip ~= false end, function() Slash("tooltip") end)
    if ns.EvaluateGear then -- nur mit Modul LevelGuide_Gear
        Toggle("Upgrade im Tooltip", function() return LevelGuideDB.gearTip ~= false end, function() Slash("upgrade") end)
        Toggle("Questbelohnung wählen", function() return LevelGuideDB.questPick ~= false end, function() Slash("quest") end)
    end
    Toggle("Kompakt-Leiste", function() return LevelGuideDB.showMini and true or false end, function() ns.ToggleMini() end)
    Toggle("Abgehakte zeigen", function() return LevelGuideCharDB.showDone and true or false end, function()
        LevelGuideCharDB.showDone = not LevelGuideCharDB.showDone
        ns.Refresh()
    end)
    Gap()
    Stepper("Größe", function() return LevelGuideDB.scale or 1 end, function(d)
        LevelGuideDB.scale = math.max(0.6, math.min(1.5, (LevelGuideDB.scale or 1) + d * 0.1))
        ns.ApplyLook()
    end)
    Stepper("Deckkraft", function() return LevelGuideDB.alpha or 1 end, function(d)
        LevelGuideDB.alpha = math.max(0.3, math.min(1, (LevelGuideDB.alpha or 1) + d * 0.1))
        ns.ApplyLook()
    end)
    Gap()
    do -- Build wechseln: zeigt den aktuellen Build im Text
        local b = ArcaneButton(m)
        b:SetSize(W - 12, 17)
        b:SetPoint("TOP", m, "TOP", 0, y)
        b.update = function()
            local cur = ns.ActiveBuild(ns.own)
            b:SetText("Build wechseln" .. (cur and (":  " .. GOLD .. cur.name .. R) or GREY .. "  (keine Auswahl)" .. R))
        end
        b:SetScript("OnClick", function() m:Hide(); ns.ShowBuildChooser() end)
        m.rows[#m.rows + 1] = b
        y = y - 19
    end
    Action("Dungeon-Tipps in den Chat", function() Slash("dungeons") end)
    Action("Alle Haken entfernen ...", function() StaticPopup_Show("LEVELGUIDE_CLEARDONE") end)
    Action("Positionen zurücksetzen", function() Slash("reset") end)
    Action("Minimap-Knopf ausblenden", function()
        Slash("minimap")
        Print("Wieder einblenden mit " .. GOLD .. "/lg minimap" .. R .. ".")
    end)
    Action("Befehle anzeigen (/lg help)", function() Slash("help") end)
    m:SetSize(W, -y + 6)

    m.Update = function() for _, r in ipairs(m.rows) do r.update() end end
    -- schließt sich, wenn die Maus eine Weile außerhalb ist
    local away = 0
    m:SetScript("OnUpdate", function(self, elapsed)
        if self:IsMouseOver() or (ns.minimap and ns.minimap:IsMouseOver()) then
            away = 0
        else
            away = away + elapsed
            if away > 1.2 then away = 0; self:Hide() end
        end
    end)
    m:Hide()
    tinsert(UISpecialFrames, "LevelGuideOptionsMenu") -- ESC schließt
    return m
end

local function ToggleOptionsMenu(anchor)
    if not optMenu then optMenu = BuildOptionsMenu() end
    if optMenu:IsShown() then optMenu:Hide(); return end
    optMenu:ClearAllPoints()
    optMenu:SetPoint("TOPRIGHT", anchor, "BOTTOMLEFT", 0, 0)
    optMenu:SetScale(LevelGuideDB.scale or 1)
    optMenu.Update()
    optMenu:Show()
    GameTooltip:Hide()
end
ns.ToggleOptionsMenu = ToggleOptionsMenu

local function CreateMinimapButton()
    local btn = CreateFrame("Button", "LevelGuideMinimapButton", Minimap)
    btn:SetSize(28, 28)
    btn:SetFrameStrata("MEDIUM")
    btn:SetFrameLevel(8)

    -- Eigenes rundes Icon mit integriertem Goldrand, exakt mittig im Knopf
    local icon = btn:CreateTexture(nil, "ARTWORK")
    icon:SetTexture("Interface\\AddOns\\LevelGuide\\Media\\minimap")
    icon:SetAllPoints(btn)

    -- Leuchten beim Überfahren, ebenfalls mittig
    local hl = btn:CreateTexture(nil, "HIGHLIGHT")
    hl:SetTexture("Interface\\AddOns\\LevelGuide\\Media\\minimap")
    hl:SetAllPoints(btn)
    hl:SetBlendMode("ADD")
    hl:SetAlpha(0.45)

    btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    btn:RegisterForDrag("LeftButton")
    btn:SetScript("OnClick", function(self, button)
        if button == "RightButton" then ToggleOptionsMenu(self) else ns.Toggle() end
    end)
    btn:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", function(s)
            local mx, my = Minimap:GetCenter()
            local cx, cy = GetCursorPosition()
            local scale = Minimap:GetEffectiveScale()
            cx, cy = cx / scale, cy / scale
            LevelGuideDB.minimapAngle = math.deg(math.atan2(cy - my, cx - mx))
            s:ClearAllPoints()
            UpdateMinimapPos(s)
        end)
    end)
    btn:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
    btn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine(NAME)
        GameTooltip:AddLine("Klick: Fenster öffnen/schließen", 1, 1, 1)
        GameTooltip:AddLine("Rechtsklick: Optionen", 1, 1, 1)
        GameTooltip:AddLine("Ziehen: Knopf verschieben", 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function() GameTooltip:Hide() end)

    UpdateMinimapPos(btn)
    btn:SetShown(LevelGuideDB.showMinimap ~= false)
    return btn
end

----------------------------------------------------------------------
-- Beute-Hinweis: besseres Item in der Tasche -> Meldung und "Anlegen?"
----------------------------------------------------------------------
local EQUIP_SLOTS = {
    INVTYPE_HEAD = { 1 }, INVTYPE_NECK = { 2 }, INVTYPE_SHOULDER = { 3 },
    INVTYPE_CHEST = { 5 }, INVTYPE_ROBE = { 5 }, INVTYPE_WAIST = { 6 }, INVTYPE_LEGS = { 7 },
    INVTYPE_FEET = { 8 }, INVTYPE_WRIST = { 9 }, INVTYPE_HAND = { 10 },
    INVTYPE_FINGER = { 11, 12 }, INVTYPE_TRINKET = { 13, 14 }, INVTYPE_CLOAK = { 15 },
    INVTYPE_WEAPON = { 16 }, INVTYPE_WEAPONMAINHAND = { 16 }, INVTYPE_2HWEAPON = { 16 },
    INVTYPE_HOLDABLE = { 17 }, INVTYPE_WEAPONOFFHAND = { 17 }, INVTYPE_SHIELD = { 17 },
    INVTYPE_RANGED = { 18 }, INVTYPE_RANGEDRIGHT = { 18 }, INVTYPE_THROWN = { 18 },
}
-- Was ein Magier tragen kann: Stoff und Schmuck, Stäbe, Dolche, Einhandschwerter, Zauberstäbe
local MAGE_WEAPONS = { [7] = true, [10] = true, [15] = true, [19] = true }

local guideIds
local function InGuide(id)
    if not guideIds then
        guideIds = {}
        for _, b in ipairs(ns.BANDS) do
            for _, set in pairs(b.sets or {}) do for _, it in ipairs(set) do guideIds[it.id] = true end end
            for _, it in ipairs(b.pre60 or {}) do guideIds[it.id] = true end
        end
    end
    return guideIds[id]
end

-- Klassenauswahl: zeigt Listen, Talentziel und Tipps einer anderen Klasse
local CLASS_ORDER = { "MAGE", "WARLOCK", "PRIEST", "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "SHAMAN", "DRUID" }
local CLASS_NAMES = {
    MAGE = "Magier", WARLOCK = "Hexenmeister", PRIEST = "Priester", WARRIOR = "Krieger", PALADIN = "Paladin",
    HUNTER = "Jäger", ROGUE = "Schurke", SHAMAN = "Schamane", DRUID = "Druide",
}
ns.CLASS_ORDER, ns.CLASS_NAMES = CLASS_ORDER, CLASS_NAMES

function ns.ApplyClass(classFile, silent, faction)
    local C = ns.CLASSES[classFile] or ns.own
    ns.viewClass = ns.CLASSES[classFile] and classFile or ns.ownClass
    ns.viewFaction = faction or ns.viewFaction or ns.faction
    ns.C = C
    ns.BANDS = ns.BandsOf(C, ns.viewFaction)
    if ns.resetDungeons then ns.resetDungeons() end
    guideIds = nil
    pinned, viewIndex = false, nil
    if frame then
        frame.title:SetText(TitleText(ns.viewClass))
        local fTag = ns.viewFaction == "Alliance" and "|cff4a9effA|r" or "|cffff4040H|r"
        local foreign = ns.viewClass ~= ns.ownClass or ns.viewFaction ~= ns.faction
        frame.classBtn:SetText(fTag .. " " .. ClassColor(ns.viewClass) .. CLASS_NAMES[ns.viewClass] .. R
            .. (foreign and GREY .. " *" .. R or "") .. GREY .. "  v" .. R)
        if C.emptyText then
            frame.empty:SetText(GREY .. C.emptyText .. R)
        elseif C.hasData then
            frame.empty:SetText(GREY .. "Für diese Stufe gibt es keine Liste." .. R)
        else
            frame.empty:SetText(GREY .. "Für diese Klasse sind noch keine Item-Listen hinterlegt. Talente, Werte-Vergleich und Beute-Hinweis funktionieren trotzdem." .. R)
        end
    end
    ns.Refresh()
end

StaticPopupDialogs["LEVELGUIDE_EQUIP"] = {
    text = NAME .. "\n\n%s anlegen?\n%s",
    button1 = "Anlegen",
    button2 = "Nein",
    OnAccept = function(_, data)
        if data and EquipItem and not InCombatLockdown() then EquipItem(data) end
    end,
    timeout = 30,
    whileDead = false,
    hideOnEscape = true,
    preferredIndex = 3,
}

local announced = {}
local scanReady = false
local GetNumSlots = (C_Container and C_Container.GetContainerNumSlots) or GetContainerNumSlots
local GetSlotLink = (C_Container and C_Container.GetContainerItemLink) or GetContainerItemLink

-- Kann die Klasse das Item tragen (Rüstungsart/Waffe, ohne Stufe)? Rückgabe: Plätze oder nil
function ns.UsableSlots(link, C, level)
    local _, _, _, equipLoc, _, classID, subID = GetItemInfoInstant(link)
    local slots = EQUIP_SLOTS[equipLoc or ""]
    if not slots or not C then return nil end
    level = level or UnitLevel("player")
    local a = classID == 4 and C.armor and C.armor[subID]
    local armorOK = a and (a == true or level >= a)
    if armorOK or (classID == 2 and C.weapons and C.weapons[subID]) then return slots, equipLoc end
    return nil, equipLoc
end

local function ScanBags()
    if not scanReady or LevelGuideDB.lootHint == false or not GetNumSlots then return end
    local level = UnitLevel("player")
    for bag = 0, 4 do
        for slot = 1, (GetNumSlots(bag) or 0) do
            local link = GetSlotLink(bag, slot)
            if link and not announced[link] then
                local id = GetItemInfoInstant(link)
                local slots = ns.UsableSlots(link, ns.C, level)
                local usable = slots
                local name, _, _, _, minLevel = GetItemInfo(link)
                if usable and name and (minLevel or 0) <= level then
                    announced[link] = true
                    local better, text = CompareLink(link, slots)
                    if better then
                        local tag = InGuide(id) and (GREEN .. " (aus deiner Liste)" .. R) or ""
                        Print("Besser als dein Getragenes: " .. link .. tag .. "  " .. GOLD .. text .. R)
                        if not InCombatLockdown() then
                            StaticPopup_Show("LEVELGUIDE_EQUIP", link, text, link)
                        end
                    end
                end
            end
        end
    end
end

-- Auto-Abhaken: Items aus der eigenen Liste, die angelegt sind oder in der Tasche liegen
local function AutoCheck(quiet)
    if not ns.own or not LevelGuideCharDB or not LevelGuideCharDB.done then return end
    if LevelGuideDB.autoDone == false then return end
    local guide = {}
    for _, b in ipairs(ns.BandsOf(ns.own) or {}) do
        for _, set in pairs(b.sets or {}) do
            for _, it in ipairs(set) do guide[it.id] = true end
        end
        for _, it in ipairs(b.pre60 or {}) do guide[it.id] = true end
    end
    local done, noAuto = LevelGuideCharDB.done, LevelGuideCharDB.noAuto or {}
    local new = {}
    local function check(id, link)
        if id and guide[id] and not done[id] and not noAuto[id] then
            done[id] = true
            new[#new + 1] = link or (GetItemInfo(id)) or ("Item " .. id)
        end
    end
    for slot = 1, 19 do
        local id = GetInventoryItemID("player", slot)
        if id then check(id, GetInventoryItemLink("player", slot)) end
    end
    if GetNumSlots then
        for bag = 0, 4 do
            for s = 1, (GetNumSlots(bag) or 0) do
                local link = GetSlotLink(bag, s)
                local id = link and tonumber(link:match("item:(%d+)"))
                if id then check(id, link) end
            end
        end
    end
    if #new == 0 then return end
    if quiet then
        Print(#new .. " Item" .. (#new > 1 and "s" or "") .. " aus deiner Liste automatisch abgehakt (schon angelegt oder in der Tasche).")
    else
        Print("Automatisch abgehakt: " .. table.concat(new, ", "))
    end
    ns.Refresh()
end
ns.AutoCheck = AutoCheck

-- Schnittstelle für Zusatz-Module (eigene Addons mit "## Dependencies: LevelGuide", z. B. LevelGuide_Gear)
LevelGuideAPI = ns
ns.Gear = {
    Stats = Stats, Score = Score, DeltaText = DeltaText, EquippedWorst = EquippedWorst,
    InGuide = InGuide, Print = Print,
    colors = { GOLD = GOLD, GREEN = GREEN, GREY = GREY, R = R, NAME = NAME },
}

local pendingScan = false
local function QueueScan()
    if pendingScan then return end
    pendingScan = true
    C_Timer.After(1, function()
        pendingScan = false
        -- Beute immer mit der eigenen Klasse bewerten, auch wenn eine andere angezeigt wird
        local view = ns.C
        ns.C = ns.own or view
        local ok, err = pcall(ScanBags)
        ns.C = view
        if not ok then Print("|cffff5555Beute-Check Fehler:|r " .. tostring(err)) end
        if scanReady then
            local ok2, err2 = pcall(AutoCheck)
            if not ok2 then Print("|cffff5555Auto-Abhaken Fehler:|r " .. tostring(err2)) end
        end
    end)
end

----------------------------------------------------------------------
-- Events
----------------------------------------------------------------------
local events = CreateFrame("Frame")
local pendingRefresh = false

local function QueueRefresh()
    if pendingRefresh then return end
    pendingRefresh = true
    C_Timer.After(0.3, function()
        pendingRefresh = false
        ns.Refresh()
    end)
end

events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("PLAYER_LEVEL_UP")
events:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
events:RegisterEvent("CHARACTER_POINTS_CHANGED")
events:RegisterEvent("GET_ITEM_INFO_RECEIVED")
events:RegisterEvent("BAG_UPDATE_DELAYED")
events:RegisterEvent("TRAINER_SHOW")
events:RegisterEvent("QUEST_LOG_UPDATE")
events:RegisterEvent("QUEST_TURNED_IN")

----------------------------------------------------------------------
-- Talent-Reihenfolge: nächster Punkt laut Guide
----------------------------------------------------------------------
function ns.NextTalent(C, spent)
    local order = C and C.talentOrder
    if not order or not spent then return nil end
    local e = order[spent + 1]
    if not e then return nil end
    -- gleiche Talente direkt danach zusammenfassen ("danach 2x mehr")
    local after
    local n = order[spent + 2]
    if n and n.name ~= e.name then after = n.name end
    return { level = spent + 10, tree = e.tree, name = e.name, after = after }
end

----------------------------------------------------------------------
-- Lehrer-Hinweis
----------------------------------------------------------------------
-- Gibt einen Hinweis zurück, wenn seit dem letzten Lehrerbesuch neue Stufen dazugekommen sind
function ns.TrainerHint()
    if not LevelGuideCharDB then return nil end
    local level = UnitLevel("player") or 1
    local last = LevelGuideCharDB.trainerLevel
    if level < 2 then return nil end
    if last == nil then
        return ARCANE .. "Lehrer:" .. R .. " noch nicht besucht, neue Zauber prüfen"
    end
    -- neue Zauber gibt es auf geraden Stufen
    local newest = level - (level % 2)
    if newest > last then
        return ARCANE .. "Lehrer:" .. R .. " neue Zauber ab Stufe " .. newest .. " verfügbar"
    end
    return nil
end

local function TrainerCheck()
    if IsTradeskillTrainer and IsTradeskillTrainer() then return end
    if not GetNumTrainerServices or not GetTrainerServiceInfo then return end
    local count, cost = 0, 0
    for i = 1, GetNumTrainerServices() do
        local _, _, category = GetTrainerServiceInfo(i)
        if category == "available" then
            count = count + 1
            cost = cost + ((GetTrainerServiceCost and GetTrainerServiceCost(i)) or 0)
        end
    end
    LevelGuideCharDB.trainerLevel = UnitLevel("player")
    if count > 0 then
        local money = GetMoney and GetMoney() or 0
        local coin = GetCoinTextureString and GetCoinTextureString(cost) or tostring(cost)
        Print(count .. " Zauber zum Lernen, zusammen " .. coin
            .. (money < cost and ("  |cffff5555(dir fehlen " .. (GetCoinTextureString and GetCoinTextureString(cost - money) or (cost - money)) .. ")|r") or ""))
    end
    QueueRefresh()
end

----------------------------------------------------------------------
-- Tooltip: Hinweis, für welche Stufe ein Item empfohlen ist
----------------------------------------------------------------------
local tipIndex
function ns.ResetTipIndex() tipIndex = nil end

local function BuildTipIndex()
    tipIndex = {}
    local bands = ns.BandsOf(ns.own)
    local function add(id, lvl, part)
        local e = tipIndex[id]
        if not e then e = { levels = {}, part = part }; tipIndex[id] = e end
        for _, l in ipairs(e.levels) do if l == lvl then return end end
        table.insert(e.levels, lvl)
    end
    for _, b in ipairs(bands or {}) do
        for lvl, set in pairs(b.sets or {}) do
            for _, it in ipairs(set) do add(it.id, lvl, it.part) end
        end
        for _, it in ipairs(b.pre60 or {}) do add(it.id, 60, it.part) end
    end
    for _, e in pairs(tipIndex) do table.sort(e.levels) end
end

local function AddTooltipHint(tt, id)
    if not tt or not id or LevelGuideDB == nil or LevelGuideDB.tooltip == false or not ns.own then return end
    if not tipIndex then BuildTipIndex() end
    local e = tipIndex[id]
    if not e then return end
    local lv = {}
    for _, l in ipairs(e.levels) do lv[#lv + 1] = (l == 60) and "60 (Pre-Raid)" or tostring(l) end
    local text = NAME .. GREY .. ": " .. R .. "empfohlen auf Stufe " .. table.concat(lv, ", ") .. GREY .. "  (" .. e.part .. ")" .. R
    if IsDone(id) then text = text .. GREEN .. "  (abgehakt)" .. R end
    tt:AddLine(text)
end

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tt, data)
        if data and data.id then pcall(AddTooltipHint, tt, data.id) end
    end)
elseif GameTooltip and GameTooltip.HookScript then
    local function hook(tt)
        local _, link = tt:GetItem()
        local id = link and tonumber(link:match("item:(%d+)"))
        if id then pcall(AddTooltipHint, tt, id) end
    end
    GameTooltip:HookScript("OnTooltipSetItem", hook)
    if ItemRefTooltip then ItemRefTooltip:HookScript("OnTooltipSetItem", hook) end
end

events:SetScript("OnEvent", function(_, event, arg1)
    if event == "BAG_UPDATE_DELAYED" then
        QueueScan()
        QueueRefresh()
        return
    end
    if event == "TRAINER_SHOW" then
        TrainerCheck()
        return
    end
    if event == "QUEST_LOG_UPDATE" or event == "QUEST_TURNED_IN" then
        ns.MarkQuestLogDirty()
        if frame and frame:IsShown() then QueueRefresh() end
        return
    end
    if event == "PLAYER_LOGIN" then
        ns.faction = UnitFactionGroup and UnitFactionGroup("player") or "Horde"
        -- Klasse erkennen; die Magier-Listen stehen in Data.lua direkt in ns.BANDS
        ns.CLASSES.MAGE.bands = ns.CLASSES.MAGE.bands or ns.BANDS
        local _, classFile = UnitClass("player")
        ns.ownClass = ns.CLASSES[classFile] and classFile or "MAGE"
        ns.own = ns.CLASSES[ns.ownClass]
        LevelGuideDB = LevelGuideDB or {}
        for k, v in pairs(DEFAULTS) do
            if LevelGuideDB[k] == nil then LevelGuideDB[k] = v end
        end
        LevelGuideCharDB = LevelGuideCharDB or {}
        LevelGuideCharDB.done = LevelGuideCharDB.done or {}
        LevelGuideCharDB.viewClass = nil
        -- Build: neuer Charakter (unter Stufe 10, noch nichts gewählt) wird gefragt,
        -- bestehende Charaktere behalten stillschweigend den Standard-Build
        local askBuild = false
        if ns.own.builds and LevelGuideCharDB.build == nil then
            if UnitLevel("player") < 10 then
                askBuild = true
            else
                local def = ns.ActiveBuild(ns.own)
                LevelGuideCharDB.build = def and def.key
            end
        end
        ns.ApplyBuild()
        ns.ApplyClass(ns.ownClass, true) -- immer mit der Klasse des eingeloggten Charakters starten
        if askBuild then C_Timer.After(4, function() ns.ShowBuildChooser() end) end
        C_Timer.After(5, function()
            -- beim Einloggen nur merken, was schon in der Tasche liegt, ohne Meldungen
            for bag = 0, 4 do
                for slot = 1, ((GetNumSlots and GetNumSlots(bag)) or 0) do
                    local link = GetSlotLink(bag, slot)
                    if link then announced[link] = true end
                end
            end
            scanReady = true
            -- einmalig: was du schon trägst oder dabeihast, aus der Liste abhaken (nur kurze Meldung)
            local ok, err = pcall(AutoCheck, true)
            if not ok then Print("|cffff5555Auto-Abhaken Fehler:|r " .. tostring(err)) end
        end)
        ns.minimap = CreateMinimapButton()
        if LevelGuideDB.showMini then
            C_Timer.After(2, function() ns.ToggleMini(true); ns.ApplyLook() end)
        end
        lastBand = BandIndexForLevel(UnitLevel("player"))
        Print("geladen. " .. GOLD .. "/lg" .. R .. " oder Minimap-Knopf zum Öffnen.")
    elseif event == "PLAYER_LEVEL_UP" then
        local level = tonumber(arg1) or UnitLevel("player")
        local band = BandIndexForLevel(level)
        if band ~= lastBand then
            lastBand = band
            local b = ns.BANDS[band]
            Print("Neuer Abschnitt: " .. GOLD .. "Stufe " .. b.min .. "-" .. b.max .. " - " .. b.title .. R .. ". Neue Ausrüstungs-Empfehlungen verfügbar!")
        end
        if level >= 10 then
            local nxt = ns.own and ns.NextTalent(ns.own, level - 10)
            Print("Neuer Talentpunkt verfügbar." .. (nxt and (" Laut Guide: " .. GOLD .. nxt.name .. R) or ""))
        end
        if level % 2 == 0 then
            Print("Neue Zauber beim Klassenlehrer verfügbar.")
        end
        ns.Refresh(level)
    else
        if event == "PLAYER_EQUIPMENT_CHANGED" then QueueScan() end
        QueueRefresh()
    end
end)

----------------------------------------------------------------------
-- Slash-Befehle
----------------------------------------------------------------------
SLASH_LEVELGUIDE1 = "/lg"
SLASH_LEVELGUIDE2 = "/levelguide"
SLASH_LEVELGUIDE3 = "/arkan" -- alter Befehl, bleibt erhalten
SLASH_LEVELGUIDE4 = "/ag"
----------------------------------------------------------------------
-- Selbsttest: zählt Listen, Talent-Reihenfolgen und Builds und meldet Auffälligkeiten
----------------------------------------------------------------------
local CHECK_ORDER = { "MAGE", "WARLOCK", "PRIEST", "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "SHAMAN", "DRUID" }

local function CountBands(bands)
    if not bands or bands == ns.GENERIC_BANDS then return 0, 0, 0 end
    local items, noLoc, bad = 0, 0, 0
    local function each(item)
        items = items + 1
        if type(item.id) ~= "number" or not item.slots then bad = bad + 1 end
        local loc = FindLocation(item.src)
        local wantsXY = item.src and item.src:find("^Quest:")
        if wantsXY and not (loc and loc.x) then noLoc = noLoc + 1 end
    end
    for _, b in ipairs(bands) do
        for _, set in pairs(b.sets or {}) do for _, it in ipairs(set) do each(it) end end
        for _, it in ipairs(b.pre60 or {}) do each(it) end
    end
    return items, noLoc, bad
end

-- Talent-Reihenfolge prüfen: Lücken zwischen Stufe 10 und 60, Punkte pro Baum gegen das Ziel
local function CheckOrder(order, target)
    if not order then return nil end
    local n, gaps, per = 0, 0, { 0, 0, 0 }
    for i = 1, 51 do
        local e = order[i]
        if e then
            n = n + 1
            -- "Freier Punkt nach Wahl" zählt zu keinem Baum
            local free = e.name and e.name:find("^Freier Punkt")
            if per[e.tree] and not free then per[e.tree] = per[e.tree] + 1 end
        else
            gaps = gaps + 1
        end
    end
    local over = false
    if target then
        for t = 1, 3 do if per[t] > (target[t] or 0) then over = true end end
    end
    return n, gaps, over, per
end

local function SelfCheck()
    local RED = "|cffff5555"
    local problems, lines = {}, {}
    local function problem(text) problems[#problems + 1] = RED .. text .. R end
    for _, cf in ipairs(CHECK_ORDER) do
        local C = ns.CLASSES[cf]
        if not C then
            problem(cf .. ": Klasse fehlt")
        else
            local cname = (ns.CLASS_NAMES and ns.CLASS_NAMES[cf]) or C.title or cf
            local hBands = C.bands
            local h, hNo, hBad = CountBands(hBands)
            local a, aNo, aBad = CountBands(C.bandsAlliance)
            if h == 0 then problem(cname .. ": keine Horde-Liste") end
            if a == 0 then problem(cname .. ": keine Allianz-Liste") end
            if hBad + aBad > 0 then problem(cname .. ": " .. (hBad + aBad) .. " fehlerhafte Einträge") end
            local base = (C._base and C._base.talentOrder) or C.talentOrder
            local baseTarget = (C._base and C._base.target) or C.target
            local n, gaps, over = CheckOrder(base, baseTarget)
            -- Priester-Standard skillt mit 40 von Disziplin auf Schatten um: Reihenfolge weicht absichtlich vom Endziel ab
            if cf == "PRIEST" then over = false end
            if not n then problem(cname .. ": keine Talent-Reihenfolge")
            elseif gaps > 0 then problem(cname .. ": Talent-Reihenfolge hat " .. gaps .. " Lücken")
            elseif over then problem(cname .. ": Talent-Reihenfolge passt nicht zum Ziel") end
            local bparts = {}
            for _, b in ipairs(C.builds or {}) do
                local order = b.talentOrder or base
                local target = b.target or baseTarget
                local bn, bgaps, bover = CheckOrder(order, target)
                if cf == "PRIEST" and b.key == "disc_shadow" then bover = false end
                local own = b.bands and "eigene Liste" or "Klassenliste"
                if b.bands then
                    local bh, bhNo = CountBands(b.bands)
                    local ba, baNo = CountBands(b.bandsAlliance)
                    if bh == 0 or ba == 0 then problem(cname .. " / " .. b.name .. ": eigene Liste ist leer") end
                    own = "eigene Liste " .. bh .. "/" .. ba
                    if bhNo + baNo > 0 then own = own .. GREY .. " (" .. (bhNo + baNo) .. " ohne Koord.)" .. R end
                end
                if not bn then problem(cname .. " / " .. b.name .. ": keine Talent-Reihenfolge")
                elseif bgaps > 0 then problem(cname .. " / " .. b.name .. ": " .. bgaps .. " Lücken in der Reihenfolge")
                elseif bover then problem(cname .. " / " .. b.name .. ": Reihenfolge passt nicht zum Ziel") end
                if not (b.tips or (hBands and hBands[1] and hBands[1].tips)) then
                    problem(cname .. " / " .. b.name .. ": keine Tipps")
                end
                bparts[#bparts + 1] = b.name .. " (" .. own .. ")"
            end
            local line = GOLD .. cname .. R .. ": Horde " .. h .. ", Allianz " .. a .. " Teile"
            if hNo + aNo > 0 then line = line .. GREY .. " (" .. (hNo + aNo) .. " Quests ohne Koord.)" .. R end
            if #bparts > 0 then line = line .. "\n   " .. GREY .. "Builds: " .. R .. table.concat(bparts, ", ") end
            lines[#lines + 1] = line
        end
    end
    Print("Selbsttest:")
    for _, l in ipairs(lines) do
        for part in l:gmatch("[^\n]+") do DEFAULT_CHAT_FRAME:AddMessage("  " .. part) end
    end
    if ns.own then
        local b = ns.ActiveBuild(ns.own)
        Print("Dein Build: " .. GOLD .. (b and b.name or "keiner") .. R .. ", Liste: " .. ((b and b.bands) and "eigene Build-Liste" or "Klassenliste")
            .. ", Fraktion: " .. tostring(ns.faction))
    end
    if #problems == 0 then
        Print(GREEN .. "Alles in Ordnung." .. R)
    else
        for _, p in ipairs(problems) do Print(p) end
    end
end

SlashCmdList.LEVELGUIDE = function(msg)
    msg = (msg or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    if msg == "reset" then
        if frame then frame:ClearAllPoints(); frame:SetPoint("CENTER") end
        LevelGuideDB.minimapAngle = 210
        if ns.minimap then ns.minimap:ClearAllPoints(); UpdateMinimapPos(ns.minimap) end
        Print("Positionen zurückgesetzt.")
    elseif msg == "minimap" then
        LevelGuideDB.showMinimap = not LevelGuideDB.showMinimap
        if ns.minimap then ns.minimap:SetShown(LevelGuideDB.showMinimap) end
        Print("Minimap-Knopf " .. (LevelGuideDB.showMinimap and "an" or "aus") .. ".")
    elseif msg == "tooltip" then
        LevelGuideDB.tooltip = (LevelGuideDB.tooltip == false)
        Print("Tooltip-Hinweis " .. (LevelGuideDB.tooltip and "an" or "aus") .. ".")
    elseif msg == "debug" then
        local function has(f) return f and (GREEN .. "ja" .. R) or ("|cffff5555nein|r") end
        Print("GetItemInfo " .. has(GetItemInfo) .. " · GetItemInfoInstant " .. has(GetItemInfoInstant) ..
              " · GetTalentTabInfo " .. has(GetTalentTabInfo) .. " · GetTalentInfo " .. has(GetTalentInfo) ..
              " · UnitCharacterPoints " .. has(UnitCharacterPoints))
        if GetTalentTabInfo then
            local r = { pcall(GetTalentTabInfo, 1) }
            local parts = {}
            for i = 1, math.min(#r, 8) do parts[#parts + 1] = tostring(r[i]) end
            Print("GetTalentTabInfo(1) = " .. table.concat(parts, ", "))
        end
        if C_SpecializationInfo and C_SpecializationInfo.GetSpecializationInfo then
            local variants = {
                { "A (1,false,false,nil,nil,g)", { 1, false, false, nil, nil, ActiveGroup() } },
                { "B (1)", { 1 } },
                { "C (1,false,false)", { 1, false, false } },
            }
            for _, v in ipairs(variants) do
                local r = { pcall(C_SpecializationInfo.GetSpecializationInfo, unpack(v[2], 1, 6)) }
                local parts = {}
                for i = 2, math.min(#r, 14) do parts[#parts + 1] = (i - 1) .. "=" .. tostring(r[i]) end
                Print(GREY .. "Spec " .. v[1] .. ": " .. (r[1] and table.concat(parts, "  ") or ("Fehler " .. tostring(r[2]))) .. R)
            end
            Print(GREY .. "Gruppe " .. tostring(ActiveGroup()) .. " · GetNumTalentTabs " .. tostring(GetNumTalentTabs and GetNumTalentTabs(false, false)) ..
                  " · Unspent " .. tostring(GetUnspentTalentPoints and select(2, pcall(GetUnspentTalentPoints, false, false, ActiveGroup()))) .. R)
        end
        local okT, tinfo = pcall(ns.TraitDebug)
        Print(GREY .. "Traits: " .. tostring(tinfo) .. R)
        -- Raster absuchen: Reihe (tier) x Spalte (column)
        local CSIx = C_SpecializationInfo
        if CSIx and CSIx.GetTalentInfo then
            local queries = {
                { "nur tier/column", function(t, c) return { tier = t, column = c } end },
                { "+gruppe", function(t, c) return { tier = t, column = c, groupIndex = ActiveGroup() } end },
                { "+spec1", function(t, c) return { tier = t, column = c, specializationIndex = 1, groupIndex = ActiveGroup() } end },
            }
            for _, q in ipairs(queries) do
                local count, maxT, maxC, learned = 0, 0, 0, {}
                for t = 1, 30 do
                    for c = 1, 12 do
                        local ok, info = pcall(CSIx.GetTalentInfo, q[2](t, c))
                        if ok and type(info) == "table" and info.name then
                            count = count + 1
                            if t > maxT then maxT = t end
                            if c > maxC then maxC = c end
                            local rk = tonumber(info.rank) or (info.selected and 1) or 0
                            if rk > 0 then learned[#learned + 1] = t .. "/" .. c .. " " .. info.name .. " " .. rk .. "/" .. tostring(info.maxRank) end
                        end
                    end
                end
                Print(GREY .. "Raster " .. q[1] .. ": " .. count .. " Talente, Reihen bis " .. maxT .. ", Spalten bis " .. maxC .. R)
                for i = 1, math.min(#learned, 25) do Print(GREY .. "  " .. learned[i] .. R) end
                if count > 0 then break end
            end
        end
        if true then return end
        for line in ns.DebugTalentQuery():gmatch("[^\n]+") do Print(GREY .. line .. R) end
        Print("Freie Punkte: " .. tostring(FreePoints()) .. " · Arkan " .. tostring(SpentPoints(1)) ..
              " · Feuer " .. tostring(SpentPoints(2)) .. " · Frost " .. tostring(SpentPoints(3)) ..
              " · Abfrageform " .. tostring(queryShape))
        if true then return end
        -- welche Talent-Schnittstellen gibt es in diesem Client?
        local found = {}
        for _, tn in ipairs({ "C_SpecializationInfo", "C_Talent", "C_TalentInfo", "C_ClassTalents", "C_Traits", "C_SpecializationInfo" }) do
            local t = _G[tn]
            if type(t) == "table" then
                local fns = {}
                for k, v in pairs(t) do
                    if type(v) == "function" and (k:find("Talent") or k:find("Point") or k:find("Config") or k:find("Tree")) then
                        fns[#fns + 1] = k
                    end
                end
                table.sort(fns)
                found[#found + 1] = tn .. ": " .. (#fns > 0 and table.concat(fns, ", ") or "(nichts)")
            end
        end
        for k, v in pairs(_G) do
            if type(v) == "function" and type(k) == "string" and k:find("Talent") and #found < 30 then
                found[#found + 1] = "global " .. k
            end
        end
        if #found == 0 then found[1] = "keine Talent-Schnittstelle gefunden" end
        for _, line in ipairs(found) do Print(GREY .. line .. R) end
        Print("Item 1156: " .. tostring((GetItemInfo(1156))) .. " · Arkan " .. tostring(SpentPoints(1)) ..
              " · Feuer " .. tostring(SpentPoints(2)) .. " · Frost " .. tostring(SpentPoints(3)))
    elseif msg == "leiste" or msg == "mini" then
        ns.ToggleMini()
    elseif msg:match("^groesse") or msg:match("^größe") or msg:match("^scale") then
        local v = tonumber(msg:match("([%d%.]+)"))
        if v then
            if v > 3 then v = v / 100 end -- 80 = 80 %
            LevelGuideDB.scale = math.max(0.6, math.min(1.5, v))
            ns.ApplyLook()
        end
        Print("Größe: " .. math.floor((LevelGuideDB.scale or 1) * 100 + 0.5) .. " %  (z. B. /lg groesse 80)")
    elseif msg:match("^transparenz") or msg:match("^alpha") then
        local v = tonumber(msg:match("([%d%.]+)"))
        if v then
            if v > 1 then v = v / 100 end
            LevelGuideDB.alpha = math.max(0.3, math.min(1, v))
            ns.ApplyLook()
        end
        Print("Deckkraft: " .. math.floor((LevelGuideDB.alpha or 1) * 100 + 0.5) .. " %  (z. B. /lg transparenz 70)")
    elseif msg == "beute" then
        LevelGuideDB.lootHint = (LevelGuideDB.lootHint == false)
        Print("Beute-Hinweis " .. (LevelGuideDB.lootHint and "an" or "aus") .. ".")
    elseif (msg == "upgrade" or msg == "quest") and not ns.EvaluateGear then
        Print("Das Modul " .. GOLD .. "LevelGuide_Gear" .. R .. " ist nicht geladen (in der Addon-Liste aktivieren).")
    elseif msg == "upgrade" then
        LevelGuideDB.gearTip = (LevelGuideDB.gearTip == false)
        Print("Upgrade-Anzeige im Tooltip " .. (LevelGuideDB.gearTip and "an" or "aus") .. ".")
    elseif msg == "quest" then
        LevelGuideDB.questPick = (LevelGuideDB.questPick == false)
        Print("Questbelohnungs-Empfehlung " .. (LevelGuideDB.questPick and "an" or "aus") .. ".")
    elseif msg == "build" then
        ns.ShowBuildChooser()
    elseif msg == "auto" then
        LevelGuideDB.autoDone = (LevelGuideDB.autoDone == false)
        Print("Auto-Abhaken " .. (LevelGuideDB.autoDone and "an" or "aus") .. ".")
        if LevelGuideDB.autoDone then AutoCheck() end
    elseif msg == "check" or msg == "test" then
        local ok, err = pcall(SelfCheck)
        if not ok then Print("|cffff5555Selbsttest abgebrochen:|r " .. tostring(err)) end
    elseif msg == "dungeons" then
        local view, viewC = ns.BANDS, ns.C
        if ns.own then ns.C = ns.own; ns.BANDS = ns.BandsOf(ns.own) end
        local ok, plan = pcall(DungeonPlan, UnitLevel("player"), 6)
        ns.BANDS, ns.C = view, viewC
        Print("Dungeon-Tipp: " .. ((ok and plan ~= "") and plan or "keine offenen Teile aus Dungeons."))
    elseif msg == "help" then
        Print(GOLD .. "/lg" .. R .. " Fenster  ·  " .. GOLD .. "/lg minimap" .. R .. " Knopf an/aus  ·  " .. GOLD .. "/lg reset" .. R .. " Positionen zurücksetzen")
        Print(GOLD .. "/lg beute" .. R .. " Beute-Hinweis an/aus  ·  " .. GOLD .. "/lg dungeons" .. R .. " Dungeon-Tipps im Chat")
        Print(GOLD .. "/lg tooltip" .. R .. " Stufen-Hinweis im Item-Tooltip an/aus  ·  " .. GOLD .. "/lg auto" .. R .. " Auto-Abhaken an/aus  ·  " .. GOLD .. "/lg build" .. R .. " Build wählen")
        if ns.EvaluateGear then
            Print(GOLD .. "/lg upgrade" .. R .. " Upgrade-Anzeige im Tooltip an/aus  ·  " .. GOLD .. "/lg quest" .. R .. " Empfehlung bei Questbelohnungen an/aus")
        end
        Print(GOLD .. "/lg leiste" .. R .. " Kompakt-Leiste  ·  " .. GOLD .. "/lg groesse 80" .. R .. "  ·  " .. GOLD .. "/lg transparenz 70" .. R)
        Print(GOLD .. "/lg check" .. R .. " Selbsttest: prüft Listen, Builds und Talent-Reihenfolgen")
    else
        ns.Toggle()
    end
end
