# itch.io-Seitenpaket

**v0.72.0 · CodexAI · 7. Dezember 2026.** [Rechteprüfung](../legal/README.md) · [Gestaltete lokale Vorschau](index.html).

![Seitenvorschau](../previews/itchio-page-v072.png)

Die Texte und Bilder sind vorbereitet. Es wurde keine itch.io-Seite angelegt oder veröffentlicht. Die aktuelle Oberfläche und die aktuellen itch.io-Regeln konnten wegen der aktiven Netzwerkbegrenzung nicht live geprüft werden; Feldnamen können abweichen. Vor dem tatsächlichen Upload die offenen Punkte im Rechtebericht klären. Die vorhandenen **v0.69.2-Downloads enthalten die neuen Sprachen, Schwierigkeiten und Lizenzhinweise noch nicht**. Die Beschreibung setzt einen dazu passenden neuen Build voraus.

## Dateien verwenden

| Datei | Zweck |
| --- | --- |
| `index.html` + `page.css` + `images/` | Vollständige lokale, responsive Gestaltungsvorschau; `index.html` im Browser öffnen. Keine Website- oder Web-Spiel-Datei für den itch-Upload. |
| `description.de.html` | Fertiger deutscher Beschreibungstext mit Screenshots. |
| `description.en.html` | Englische Alternative; auch unterhalb der deutschen Fassung verwendbar. |
| `page-settings.json` | Titel, Kurzbeschreibung, Tags, Farben, Plattformen und ehrliche KI-Angaben. Keine API-Zugangsdaten. |
| `images/` | Bytegleiche Spielaufnahmen und vorhandenes Spiel-Icon für die Seite; keine neue Art Direction. |

## In itch.io eintragen

1. Ein neues **Download-Spiel** erstellen, Titel **Shadepi · Echos in Neon**, Status **In development**. Bei Preis **No payments** wählen, damit der Download ohne Zahlung angeboten wird. Kein HTML5-/Browser-Spiel auswählen: Dieses Paket ist eine Produktbeschreibung, kein Web-Export.
2. Beschreibung in den HTML-/Quelltextmodus des Editors übernehmen: Inhalt von `description.de.html` bzw. `description.en.html`. Die beiden Fragmente enthalten nur einfache HTML-Elemente, keine Skripte oder externen Schriftarten. Vor dem Speichern in der Vorschau kontrollieren.
3. Die Bildadressen zeigen auf die öffentlichen Dateien dieses GitHub-Branches `main` und funktionieren nach dessen Push. Stabiler ist, die fünf Screenshots über den itch-Editor hochzuladen und die `src`-Adressen durch die dort erzeugten Bildadressen zu ersetzen. Der lokale ZIP-Inhalt wird durch Einfügen des HTML-Texts **nicht** mit hochgeladen. Keine `file://`- oder relativen lokalen Bildpfade in die itch-Beschreibung übernehmen.
4. Die Bilder `01` bis `05` zusätzlich als Screenshot-Galerie hochladen. Für Cover/Banner im itch-Editor einen passenden Ausschnitt aus `01-neon-city.png` wählen; der Quellstand enthält bereits Menübeschriftung. `game-icon.png` ist das vorhandene Drachensymbol, kein eigens erstelltes Seitenbanner. Die vorgeschlagenen Formate gegebenenfalls an die aktuellen Editor-Vorgaben anpassen. Das Startbild mit Fremdfirmenlogos ist bewusst kein Marketing-Cover.
5. Über den Theme-Editor dunklen Hintergrund `#090d16`, Fläche `#101725`, Text `#eef3ed`, Links/Buttons `#83e5d4`, Akzent `#e5b977` einstellen. Die eigenständige Vorschau nutzt ein zusätzliches CSS-Layout; dieses lässt sich nicht durch Einfügen in den Beschreibungseditor unverändert auf itch übertragen. Eine Custom-CSS-Freischaltung wird nicht vorausgesetzt.
6. Passende neue Windows-/Linux-/Mac-ZIPs und Android-Test-APK als Downloads hochladen und Plattformen korrekt markieren. Die ganzen nativen ZIPs samt Lizenzordner übernehmen, keine einzelne EXE ohne Hinweise. Godot-Projekt/Quellarchiv und Universums-PDFs gehören **nicht** automatisch zum Spielerdownload. Keine nicht existierenden Download-URLs einfügen; itch.io erzeugt die Download-Buttons aus den Uploads.
7. Soweit angeboten, KI-Nutzung wahrheitsgemäß angeben: KI-unterstützte Bilder, Programmierung und mit Suno erstellte Musik; Story, Figuren, Songtexte und kreative Leitung durch Shadepi. Keine Franchise-Zugehörigkeit oder offizielle Altersfreigabe behaupten. Die Inhaltsangaben aus der Vorlage übernehmen.
8. Seite zunächst als Entwurf prüfen: Screenshots, Smartphone-Ansicht, Bildquellen, vollständige Downloads, Sprache und Warnhinweise. Erst danach selbst veröffentlichen.

**Keine feste Spieldauer, Mindesthardware, Store-Zertifizierung oder vollständige Fehlerfreiheit versprochen.** Dafür liegen keine passenden Messungen/Freigaben vor. Mac-Notarisierung und physische Android-Abnahme werden ebenfalls nicht behauptet.

## Bildherkunft

| Paketbild | Unveränderte Quelle / Aufnahmestand |
| --- | --- |
| `01-neon-city.png` | `docs/previews/language-menu-en-v070.png`, v0.70.0 |
| `02-hacking.png` | `docs/previews/language-hack-en-v070.png`, v0.70.0 |
| `03-neon-kombat.png` | `docs/previews/arcade-quarter-v067.png`, v0.67.0 |
| `04-pursuit.png` | `docs/previews/drive-after-v065.png`, v0.65.0 |
| `05-moonlit-path.png` | `docs/previews/trail-point-2-v0691.png`, v0.69.1 |
| `game-icon.png` | `assets/icon.png`, v0.69.2 |

Die Quellen zeigen weiterhin vorhandene Spielinhalte. Sie sind Bildnachweise ihres jeweiligen Aufnahmezeitpunkts, kein neuer vollständiger Durchspielnachweis. Die Vorschau zeigt keine finalen Story-Enthüllungen.

## Paket reproduzieren

`python3 tools/legal/build_itch_bundle.py /absoluter/ausgabeordner`

Erstellt `ShadepiRPG-itchio-v0.72.0.zip` mit Seite, Beschreibungen, Bildern, Rechtsbericht, Inventar, Belegen und vollständigen Lizenztexten. Das ZIP enthält keine Spielbinaries und keine Geheimnisse. Es ersetzt keine neue Spielveröffentlichung.
