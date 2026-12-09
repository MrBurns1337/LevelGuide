# LevelGuide

[Deutsch](#deutsch) · [English](#english)

<a id="deutsch"></a>

## Deutsch

**Level-Add-on für alle Klassen (WoW Forever)** – Ausrüstung pro Stufe, Talent-Reihenfolge, Builds, Questgeber mit Wegpunkt – für alle 9 Klassen, Horde und Allianz.

### Installation

1. Den Ordner `Interface\AddOns\LevelGuide` nach `<Client-Ordner>\Interface\AddOns` kopieren
   (aus diesem Repo über **Code → Download ZIP**, oder `LevelGuide-x.y.z.zip` aus dem Paket dort entpacken).
   Danach liegt das Add-on hier: `<Client-Ordner>\Interface\AddOns\LevelGuide`
   (Im Ordner `LevelGuide` müssen direkt `LevelGuide.toc`, `LevelGuide.lua` und `Data.lua` liegen.)
   Optional das Modul `Interface\AddOns\LevelGuide_Gear` genauso daneben kopieren (Gear-Bewerter, braucht LevelGuide);
   es lässt sich in der Addon-Liste einzeln an- und abschalten.
2. **Umstieg von ArkanGuide (bis 2.12.0):** den alten Ordner `Interface\AddOns\ArkanGuide` löschen, sonst laufen beide.
   Einstellungen und Haken übernimmt man, indem man in `WTF\Account\<Konto>\SavedVariables` und
   `WTF\Account\<Konto>\<Server>\<Charakter>\SavedVariables` die Datei `ArkanGuide.lua` nach `LevelGuide.lua` kopiert
   und darin `ArkanGuideDB` / `ArkanGuideCharDB` durch `LevelGuideDB` / `LevelGuideCharDB` ersetzt (Spiel vorher schließen).
3. **Interface-Version:** In `LevelGuide.toc` steht `16001` (WoW Forever 1.60.1).
   Falls das Add-on nach einem Patch als veraltet gilt: im Spiel `/dump select(4, GetBuildInfo())` eingeben
   und die Zahl bei `## Interface:` eintragen, oder „Veraltete Add-ons laden“ aktivieren.
4. Spiel starten oder `/reload` eingeben.

### Inhalt

- `Interface\AddOns\LevelGuide` – das Add-on
- `Interface\AddOns\LevelGuide_Gear` – optionales Modul: Gear-Bewerter
- `Tools` – Skripte für Minimap- und Addon-Listen-Icon

### Befehle

`/lg` oder `/levelguide` (die alten `/arkan` und `/ag` gehen weiterhin)

| Befehl | Wirkung |
|---|---|
| `/lg` | Fenster öffnen/schließen |
| `/lg build` | Build wählen |
| `/lg leiste` | Kompakt-Leiste an/aus |
| `/lg dungeons` | Dungeon-Tipps im Chat |
| `/lg check` | Selbsttest: prüft Listen, Builds und Talent-Reihenfolgen |
| `/lg beute` · `/lg auto` · `/lg tooltip` | Beute-Hinweis, Auto-Abhaken, Stufen-Hinweis im Tooltip an/aus |
| `/lg upgrade` · `/lg quest` | Upgrade-Anzeige im Tooltip, Empfehlung bei Questbelohnungen an/aus |
| `/lg groesse 80` · `/lg transparenz 70` | Größe und Deckkraft |
| `/lg minimap` · `/lg reset` | Minimap-Knopf an/aus · Positionen zurücksetzen |
| `/lg help` | Befehlsübersicht |

Rechtsklick auf den Minimap-Knopf öffnet das Optionsmenü.

### Funktionen

- **Alle 9 Klassen, beide Fraktionen:** Ausrüstung pro Stufenbereich, automatisch für deine Klasse und Fraktion; andere Klassen lassen sich über das Klassen-Menü ansehen.
- **Builds:** mehrere Talent-Builds pro Klasse, teils mit eigener Ausrüstungsliste und Tipps.
- **Talente:** Punkte pro Baum gegen das Ziel, nächster Punkt laut Reihenfolge, freie Punkte.
- **Fortschrittsbalken** pro Abschnitt mit Prozentanzeige.
- **Quest-Status** am Item: „im Questlog“ oder „Quest erledigt“ (dann leicht ausgegraut).
- **Werte-Vergleich** mit Gewichtung passend zu Klasse und Build, Beute-Hinweis „Anlegen?“, Auto-Abhaken.
- **Gear-Bewerter** (Modul `LevelGuide_Gear`): jeder Item-Tooltip zeigt „Upgrade +18 %“ bzw. „schlechter -9 %“ gegenüber dem Getragenen (mit Werte-Unterschied, Waffen-DPS, Zweihänder gegen Waffe + Nebenhand). Bei Questbelohnungen wird die beste Wahl markiert und im Chat genannt – gibt es kein Upgrade, die Belohnung mit dem höchsten Händlerpreis.
- **Questgeber und Dungeon-Eingänge** mit Wegpunkt (Koordinaten: Wowhead WoW Forever, noch nicht für alle Quests).
- **Lehrer-Hinweis**, Dungeon-Tipps, Kompakt-Leiste, Tooltip-Hinweis „empfohlen auf Stufe X“.

### Hinweise

- Item-Daten: timesaver.gg; Talente: timesaver.gg-Leveling-Guides. Items können sich auf dem Live-Server ändern.
- Items, die der Client noch nicht kennt, zeigen kurz „lädt ...“ und erscheinen nach wenigen Sekunden.
- Prozent-Effekte aus Anlegen-Effekten fließen nicht in den Werte-Vergleich ein.

### Lizenz

MIT – siehe [LICENSE](LICENSE).

---

<a id="english"></a>

## English

**Leveling add-on for every class (WoW Forever)** – gear for every level, talent order, builds, quest givers with waypoints – for all 9 classes, Horde and Alliance.

> **Note:** the add-on's interface and slash command options are in German.

### Installation

1. Copy the folder `Interface\AddOns\LevelGuide` to `<client folder>\Interface\AddOns`
   (from this repo via **Code → Download ZIP**, or unzip `LevelGuide-x.y.z.zip` from the package there).
   The add-on then lives here: `<client folder>\Interface\AddOns\LevelGuide`
   (`LevelGuide.toc`, `LevelGuide.lua` and `Data.lua` must sit directly inside the `LevelGuide` folder.)
   Optionally copy the module `Interface\AddOns\LevelGuide_Gear` next to it the same way (gear rater, needs LevelGuide);
   it can be switched on and off on its own in the add-on list.
2. **Upgrading from ArkanGuide (up to 2.12.0):** delete the old folder `Interface\AddOns\ArkanGuide`, otherwise both will run.
   To keep your settings and checkmarks, copy `ArkanGuide.lua` to `LevelGuide.lua` in both
   `WTF\Account\<account>\SavedVariables` and `WTF\Account\<account>\<realm>\<character>\SavedVariables`,
   and inside it replace `ArkanGuideDB` / `ArkanGuideCharDB` with `LevelGuideDB` / `LevelGuideCharDB` (close the game first).
3. **Interface version:** `LevelGuide.toc` says `16001` (WoW Forever 1.60.1).
   If the add-on shows as out of date after a patch: type `/dump select(4, GetBuildInfo())` in game
   and enter that number after `## Interface:`, or enable "Load out of date AddOns".
4. Start the game or type `/reload`.

### Contents

- `Interface\AddOns\LevelGuide` – the add-on
- `Interface\AddOns\LevelGuide_Gear` – optional module: gear rater
- `Tools` – scripts for the minimap and add-on list icons

### Commands

`/lg` or `/levelguide` (the old `/arkan` and `/ag` still work)

| Command | Effect |
|---|---|
| `/lg` | Open/close the window |
| `/lg build` | Choose a build |
| `/lg leiste` | Toggle the compact bar |
| `/lg dungeons` | Dungeon tips in chat |
| `/lg check` | Self-test: checks gear lists, builds and talent orders |
| `/lg beute` · `/lg auto` · `/lg tooltip` | Toggle loot hint, auto-check, level hint in tooltips |
| `/lg upgrade` · `/lg quest` | Toggle upgrade display in tooltips, quest reward recommendation |
| `/lg groesse 80` · `/lg transparenz 70` | Size and opacity |
| `/lg minimap` · `/lg reset` | Toggle minimap button · reset positions |
| `/lg help` | List of commands |

Right-clicking the minimap button opens the options menu.

### Features

- **All 9 classes, both factions:** gear for every level range, picked automatically for your class and faction; other classes can be viewed through the class menu.
- **Builds:** several talent builds per class, some with their own gear list and tips.
- **Talents:** points per tree compared to the target, next point according to the talent order, unspent points.
- **Progress bars** for each section with a percentage.
- **Quest status** on each item: "in quest log" or "quest completed" (then slightly greyed out).
- **Stat comparison** with weights matched to your class and build, an "Equip?" loot hint and auto-check.
- **Gear rater** (module `LevelGuide_Gear`): every item tooltip shows "Upgrade +18 %" or "schlechter -9 %" (worse) compared to what you wear (with stat difference, weapon DPS, two-hander vs. weapon + off-hand). Quest rewards: the best choice is marked and named in chat – if none is an upgrade, the one that sells for the most.
- **Quest givers and dungeon entrances** with waypoints (coordinates: Wowhead WoW Forever, not yet for every quest).
- **Trainer reminder**, dungeon tips, compact bar, tooltip hint "recommended at level X".

### Notes

- Item data: timesaver.gg; talents: timesaver.gg leveling guides. Items may change on the live server.
- Items the client doesn't know yet briefly show "lädt ..." (loading) and appear after a few seconds.
- Percentage bonuses from "Equip:" effects are not included in the stat comparison.

### License

MIT – see [LICENSE](LICENSE).
