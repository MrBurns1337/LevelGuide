-- LevelGuide_Gear: Gear-Bewerter als eigenes Modul (braucht LevelGuide)
-- 1) Item-Tooltip: "Upgrade +18 % (+5 Int, +8 ZM)" gegenüber dem Getragenen, mit Build-Gewichtung
-- 2) Questbelohnungen: markiert die beste Wahl (Upgrade, sonst höchster Händlerpreis) und schreibt sie in den Chat
-- Bewertung kommt aus LevelGuide (LevelGuideAPI.Gear), damit Tooltip und Beute-Hinweis gleich urteilen.
-- Einstellungen liegen in LevelGuideDB (gearTip, questPick); Schalter: /lg upgrade, /lg quest, Optionsmenü.

local _
local ns = LevelGuideAPI
local G = ns and ns.Gear
if not G then
    DEFAULT_CHAT_FRAME:AddMessage("LevelGuide_Gear: LevelGuide fehlt oder ist zu alt (ab 2.15.0 nötig).")
    return
end

local C_Item = C_Item or {}
local GetItemInfo = C_Item.GetItemInfo or GetItemInfo
local GetItemInfoInstant = C_Item.GetItemInfoInstant or GetItemInfoInstant

local GOLD, GREEN, GREY, R, NAME = G.colors.GOLD, G.colors.GREEN, G.colors.GREY, G.colors.R, G.colors.NAME
local RED = "|cffff5555"

local function Merge(a, b)
    local t = {}
    for k, v in pairs(a or {}) do t[k] = v end
    for k, v in pairs(b or {}) do t[k] = (t[k] or 0) + v end
    return t
end

local function IsWorn(link, slots)
    for _, s in ipairs(slots) do
        if GetInventoryItemLink("player", s) == link then return true end
    end
    return false
end

local function MainHandIs2H()
    local mh = GetInventoryItemLink("player", 16)
    if not mh then return false end
    local _, _, _, loc = GetItemInfoInstant(mh)
    return loc == "INVTYPE_2HWEAPON"
end

-- Bewertet ein Item für den eigenen Charakter.
-- Rückgabe: nil (nicht tragbar / unbekannt) oder Tabelle { kind, gain, pct, delta, minLevel }
-- kind: "up", "down", "same", "empty", "worn", "twohand"
function ns.EvaluateGear(link)
    local C = ns.own
    if not link or not C then return nil end
    local name, _, _, _, minLevel = GetItemInfo(link)
    if not name then return nil end
    minLevel = minLevel or 0
    local level = UnitLevel("player")
    -- Rüstungsart nach der Stufe prüfen, ab der das Item tragbar ist (Platte ab 40)
    local slots, equipLoc = ns.UsableSlots(link, C, math.max(level, minLevel))
    if not slots then return nil end

    local res = { minLevel = minLevel }
    if IsWorn(link, slots) then res.kind = "worn"; return res end

    local newStats = G.Stats(link)
    local newScore = G.Score(newStats, link, C)
    local oldScore, oldStats

    if equipLoc == "INVTYPE_2HWEAPON" then
        -- Zweihänder ersetzt Waffe und Nebenhand
        local mh, oh = GetInventoryItemLink("player", 16), GetInventoryItemLink("player", 17)
        if not mh and not oh then res.kind = "empty"; return res end
        local mhStats, ohStats = mh and G.Stats(mh), oh and G.Stats(oh)
        oldScore = (mh and G.Score(mhStats, mh, C) or 0) + (oh and G.Score(ohStats, oh, C) or 0)
        oldStats = Merge(mhStats, ohStats)
    elseif (slots[1] == 17) and MainHandIs2H() then
        res.kind = "twohand"
        return res
    else
        local empty, sc, st = G.EquippedWorst(slots, C)
        if empty then res.kind = "empty"; return res end
        oldScore, oldStats = sc, st
    end

    local gain = newScore - oldScore
    res.gain = gain
    res.delta = G.DeltaText(newStats, oldStats)
    if oldScore > 0 then res.pct = gain / oldScore * 100 end
    if newScore == 0 and oldScore == 0 then
        res.kind = "same"
    elseif gain > 0.5 and (not res.pct or res.pct >= 1) then
        res.kind = "up"
    elseif gain < -0.5 and (not res.pct or res.pct <= -1) then
        res.kind = "down"
    else
        res.kind = "same"
    end
    return res
end

local function GainText(res)
    if res.pct then
        return string.format("%s%d %%", res.pct >= 0 and "+" or "", math.floor(res.pct + (res.pct >= 0 and 0.5 or -0.5)))
    end
    return string.format("%+d Wertung", math.floor(res.gain + 0.5))
end

function ns.GearLine(res)
    if not res then return nil end
    local level = UnitLevel("player")
    local pre = (res.minLevel > level) and (GOLD .. "ab Stufe " .. res.minLevel .. ": " .. R) or ""
    if res.kind == "worn" then
        return GREY .. "getragen" .. R
    elseif res.kind == "empty" then
        return pre .. GREEN .. "Platz leer - anlegen!" .. R
    elseif res.kind == "twohand" then
        return GREY .. "du trägst einen Zweihänder" .. R
    elseif res.kind == "up" then
        return pre .. GREEN .. "Upgrade " .. GainText(res) .. R .. (res.delta ~= "" and (GREY .. "  (" .. res.delta .. ")" .. R) or "")
    elseif res.kind == "down" then
        return pre .. RED .. "schlechter " .. GainText(res) .. R .. (res.delta ~= "" and (GREY .. "  (" .. res.delta .. ")" .. R) or "")
    end
    return pre .. GREY .. "etwa gleich gut" .. R
