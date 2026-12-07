# Rechte- und Lizenzprüfung für die kostenlose itch.io-Fassung

**v0.72.0 · CodexAI · 7. Dezember 2026.** [Seitenpaket](../itchio/README.md) · [Medieninventar mit SHA-256](media-inventory.json) · [Mitgelieferte Hinweise](../../legal/README.txt).

**Ergebnis: Lizenzdokumentation ergänzt; keine vollständige rechtliche Freigabe.** Die nachgewiesenen MIT-, OFL- und CC0-Bestandteile sind grundsätzlich mit einer kostenlosen Spieleveröffentlichung vereinbar, sofern ihre Bedingungen eingehalten werden. Das gesamte Spiel ist deshalb weder „lizenzfrei“ noch automatisch Open Source. Für Musik, Projektgrafik und Story liegen die unten beschriebenen Nutzererklärungen vor. Marken-/Motivrechte und aktuelle Anbieterbedingungen bleiben teilweise offen.

![Im Spiel lesbare vollständige Lizenztexte](../previews/credits-licenses-v072.png)

## Was tatsächlich geprüft wurde

Stand: `main` 0.71.0, Commit `6acfc64074b1ca306f99d191080dd5639dd577e9`, anschließend Änderungen dieser v0.72.0. Vor Arbeitsbeginn wurden sämtliche Remote-Branches abgeglichen; kein neuerer Spielstand war vorhanden.

- Alle **235 Medienquellen unter `assets/`** inventarisiert und gehasht: 174 PNG, 11 WebP, 41 WAV, 6 MP3, 2 TTF, 1 ICO. Auch ausdrücklich ausgeschlossene Referenz-/Backup-Dateien sind erfasst; „exportfähig“ beweist keine tatsächliche Laufzeitverwendung. Importdateien zählen nicht als zusätzliche Herkunftsnachweise.
- Aktive Skripte und deutsche/englische Dialoge auf konkrete Fremduniversums-Namen durchsucht; fünf Dialog-/Titelstellen ersetzt. Godot-Lizenzdateien, Font-Metadaten, Sound-Importrezept und vorliegende Quellen-/Lizenztexte gelesen. Hochrisiko-Hangarbilder und Startbranding gesichtet. Das ist **keine Einzelbildprüfung aller Pixel oder externe Ähnlichkeitsrecherche**.
- Exportfilter und Windows-/Linux-/Mac-Paketierung um vollständige Offline-Hinweise ergänzt; Android erhält dieselben Texte im Spielpaket. Engine-Bibliotheken werden zusätzlich aus dem tatsächlich laufenden Godot-Binary abgefragt.
- Quellcode-Rekonstruktion, historische Dokumentation, Original-Universumsarchiv und Herstellungswerkzeuge berücksichtigt. Die Rekonstruktion aus einem früheren eigenen Spiel-Export begründet für sich allein keine Rechte an dessen Inhalten.

## Befunde nach Bestandteilen

| Bestandteil | Rechtsgrundlage / Nachweis | Ergebnis und Grenze |
| --- | --- | --- |
| Godot 4.7.2 | MIT, vorhandene vollständige Lizenz und Copyright-Sammlung | Lizenz-/Copyright-Texte mitliefern. Die laufende Engine liefert zusätzlich die plattformspezifischen Bibliotheksnachweise im Credits-Fenster. Keine Übertragung von MIT auf sämtliche Spielinhalte. |
| ShadepiPixel.ttf | Umbenannte Jersey-10-Modifikation, Copyright 2023 The Soft Type Project Authors, SIL OFL 1.1 | Namens-/Lizenzangaben in der TTF stimmen mit dem beigefügten OFL-Nachweis überein. Metriken und eigene Pixelsymbole wurden geändert, reservierter Originalname nicht als Fontname beibehalten. Vollständigen OFL-Text mitliefern. |
| Silkscreen-Regular.ttf | Copyright 2001 The Silkscreen Project Authors, SIL OFL 1.1 | Metadaten und vollständiger OFL-Nachweis stimmen überein; jetzt auch im Spiel-/Downloadpaket. |
| 18 importierte WAV-Ausgaben | CC0-Quellen laut Importrezept: Superpowers, Kenney, qubodup | Quellen, Bearbeitung und Autoren zugeordnet. Vollständiger CC0-Text liegt bei. Bei Kenney/qubodup teilweise nur Mirror-Nachweise, keine aktuelle Originalseiten-Abfrage oder neue Audio-Identitätsprüfung. |
| 23 übrige WAVs | Projekteigene Synthesewerkzeuge | Jeder Ausgabe ein vorhandenes Herstellungswerkzeug zugeordnet; nicht mit den fremden CC0-Aufnahmen vermischt. Generatoren nicht erneut ausgeführt und bestehende Audio-Dateien nicht überschrieben. |
| Sechs MP3s | Nutzerbestätigung: eigene Suno-Ergebnisse, Pro-Plan und Nutzungsrechte | Als Erklärung vom 7.12.2026 dokumentiert; keine Kontobelege oder Erzeugungszeitpunkte unabhängig geprüft. Nicht CC0. Aktuelle Suno-Bedingungen wegen Netzsperre nicht nachgelesen. |
| Story, Figuren, Projektbilder | Nutzerbestätigung: eigene Story/Bilder; dokumentierte KI-Unterstützung | Erklärung dokumentiert, kein unabhängiger Rechtekettennachweis. Fremdlogos, fremde Vorlagen oder erkennbare Franchise-Motive werden dadurch nicht automatisch frei. Reine KI-Ausgaben sind nicht pauschal urheberrechtlich geschützt. |
| Code und Build-Werkzeuge | Projektentwicklung; kein bisheriger pauschaler Open-Source-Lizenztext | Öffentliche GitHub-Sichtbarkeit ist keine beliebige Weiterverwertungslizenz. Build-Abhängigkeiten wie Canvas, Pillow, fontTools und LIEF sind nicht dadurch Bestandteil des ausgelieferten Spiels. Bei späterer Bündelung separat prüfen. |

