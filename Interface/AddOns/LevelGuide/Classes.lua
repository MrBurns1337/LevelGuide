-- LevelGuide: Klassen-Profile
-- trees    = Talentbäume (links -> rechts), Farben für die Balken
-- target   = Ziel-Verteilung (nil = kein Ziel, Balken zeigen nur die Punkte)
-- weights  = Werte-Gewichtung für den Upgrade-Vergleich
-- armor    = Rüstungs-Unterklassen: true = immer, Zahl = ab dieser Stufe (0 Schmuck, 1 Stoff, 2 Leder, 3 Kette, 4 Platte, 6 Schild)
-- weapons  = Waffen-Unterklassen (0 Axt 1H, 1 Axt 2H, 2 Bogen, 3 Gewehr, 4 Streitkolben 1H, 5 Streitkolben 2H,
--            6 Stangenwaffe, 7 Schwert 1H, 8 Schwert 2H, 10 Stab, 13 Faust, 15 Dolch, 16 Wurfwaffe, 18 Armbrust, 19 Zauberstab)

local _, ns = ...

local CASTER = {
    ITEM_MOD_SPELL_POWER_SHORT = 1.0, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0,
    ITEM_MOD_INTELLECT_SHORT = 0.8, ITEM_MOD_HIT_SPELL_RATING_SHORT = 1.0, ITEM_MOD_HIT_RATING_SHORT = 0.9,
    ITEM_MOD_CRIT_SPELL_RATING_SHORT = 0.8, ITEM_MOD_CRIT_RATING_SHORT = 0.7,
    ITEM_MOD_MANA_REGENERATION_SHORT = 1.0, ITEM_MOD_SPIRIT_SHORT = 0.3, ITEM_MOD_STAMINA_SHORT = 0.3,
}
local function With(base, extra)
    local t = {}
    for k, v in pairs(base) do t[k] = v end
    for k, v in pairs(extra) do t[k] = v end
    return t
end

local PHYS = {
    ITEM_MOD_STRENGTH_SHORT = 1.0, ITEM_MOD_AGILITY_SHORT = 0.7, ITEM_MOD_ATTACK_POWER_SHORT = 0.5,
    ITEM_MOD_HIT_RATING_SHORT = 1.0, ITEM_MOD_CRIT_RATING_SHORT = 0.8, ITEM_MOD_STAMINA_SHORT = 0.4,
}
local AGI = {
    ITEM_MOD_AGILITY_SHORT = 1.0, ITEM_MOD_STRENGTH_SHORT = 0.4, ITEM_MOD_ATTACK_POWER_SHORT = 0.5,
    ITEM_MOD_RANGED_ATTACK_POWER_SHORT = 0.4, ITEM_MOD_HIT_RATING_SHORT = 1.0, ITEM_MOD_CRIT_RATING_SHORT = 0.8,
    ITEM_MOD_STAMINA_SHORT = 0.3,
}

local C = function(r, g, b) return { r, g, b } end