end

----------------------------------------------------------------------
-- Tooltip
----------------------------------------------------------------------
local function AddGearLine(tt)
    if not tt or not tt.GetItem or not LevelGuideDB or LevelGuideDB.gearTip == false then return end
    local ttName = tt.GetName and tt:GetName() or ""
    if ttName:find("ShoppingTooltip") then return end -- Vergleichs-Tooltips zeigen Getragenes
    local _, link = tt:GetItem()
    if not link or tt._lgGearLink == link then return end
    local line = ns.GearLine(ns.EvaluateGear(link))
    if not line then return end
    tt._lgGearLink = link
    tt:AddLine(NAME .. GREY .. ": " .. R .. line)
end

local function ClearFlag(tt) tt._lgGearLink = nil end
for _, tt in ipairs({ GameTooltip, ItemRefTooltip }) do
    if tt and tt.HookScript then tt:HookScript("OnTooltipCleared", ClearFlag) end
end

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tt) pcall(AddGearLine, tt) end)
elseif GameTooltip and GameTooltip.HookScript then
    local function hook(tt) pcall(AddGearLine, tt) end
    GameTooltip:HookScript("OnTooltipSetItem", hook)
    if ItemRefTooltip then ItemRefTooltip:HookScript("OnTooltipSetItem", hook) end
end

----------------------------------------------------------------------
-- Questbelohnungen
----------------------------------------------------------------------
local marks = {}

local function RewardButton(i)
    local f = QuestInfoRewardsFrame
    return (f and f.RewardButtons and f.RewardButtons[i])
        or _G["QuestInfoRewardsFrameQuestInfoItem" .. i] or _G["QuestInfoItem" .. i]
end

local function HideMarks()
    for _, m in pairs(marks) do m:Hide() end
end

local function Mark(i, upgrade)
    local b = RewardButton(i)
    if not b or not b.CreateTexture then return end
    local m = marks[b]
    if not m then
        m = b:CreateTexture(nil, "OVERLAY", nil, 7)
        m:SetSize(20, 20)
        local icon = b.Icon or b.icon or _G[(b:GetName() or "") .. "IconTexture"]
        m:SetPoint("TOPLEFT", icon or b, "TOPLEFT", -6, 6)
        marks[b] = m
    end
    m:SetTexture(upgrade and "Interface\\RaidFrame\\ReadyCheck-Ready" or "Interface\\MoneyFrame\\UI-GoldIcon")
    m:Show()
end

local lastAnnounce

local function PickReward(event, tries)
    HideMarks()
    if not LevelGuideDB or LevelGuideDB.questPick == false or not GetNumQuestChoices then return end
    local n = GetNumQuestChoices() or 0
    if n < 2 then return end

    local bestUp, bestUpRes, bestGold, bestPrice = nil, nil, nil, -1
    for i = 1, n do
        local link = GetQuestItemLink("choice", i)
        local name, price
        if link then name, _, _, _, _, _, _, _, _, _, price = GetItemInfo(link) end
        if not name then
            -- Item noch nicht im Cache: kurz warten und neu bewerten
            if (tries or 0) < 4 then
                C_Timer.After(0.5, function() pcall(PickReward, event, (tries or 0) + 1) end)
            end
            return
        end
        local res = ns.EvaluateGear(link)
        if res and (res.kind == "up" or res.kind == "empty") then
            local g = (res.kind == "empty") and math.huge or res.gain
            if not bestUpRes or g > bestUpRes._g then bestUp, bestUpRes = i, res; res._g = g end
        end
        if (price or 0) > bestPrice then bestGold, bestPrice = i, price or 0 end
    end

    local pick = bestUp or bestGold
    if not pick then return end
    Mark(pick, bestUp ~= nil)

    -- Chat-Hinweis nur einmal pro Quest und Ansicht
    local key = event .. ":" .. tostring(GetQuestID and GetQuestID() or GetTitleText and GetTitleText())
    if key == lastAnnounce then return end
    lastAnnounce = key
    local link = GetQuestItemLink("choice", pick)
    if bestUp then
        G.Print("Questbelohnung: nimm " .. link .. "  " .. ns.GearLine(bestUpRes))
    elseif bestPrice > 0 then
        local coin = GetCoinTextureString and GetCoinTextureString(bestPrice) or tostring(bestPrice)
        G.Print("Questbelohnung: kein Upgrade dabei - " .. link .. " bringt beim Händler am meisten (" .. coin .. ")")
    end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("QUEST_DETAIL")
ev:RegisterEvent("QUEST_COMPLETE")
ev:RegisterEvent("QUEST_FINISHED")
ev:SetScript("OnEvent", function(_, event)
    if event == "QUEST_FINISHED" then HideMarks(); return end
    -- Blizzard baut die Belohnungs-Knöpfe im selben Frame auf: einen Moment warten
    C_Timer.After(0.15, function() pcall(PickReward, event, 0) end)
end)