Die sechs MP3s sind `Boss.mp3`, `Fight.mp3`, `Level.mp3`, `Level2.mp3`, `Level3.mp3` und `menu.mp3`. Ihre Kapitelzuordnung bleibt erhalten. Die Nutzerangabe „mit Pro-Plan freigegeben“ wird nicht als geprüfter Vertragstext oder als kostenlose Universal-Lizenz dargestellt. Für die eigenen Unterlagen sollten Erzeugungsdaten, damaliger Tarif, Rechnung und Exportquellen erhalten bleiben. Ein nachträgliches Pro-Abo allein würde eine frühere Free-Erzeugung nicht automatisch belegen; eine solche Free-Erzeugung wurde hier nicht angegeben.

## Belegte Tonquellen

| Quelle | Geprüfter Commit | Gelesener Nachweis |
| --- | --- | --- |
| [Superpowers / Sparklin Labs](https://github.com/sparklinlabs/superpowers-asset-packs/tree/e8674a03ab4456802f71f848c4df79eccca23f7a) | `e8674a03ab4456802f71f848c4df79eccca23f7a` | Root-LICENSE CC0, README nennt Pixel-boy und freie kommerzielle Nutzung. [Lokale README](evidence/superpowers-README.md), vollständiger Text unter `legal/CC0-1.0.txt`. |
| [Kenney Impact, Mirror](https://github.com/Boyquotes/kenney-impact-sounds-for-godot/tree/999dd1684873f8b020a3aa5b26e713da21688924) | `999dd1684873f8b020a3aa5b26e713da21688924` | [Vollständige CC0-Datei des Mirrors](evidence/kenney-impact-LICENSE.txt). |
| [Kenney Sci-Fi, Mirror](https://github.com/Boyquotes/kenney-sci-fi-sounds-for-godot/tree/c094967fe930c57ddb376f67c75f8aa0296690b7) | `c094967fe930c57ddb376f67c75f8aa0296690b7` | [Vollständige CC0-Datei des Mirrors](evidence/kenney-scifi-LICENSE.txt). |
| [qubodup / Atomcut-Mirror](https://github.com/novincode/atomcut-library/tree/05e318144f9c28716de617f64b4d7b4f66562ad3/packs/opengameart-15-vocal-male-strainhurtpainjump-sounds) | `05e318144f9c28716de617f64b4d7b4f66562ad3` | [Pack-Metadaten](evidence/qubodup-pack.json) nennen Autor, Originalquelle und CC0-1.0. Die Original-OpenGameArt-Seite war nicht abrufbar. |

Das aktuelle Importrezept nennt für jede der 18 Ausgaben die Originaldateien, Schichten, Tonhöhen, Kürzungen und Pegel. Das Inventar übernimmt diese Angaben ohne Ausführen des Generators. Ein Mirror-Lizenztext ist ein Herkunftsbeleg, keine Garantie über unbekannte vorgelagerte Rechte.

## Fremduniversum und Logos: vor itch.io noch offen

1. **Aktiver Text bereinigt:** Arasaka und Militech sind aus den aktiven deutschen/englischen Dialogen und Titeln entfernt. Ravens Vater arbeitete nun „beim Konzern“, das Ziel ist der „Konzern-Tower“, der Mech heißt „Minotaurus-Kampfmech XC2534S“. Keine neue Verbindung des Bösewichts zu KOBAN-TEC erfunden. Historische Berichte und unveränderte Original-PDFs bleiben Quellenarchiv, kein aktueller Storyauftrag. Die Veröffentlichungsbeschreibung wirbt für ein eigenständiges Cyberpunk-Universum ohne Shadowrun-/Cyberpunk-2077-Lizenzbehauptung.
2. **Hangar-Quellen:** In beiden aktiven Hangaransichten ersetzt bereits die vorhandene **opake KOBAN-TEC-Abdeckung** das frühere Flaggenzeichen. Die ursprünglichen PNGs `assets/world/painted/hangar.png` und `assets/story/departure/hangar-empty.png` enthalten darunter weiterhin das alte, Arasaka-ähnliche Zeichen und werden als Ressourcen mit exportiert. Sichtbar überdecken reicht für eine vollständig bereinigte Mediendatei nicht. Vor einer als markenbereinigt beworbenen itch-Veröffentlichung sollten die beiden Hintergrundquellen selbst ohne dieses Zeichen vorliegen. Das Audit kennzeichnet diese Dateien ausdrücklich als offen. Es wurde kein Ersatzbild ohne Sichtabnahme generiert.
3. **Startbild:** `docs/Game Logos.png` / `assets/branding/game-logos.png` enthält echte OpenAI- und Claude-Logos. Das vom Nutzer ausdrücklich bytegleich gewünschte Bild bleibt erhalten. Eine neutrale Danksagung in Textform ersetzt keine Erlaubnis zur Logo-Verwendung. Aktuelle Markenrichtlinien/Freigaben prüfen oder vor öffentlicher Veröffentlichung eine Variante ohne diese Fremdlogos verwenden. Der beigefügte Hinweis behauptet keine Partnerschaft; er macht eine unzulässige Logo-Nutzung nicht zulässig. Die itch-Marketingbilder verwenden dieses Startbild nicht.
4. **Gestaltung und Titel:** Namensentfernung allein klärt keine geschützten übernommenen Designs, Referenzbilder, Musik-Samples oder Markenähnlichkeiten. Besonders der Minotaurus-Mech und aus älteren Vorlagen rekonstruierte Bilder brauchen bei konkreter Franchise-Nähe eine gestalterische Herkunftsprüfung. Eine internationale Markenregister-/Ähnlichkeitsrecherche für „Shadepi“, „KOBAN-TEC“ oder „NEON KOMBAT“ wurde nicht durchgeführt. Es wird keine neue Franchise-Freigabe behauptet.

## Brauche ich für mein eigenes Werk eine gekaufte Lizenz?

**Normalerweise nein.** In Deutschland entsteht Urheberrecht an einer hinreichend persönlichen menschlichen Schöpfung grundsätzlich durch die Schöpfung selbst; es muss nicht kostenpflichtig registriert werden. Eine Lizenz ist die Erlaubnis, die ein Rechteinhaber anderen gibt. Für die kostenlose Nutzung deiner eigenen Rechte musst du dir keine Lizenz von dir selbst kaufen. Aufbewahrte Entwürfe, Quelldateien, Datumsnachweise und Rechtevereinbarungen helfen, die Herkunft zu belegen.

Das gilt nicht automatisch für reine KI-Ausgaben, fremde Referenzen, Marken oder Beiträge anderer Personen. Ob und in welchem Umfang Schutz besteht, hängt von den menschlichen schöpferischen Beiträgen und dem anwendbaren Recht ab. Die Zustimmung eines Bild-/Musikdienstes zur Nutzung und urheberrechtlicher Schutz des Ergebnisses sind unterschiedliche Fragen.

Die neue **[kostenlose Spielerlaubnis](../../legal/PROJECT-USE-NOTICE.txt)** gestattet Download, Installation, privates Spielen und eigene Sicherungskopien. Story-/Grafikrechte werden nicht pauschal verschenkt; fremde MIT-/OFL-/CC0-Rechte werden nicht eingeschränkt. Es wurde bewusst keine CC0-/CC-BY-/MIT-Lizenz über das gesamte Projekt gelegt. Für eine spätere freie Weiterverwertung des Quellcodes oder der Kunstwerke kann gesondert eine passende Lizenz gewählt werden. Der Text ist ein einfacher projektspezifischer Nutzungshinweis, kein anwaltlich geprüfter Vertrag.

## Netzgrenze und noch nachzulesende Bedingungen

Am Prüfdatum lieferten direkte Abrufe der Suno-, itch.io- und Anbieter-/Fan-Content-Seiten **HTTP CONNECT 403**. GitHub-Quelltexte waren erreichbar; diese wurden regulär gelesen. Es wurden keine Proxy-Umgehungen eingesetzt. Auf ausdrücklichen Nutzerwunsch wurde ein Entwurf für gezielte Netzfreigaben gespeichert. Das schaltet die laufende Netzrichtlinie nicht automatisch frei.

Vor endgültiger Veröffentlichung aktuelle Originalbedingungen nachlesen: [Suno](https://suno.com/terms), [Suno-Hilfe](https://help.suno.com/), [itch.io-Bedingungen](https://itch.io/docs/legal/terms), [itch.io-Qualitätsregeln](https://itch.io/docs/creators/quality-guidelines), [OpenAI-Marken](https://openai.com/brand/), [Anthropic](https://www.anthropic.com/). Bei fremder Franchise-Nähe nicht auf die bloße Kostenfreiheit vertrauen. Eine Fan-Content-Regelung wurde **nicht** als Erlaubnis für dieses Projekt festgestellt.

## Laufzeit und Paketierung

- In den aktiven Skripten wurden keine HTTP-Clients, Analyse-/Werbe-SDKs oder externen Webaufrufe gefunden. Spielstände und Einstellungen liegen lokal in `user://`. Der optionale WLAN-Remote-Koop verbindet Geräte direkt per IP/ENet und überträgt Spielbild, Spielton und Steuerdaten; es wird kein öffentliches Matchmaking behauptet. Das ist eine Code-Durchsicht, keine Netzwerkverkehrs- oder Datenschutz-Zertifizierung. Für die spätere itch.io-Seite bleiben erforderliche Anbieter-/Kontaktangaben und die vom Plattformkonto abhängigen Datenschutzhinweise beim Veröffentlichenden; im Paket werden keine erfundenen personenbezogenen Angaben eingetragen.
- Haupt-/Pausenmenü: **Optionen → Credits / Lizenzen**. Bereiche „Projekt & Nutzung“, „Schriften & Ton“, „Engine & Bibliotheken“. Volltexte bleiben unverändert und werden nicht automatisch übersetzt; Bedienung und Überschriften sind Deutsch/Englisch.
- Maus/Touch: Bereiche und Zurück anklicken, Text scrollen. Tastatur: Tab/Fokus, Enter, Pfeile im Text, Esc. Controller: A auswählen, D-Pad im Text scrollen, LB/RB Bereich wechseln, B zurück. Zurück schließt nur das Credits-Fenster und stellt den Optionen-Fokus wieder her.
- Abspann nennt Godot/MIT, beide Font-Autorengruppen/OFL sowie Kenney, Pixel-boy/Sparklin Labs und qubodup/CC0. Die ursprünglichen kreativen Rollen bleiben erhalten.
- Alle vier Exportpresets nehmen `legal/*.txt` mit. Windows-/Linux-ZIPs enthalten zusätzlich `licenses/`, der Mac-Nachtrag übernimmt die zum Spiel-Tag gehörenden Hinweise. Der Android-Download behält die Hinweise im Spiel, ohne Zugriff auf dieses Repository zu benötigen.

## Reproduzieren und Grenzen

`python3 tools/legal/audit.py` prüft Inventar, Lizenzkopien, Tonzuordnung, Exportfilter und Fremdnamen im aktiven Text. Bei neuen Mediendateien Herkunft erst prüfen und dann bewusst `--write-inventory` verwenden. **Ein grüner Audit ist keine automatische Rechtsfreigabe.**

`python3 tools/legal/package.py AUSGABEORDNER` kopiert vollständige Hinweise neben native Binaries. `tests/legal_credits.gd` prüft echte GUI-Controller-Ereignisse, Originaltexte, Scrollen und Fokus-/Panel-Rückkehr. Der bebilderte [Arbeitsnachweis](../rechte-itchio-v072.md) hält die tatsächlich ausgeführten Prüfungen fest.

Eine kostenlose itch.io-Veröffentlichung ist technisch vorbereitet. Wegen der konkret aufgeführten Logo-/Quellbild- und Nachweisgrenzen wird sie hier **nicht als uneingeschränkt rechtssicher freigegeben oder automatisch veröffentlicht**.
