# Leicht, Mittel und Schwer · v0.71.0 · CodexAI

Im Haupt- oder Pausenmenü **Optionen → Schwierigkeit** wählen. **Mittel** ist die Voreinstellung und behält die bisherigen Kampfwerte. Die Auswahl wird separat in `user://shadepi-difficulty.cfg` gespeichert, gilt auch nach Kapitelwechsel/Neustart und verändert keine Kontrollpunktdaten. Englisch: **Options → Difficulty → Easy / Medium / Hard**.

| Auswahl im bestehenden Pixelmenü | Schwer auf Englisch |
| --- | --- |
| ![Leicht, Mittel, Schwer in der geöffneten Liste](previews/difficulty-list-de-v071.png) | ![Hard und die passende englische Erklärung](previews/difficulty-hard-en-v071.png) |


| Wirkung | Leicht | Mittel | Schwer |
| --- | --- | --- | --- |
| Erlittener Schaden · Helden, Motorrad, Aerodyne, Erinnerungen | 65 % | 100 % | 135 % |
| Eigene Treffer gegen normale Gegner, Jackal/Kenzō, Verfolger und Minotauren in Erinnerung III | 125 % | 100 % | 85 % |
| Angriffserholung normaler Gegner | langsamer | bisheriges Tempo | schneller |
| ICE-Boss · Phasentempo und Kugelgeschwindigkeit | 85 % | 100 % | 115 % |
| Passwort-Versuche | 6 | 4 | 3 |
| Hardware-Versuche | 5 | 3 | 2 |
| Rauschfilter-Toleranz | ±6 | ±4 | ±2 |
| Matrixpuffer | ein zusätzlicher Platz | bisherige Größe | bisherige Größe |
| Arcade-CPU | reagiert langsamer, blockt seltener | bisheriges Verhalten | reagiert schneller, blockt häufiger |

Schadenswerte werden auf ganze Punkte gerundet; ein positiver Treffer verursacht mindestens einen Punkt. Der Wechsel passt die Regeln für folgende Treffer an und heilt keine Figur. Laufende Hacks behalten ihr beim Öffnen festgelegtes Budget, neu geöffnete Verbindungen nutzen die aktuelle Auswahl. RESET stellt das jeweilige Passwort-Budget wieder her.

## Erhaltene Spielregeln

- Storyabläufe, Kapitel, Schauplätze und Originalgrafiken bleiben erhalten. Gegner bekommen kein gedehntes Standbild und keine beschleunigte Warnanimation; normale Gegner ändern nur ihre Angriffserholung.
- Jackals Übergabe bei halber Gesundheit, Rüstung und Lebensuntergrenzen bleiben geschützt. Cheats behalten ihre bisherige Wirkung.
- Ravens Datenextraktion scheitert weiterhin nach den bestätigten **drei Treffern**. Der ICE-Boss behält acht Kernpunkte, sieben Salven und höchstens zwei verlorene Kernpunkte pro Öffnung. Erinnerung II bleibt ein 45-Sekunden-Überlebenskampf.
- Im lokalen/WLAN-Koop gilt die gemeinsame Schwierigkeit der simulierten Partie beim Host. Beide Helden nutzen dieselben Regeln. Ein Arcade-Duell zweier Menschen behält auf allen Stufen identische Kämpferwerte und Trefferregeln; dort wird keine CPU benötigt.

## Technik und Prüfung

`GameDifficulty` / `DifficultySettings` enthält die gemeinsamen Profile und die gespeicherte Auswahl. Treffer werden genau einmal an der jeweiligen Schadensgrenze angepasst; maximale Lebenswerte, Speicher-/Szenen-IDs und Missionsfortschritt bleiben stabil. Das Optionsfenster nutzt weiterhin Pixelrahmen, Schrift und die vorhandene Popup-Ebene; A bestätigt, B schließt zuerst die Liste.

Prüfungen: 107 neue Schwierigkeitsprüfungen sowohl headless als auch nativ, 74 Anzeigeprüfungen, 152 Sprachprüfungen, 67 Hackregeln und 41 ICE-Boss-Prüfungen bestanden. Sie prüfen echte Schadensaufrufe, Controller-Ereignisse, Konfigurationsfehler, alle acht Hackkontexte auf allen Stufen, CPU-Reaktion und unveränderte Boss-/Storygrenzen.


![Hardware-Reparatur auf Schwer: zwei Versuche, unveränderte Pinlogik](previews/difficulty-repair-hard-en-v071.png)

Zusätzlich bestanden die Grundspiel-Regressionssuite (386 Prüfungen), Erinnerung II (69) und Erinnerung III (79). Katalogprüfung: 2.327 Prüfungen ohne Fehler.

[Maschinenlesbarer Nachweis](pruefungen/v071-schwierigkeit/nachweis.json) · [Reproduzierbare QA-Aufnahme](../tools/difficulty-v071/README.md). Physische Android-/Windows-/Mac-Spieltests und ausführliches Spieler-Balancing stehen aus; geprüft wurde mit echten Godot-Ereignissen und nativem Linux-Rendering.

Alle Bilder sind native Spielaufnahmen bei 1280×720 mit den bestehenden Grafiken, keine neu generierten Assets.
