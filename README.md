# LevelGuide – Level-Add-on für alle Klassen (WoW Forever)

Ausrüstung pro Stufe, Talent-Reihenfolge, Builds, Questgeber mit Wegpunkt – für alle 9 Klassen, Horde und Allianz.

## Installation

1. `LevelGuide-2.13.0.zip` in `<Client-Ordner>\Interface\AddOns` entpacken
   (oder den Ordner `Interface` aus diesem Paket in den Client-Ordner kopieren und zusammenführen).
   Danach liegt das Add-on hier: `<Client-Ordner>\Interface\AddOns\LevelGuide`
   (Im Ordner `LevelGuide` müssen direkt `LevelGuide.toc`, `LevelGuide.lua` und `Data.lua` liegen.)
2. **Umstieg von ArkanGuide (bis 2.12.0):** den alten Ordner `Interface\AddOns\ArkanGuide` löschen, sonst laufen beide.
   Einstellungen und Haken übernimmt man, indem man in `WTF\Account\<Konto>\SavedVariables` und
   `WTF\Account\<Konto>\<Server>\<Charakter>\SavedVariables` die Datei `ArkanGuide.lua` nach `LevelGuide.lua` kopiert
   und darin `ArkanGuideDB` / `ArkanGuideCharDB` durch `LevelGuideDB` / `LevelGuideCharDB` ersetzt (Spiel vorher schließen).
3. **Interface-Version:** In `LevelGuide.toc` steht `16001` (WoW Forever 1.60.1).
   Falls das Add-on nach einem Patch als veraltet gilt: im Spiel `/dump select(4, GetBuildInfo())` eingeben
   und die Zahl bei `## Interface:` eintragen, oder „Veraltete Add-ons laden“ aktivieren.
4. Spiel starten oder `/reload` eingeben.

## Paketinhalt

- `Interface\AddOns\LevelGuide` – das Add-on
- `LevelGuide-2.13.0.zip` – dasselbe Add-on als ZIP
- `Tools` – Skripte für Minimap- und Addon-Listen-Icon

## Befehle

`/lg` oder `/levelguide` (die alten `/arkan` und `/ag` gehen weiterhin)

| Befehl | Wirkung |
|---|---|
| `/lg` | Fenster öffnen/schließen |
| `/lg build` | Build wählen |
| `/lg leiste` | Kompakt-Leiste an/aus |
| `/lg dungeons` | Dungeon-Tipps im Chat |
| `/lg check` | Selbsttest: prüft Listen, Builds und Talent-Reihenfolgen |
| `/lg beute` · `/lg auto` · `/lg tooltip` | Beute-Hinweis, Auto-Abhaken, Stufen-Hinweis im Tooltip an/aus |
| `/lg groesse 80` · `/lg transparenz 70` | Größe und Deckkraft |
| `/lg minimap` · `/lg reset` | Minimap-Knopf an/aus · Positionen zurücksetzen |
| `/lg help` | Befehlsübersicht |

Rechtsklick auf den Minimap-Knopf öffnet das Optionsmenü.

## Funktionen

- **Alle 9 Klassen, beide Fraktionen:** Ausrüstung pro Stufenbereich, automatisch für deine Klasse und Fraktion; andere Klassen lassen sich über das Klassen-Menü ansehen.
- **Builds:** mehrere Talent-Builds pro Klasse, teils mit eigener Ausrüstungsliste und Tipps.
- **Talente:** Punkte pro Baum gegen das Ziel, nächster Punkt laut Reihenfolge, freie Punkte.
- **Fortschrittsbalken** pro Abschnitt mit Prozentanzeige.
- **Werte-Vergleich** mit klassenabhängiger Gewichtung, Beute-Hinweis „Anlegen?“, Auto-Abhaken.
- **Questgeber und Dungeon-Eingänge** mit Wegpunkt (Koordinaten: Wowhead WoW Forever, noch nicht für alle Quests).
- **Lehrer-Hinweis**, Dungeon-Tipps, Kompakt-Leiste, Tooltip-Hinweis „empfohlen auf Stufe X“.

## Hinweise

- Item-Daten: timesaver.gg; Talente: timesaver.gg-Leveling-Guides. Items können sich auf dem Live-Server ändern.
- Items, die der Client noch nicht kennt, zeigen kurz „lädt ...“ und erscheinen nach wenigen Sekunden.
- Prozent-Effekte aus Anlegen-Effekten fließen nicht in den Werte-Vergleich ein.