ns.CLASSES = {
    MAGE = {
        title = "Magier",
        trees = { { "Arkan", C(0.76, 0.6, 1) }, { "Feuer", C(1, 0.54, 0.33) }, { "Frost", C(0.5, 0.82, 1) } },
        target = { 35, 13, 3 },
        weights = CASTER,
        armor = { [0] = true, [1] = true },
        weapons = { [7] = true, [10] = true, [15] = true, [19] = true },
        hasData = true,
    },
    WARLOCK = {
        title = "Hexenmeister",
        trees = { { "Gebrechen", C(0.55, 0.85, 0.35) }, { "Dämonologie", C(0.65, 0.4, 0.9) }, { "Zerstörung", C(1, 0.45, 0.25) } },
        weights = With(CASTER, { ITEM_MOD_STAMINA_SHORT = 0.5 }),
        armor = { [0] = true, [1] = true },
        weapons = { [7] = true, [10] = true, [15] = true, [19] = true },
    },
    PRIEST = {
        title = "Priester",
        trees = { { "Disziplin", C(0.9, 0.9, 0.7) }, { "Heilig", C(1, 0.85, 0.4) }, { "Schatten", C(0.6, 0.4, 0.85) } },
        weights = With(CASTER, { ITEM_MOD_SPIRIT_SHORT = 0.5 }),
        armor = { [0] = true, [1] = true },
        weapons = { [4] = true, [10] = true, [15] = true, [19] = true },
    },
    WARRIOR = {
        title = "Krieger",
        trees = { { "Waffen", C(0.8, 0.6, 0.4) }, { "Furor", C(1, 0.35, 0.3) }, { "Schutz", C(0.5, 0.65, 0.9) } },
        weights = PHYS,
        armor = { [0] = true, [1] = true, [2] = true, [3] = true, [4] = 40, [6] = true },
        weapons = { [0] = true, [1] = true, [2] = true, [3] = true, [4] = true, [5] = true, [6] = true, [7] = true,
                    [8] = true, [10] = true, [13] = true, [15] = true, [16] = true, [18] = true },
    },
    PALADIN = {
        title = "Paladin",
        trees = { { "Heilig", C(1, 0.85, 0.4) }, { "Schutz", C(0.5, 0.65, 0.9) }, { "Vergeltung", C(1, 0.45, 0.35) } },
        weights = With(PHYS, { ITEM_MOD_INTELLECT_SHORT = 0.35, ITEM_MOD_SPELL_POWER_SHORT = 0.3 }),
        armor = { [0] = true, [1] = true, [2] = true, [3] = true, [4] = 40, [6] = true },
        weapons = { [0] = true, [1] = true, [4] = true, [5] = true, [6] = true, [7] = true, [8] = true },
    },
    HUNTER = {
        title = "Jäger",
        trees = { { "Tierherrschaft", C(0.9, 0.55, 0.3) }, { "Treffsicherheit", C(0.55, 0.85, 0.4) }, { "Überleben", C(0.8, 0.7, 0.45) } },
        weights = With(AGI, { ITEM_MOD_INTELLECT_SHORT = 0.2 }),
        armor = { [0] = true, [1] = true, [2] = true, [3] = 40 },
        weapons = { [0] = true, [1] = true, [2] = true, [3] = true, [6] = true, [7] = true, [8] = true,
                    [10] = true, [13] = true, [15] = true, [16] = true, [18] = true },
    },
    ROGUE = {
        title = "Schurke",
        trees = { { "Meucheln", C(0.55, 0.85, 0.35) }, { "Kampf", C(1, 0.4, 0.35) }, { "Täuschung", C(0.6, 0.5, 0.85) } },
        weights = AGI,
        armor = { [0] = true, [1] = true, [2] = true },
        weapons = { [2] = true, [3] = true, [4] = true, [7] = true, [13] = true, [15] = true, [16] = true, [18] = true },
    },
    SHAMAN = {
        title = "Schamane",
        trees = { { "Elementar", C(0.4, 0.6, 1) }, { "Verstärkung", C(0.6, 0.85, 0.4) }, { "Wiederherstellung", C(0.4, 0.85, 0.8) } },
        weights = {
            ITEM_MOD_STRENGTH_SHORT = 0.7, ITEM_MOD_AGILITY_SHORT = 0.6, ITEM_MOD_ATTACK_POWER_SHORT = 0.4,
            ITEM_MOD_INTELLECT_SHORT = 0.6, ITEM_MOD_SPELL_POWER_SHORT = 0.7, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 0.7,
            ITEM_MOD_CRIT_RATING_SHORT = 0.6, ITEM_MOD_HIT_RATING_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.4,
            ITEM_MOD_MANA_REGENERATION_SHORT = 0.7,
        },
        armor = { [0] = true, [1] = true, [2] = true, [3] = 40, [6] = true },
        weapons = { [0] = true, [1] = true, [4] = true, [5] = true, [10] = true, [13] = true, [15] = true },
    },
    DRUID = {
        title = "Druide",
        trees = { { "Gleichgewicht", C(0.4, 0.6, 1) }, { "Wilder Kampf", C(1, 0.6, 0.3) }, { "Wiederherstellung", C(0.45, 0.85, 0.45) } },
        weights = {
            ITEM_MOD_STRENGTH_SHORT = 0.7, ITEM_MOD_AGILITY_SHORT = 0.7, ITEM_MOD_ATTACK_POWER_SHORT = 0.4,
            ITEM_MOD_INTELLECT_SHORT = 0.6, ITEM_MOD_SPELL_POWER_SHORT = 0.7, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 0.7,
            ITEM_MOD_CRIT_RATING_SHORT = 0.6, ITEM_MOD_HIT_RATING_SHORT = 0.7, ITEM_MOD_STAMINA_SHORT = 0.4,
            ITEM_MOD_SPIRIT_SHORT = 0.3,
        },
        armor = { [0] = true, [1] = true, [2] = true },
        weapons = { [4] = true, [5] = true, [6] = true, [10] = true, [13] = true, [15] = true },
    },
}

