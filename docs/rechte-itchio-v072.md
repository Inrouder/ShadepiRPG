# Rechtehinweise und itch.io-Vorbereitung

**v0.72.0 · CodexAI · 7. Dezember 2026.** [Ausführlicher Rechtebericht](legal/README.md) · [itch.io-Seitenpaket](itchio/README.md) · [Nutzungshinweis](../legal/PROJECT-USE-NOTICE.txt).

## Sichtbares Ergebnis

![Vollständige Lizenzen in den Spieloptionen](previews/credits-licenses-v072.png)

Unter **Optionen → Credits / Lizenzen** sind Projekt-/Musikhinweise, Font-/SFX-Lizenzen und die tatsächlichen Lizenz-/Copyright-Ausgaben der laufenden Godot-Engine verfügbar. Tastatur, Maus, Touch und Controller nutzen dieselbe Fläche. Die Oberfläche kann Deutsch/Englisch anzeigen; Original-Lizenztexte werden unverändert gelesen. B/Esc schließt das Kindfenster und gibt den Fokus zurück an die Optionen.

Die kostenlosen MIT-/OFL-/CC0-Komponenten sind konkret zugeordnet; vollständige Texte gehören in alle Exporte und zusätzlich neben die nativen Download-Binaries. Der Abspann nennt nun auch Font-Autoren und Tonquellen. Die eigene Story, Grafiken und Musik wurden nicht pauschal CC0/MIT lizenziert.

## Seitenvorschau

![Desktop-Vorschau des itch.io-Seitenkonzepts](previews/itchio-page-v072.png)

![Mobile Vorschau derselben Seite](previews/itchio-mobile-v072.png)

Das Paket enthält eine eigenständige responsive HTML-Vorschau, kopierbare deutsche/englische itch-Beschreibungen, vorhandene Spielaufnahmen, Metadaten/Theme-Farben und eine konkrete Einrichtungsanleitung. Die native itch-Seite wird über deren Editor aufgebaut; ein Custom-CSS-Zugang oder ein HTML5-Spiel-Export wird nicht vorausgesetzt. Die Bildquellen und Aufnahmestände stehen im Paket. Es wurden keine neuen Figuren-/Gameplaybilder erzeugt.

Die Vorlage beschreibt den jetzigen Quellstand. Öffentliche v0.69.2-Downloads bleiben unverändert und enthalten nicht alle neuen Funktionen. Ein neuer passender Spiel-Build und die Klärung der konkret offenen Rechtepunkte gehören vor den tatsächlichen itch-Upload.

## Tatsächlich ausgeführte Prüfungen

| Prüfung | Ergebnis |
| --- | --- |
| Rechteinventar / Quellenzuordnung | 235 Medien gehasht, 18 CC0-Importrezepte und 23 Syntheseausgaben zugeordnet; Kopien von MIT/OFL und vier Exportfilter geprüft. Kein Rechtsfreigabe-Automatismus. |
| `tests/legal_credits.gd` | 52 Prüfungen, 0 Fehler; headless und nativ mit OpenGL/Mesa, echte Pad-Events, Scrollen, Bereiche, Fokus und Originaltexte. |
| Export-PCK | Linux-PCK gebaut; aus separatem Arbeitsordner ohne lose Projektdateien alle neun Volltexte und den Credits-Dialog geladen. Dokumentationsarchive nicht im PCK. |
| `tests/hq_display.gd` | 66 Prüfungen, 0 Fehler; gemeinsame Optionen, Anzeigemodi und Fokus-/Canvas-Lebenszyklus. |
| `tests/localization.gd` | 152 Prüfungen, 0 Fehler; Sprachwechsel und Katalog. |
| `tests/difficulty.gd` | 107 Prüfungen, 0 Fehler; Optionsauswahl und bestehende Balancegrenzen. |
| `tests/lake_sequence.gd` | 59 Prüfungen, 0 Fehler; tatsächlicher Schlussablauf mit erweitertem Abspann und sauberem Overlay-Abbau. |
| `tests/run.gd` | 386 Prüfungen, 0 Fehler; bestehende Kapitel-, Kampf-, Speicher- und Menüverträge. |
| Repository / Sprache | 7014 Repository-Prüfungen sowie 2356 Katalogprüfungen für 1092 Nachrichten, jeweils 0 Fehler. |
| Mac-Werkzeuge | Zwei Paketierungs-/Vorbereitungsprüfungen, erfolgreich; kein nativer Mac-Build in dieser Umgebung. |
| Native Browserprüfung | Chromium über lokalen HTTP-Testserver: Desktop 1440 px, Mobil 390 px, jeweils alle sieben Bildinstanzen geladen, kein horizontaler Überlauf. Keine fremden Webfonts oder Tracking-Skripte. |

Die normalen Repository- und Lokalisierungs-Audits werden vor dem Commit ebenfalls ausgeführt. Die Testläufe nutzen isolierte `/tmp/shadepi-*`-Nutzerdaten. Vorhandene Spielstände, Schwierigkeit und Sprachpräferenz des Nutzers wurden nicht überschrieben.

Keine neue Windows-/Mac-/Android-Binary-Abnahme und kein kompletter manueller Durchspieltest. Der lokale PCK-Nachweis prüft Ressourcen/Paketierung mit dem vorhandenen Godot-Binary, nicht native Exporttemplates sämtlicher Plattformen. Die bestehenden CI-Builds führen die plattformspezifischen Exporte aus. Signaturverwaltung bleibt wie vereinbart beim Nutzer.

## Rechtliche Grenze

**Kein uneingeschränktes „alles legal/lizenzfrei“.** Nutzer bestätigt eigene Story/Bilder und Suno-Pro-Musik. Aktiver Arasaka-/Militech-Dialogtext wurde ersetzt. Offene Punkte bleiben insbesondere Fremdlogos im gewünschten Startbild, die ursprünglichen Zeichen unter den Hangarabdeckungen und aktuelle, wegen Netzsperre nicht abrufbare Anbieterbedingungen. Konkrete Dateien und nächste Schritte stehen im [Rechtebericht](legal/README.md). Deshalb keine automatische itch-/Release-Veröffentlichung.