-- Einleser für kompakte Listen: eine Zeile pro Teil "Stufe|ItemID|Platz|Quelle"
-- Platz: H Kopf, N Hals, S Schultern, B Rücken, C Brust, W Handgelenk, G Hände, T Gürtel, L Beine, F Füße,
--        R Finger, K Schmuck, M Waffe, O Nebenhand, D Distanzwaffe. Stufe 60 = Pre-Raid-Liste.
local SLOTS = {
    H = { "Kopf", { 1 } }, N = { "Hals", { 2 } }, S = { "Schultern", { 3 } }, B = { "Rücken", { 15 } },
    C = { "Brust", { 5 } }, W = { "Handgelenk", { 9 } }, G = { "Hände", { 10 } }, T = { "Gürtel", { 6 } },
    L = { "Beine", { 7 } }, F = { "Füße", { 8 } }, R = { "Finger", { 11, 12 } }, K = { "Schmuck", { 13, 14 } },
    M = { "Waffe", { 16 } }, O = { "Nebenhand", { 17 } }, D = { "Distanzwaffe", { 18 } },
}
local PROFS = { Blacksmithing = "Schmiedekunst", Leatherworking = "Lederverarbeitung", Tailoring = "Schneiderei",
    Engineering = "Ingenieurskunst", Enchanting = "Verzauberkunst" }
local RANGES = { { 1, 9 }, { 10, 19 }, { 20, 29 }, { 30, 39 }, { 40, 49 }, { 50, 60 } }

function ns.BuildBands(meta, text)
    local bands = {}
    for i, r in ipairs(RANGES) do
        bands[i] = { min = r[1], max = r[2], title = meta.titles[i], tips = meta.tips[i] or {}, sets = {} }
    end
    for line in text:gmatch("[^\n]+") do
        local lvl, id, slot, src = line:match("^%s*(%d+)|(%d+)|(%a)|(.-)%s*$")
        if lvl and SLOTS[slot] then
            lvl, id = tonumber(lvl), tonumber(id)
            src = src:gsub("%s*%[.-%]", ""):gsub(" %(Alliance%)", ""):gsub(" %(Horde%)", "")
            src = src:gsub("^Crafted:", "Hergestellt:"):gsub("^Vendor:", "Händler:")
            for en, de in pairs(PROFS) do src = src:gsub("^Hergestellt: " .. en, "Hergestellt: " .. de) end
            local item = { id = id, part = SLOTS[slot][1], slots = SLOTS[slot][2], src = src }
            if lvl >= 60 then
                bands[6].pre60 = bands[6].pre60 or {}
                table.insert(bands[6].pre60, item)
            else
                for _, b in ipairs(bands) do
                    if lvl >= b.min and lvl <= b.max then
                        b.sets[lvl] = b.sets[lvl] or {}
                        table.insert(b.sets[lvl], item)
                        break
                    end
                end
            end
        end
    end
    return bands
end

-- Allianz-Liste: übernimmt Abschnittstitel und Tipps der Horde-Liste derselben Klasse
function ns.AllianceBands(horde, text)
    local meta = { titles = {}, tips = {} }
    for i = 1, 6 do
        local b = horde and horde[i]
        meta.titles[i] = b and b.title or ""
        meta.tips[i] = b and b.tips or {}
    end
    return ns.BuildBands(meta, text)
end

-- Talent-Reihenfolge: eine Zeile pro Stufe "Stufe|Baum|Talent", Stufe 10 = erster Punkt
function ns.ParseOrder(text)
    local order = {}
    for line in text:gmatch("[^\n]+") do
        local lvl, tree, name = line:match("^%s*(%d+)|(%d)|(.-)%s*$")
        if lvl then
            name = name:gsub("%s*%(%d+/%d+%)$", "")
            order[tonumber(lvl) - 9] = { tree = tonumber(tree), name = name }
        end
    end
    return order
end

-- Platzhalter-Stufenbereiche für Klassen ohne eigene Item-Listen
ns.GENERIC_BANDS = {
    { min = 1, max = 19, title = "Einstieg", sets = {}, tips = {
        "Questgebiete deiner Fraktion der Reihe nach abarbeiten",
        "Neue Fähigkeiten alle 2 Stufen beim Lehrer holen",
        "Grüne Beute mitnehmen: der Beute-Hinweis zeigt Upgrades",
    } },
    { min = 20, max = 39, title = "Dungeons & Ausbau", sets = {}, tips = {
        "Dungeons mitlaufen: Burg Schattenfang, Tiefschwarze Grotte, Kloster",
        "Talentpunkte im Haupt-Baum bündeln",
        "Gold für das Reittier auf Stufe 40 sparen",
    } },
    { min = 40, max = 60, title = "Reittier & Endspurt", sets = {}, tips = {
        "Reittier kaufen",
        "Zul'Farrak, Maraudon, Schwarzfelstiefen",
        "Ab 55: Pre-Raid-Ausrüstung sammeln",
    } },
}
