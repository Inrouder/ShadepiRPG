# Verbindliche Konsistenzvorlage für ShadepiRPG

**Rechte / itch.io v0.72.0 · CodexAI:** [Rechtebericht](docs/legal/README.md) und [Seitenpaket](docs/itchio/README.md). `legal/*.txt` muss in allen vier Exporten und als `licenses/` in nativen ZIPs enthalten sein. Original-MIT-/OFL-/CC0-Texte nicht übersetzen oder kürzen; Engine-Bibliotheken aus dem tatsächlich laufenden Binary anzeigen. Haupt-/Pausenoptionen öffnen dasselbe Creditsfenster; B schließt nur das Kindfenster, Fokus zurück zum Aufrufer. Abspann nennt konkrete Font-/SFX-Autoren. Neue Medien erst auf Herkunft prüfen, dann SHA-256-Inventar bewusst aktualisieren (`tools/legal/audit.py --write-inventory`); grüne Dokumentationsprüfungen sind keine Rechtsfreigabe. Nutzer bestätigt eigene Story/Bilder und Suno-Pro-Musik. Keine pauschale CC0-/MIT-Neulizenzierung des Spiels. Aktive Dialoge ohne Arasaka/Militech, keine neue KOBAN-TEC-Bösewicht-Verbindung; Originalarchive erhalten. Startbild-Fremdlogos und alte Zeichen unter der Hangarabdeckung sind weiterhin offen und ausdrücklich dokumentiert. Keine rechtssichere Freigabe behaupten, ohne diese Punkte zu klären. itch-Vorlage verlangt passende neue Builds, nicht alte v0.69.2-Downloads. Keine automatische itch-/Release-Veröffentlichung.

**Schwierigkeit v0.71.0 · CodexAI:** [Leicht/Mittel/Schwer](docs/schwierigkeit-v071.md) nutzen dieselben Figuren, Karten und Animationen. Mittel bewahrt die bisherige Balance. Kampfschaden, Erholung, ICE-Tempo, Hackreserven und CPU-Reaktion passen sich an; Storygrenzen und menschliche Arcade-Duelle bleiben erhalten. Gemeinsame gespeicherte Wahl im Haupt-/Pausenmenü, Erklärungen auf Deutsch und Englisch im bestehenden Pixelrahmen. Keine Lebenswerte beim Wechsel zurücksetzen oder Schaden doppelt skalieren.

**Sprachen v0.70.0 · CodexAI:** [Deutsch-/Englisch-Vertrag](localization/README.md). Figuren, Eigennamen, Geschichte, Quellgrafiken und Rätsellogik bleiben identisch. Menüs, Story, Ziele, Steuerungs-/Hackhilfen, Arcade und Credits verwenden denselben englischen PO-Katalog. Deutsch ist die Voreinstellung; Wechsel in Haupt-/Pausenoptionen wird separat gespeichert. Neue Texte in beiden Sprachen pflegen und tatsächlichen Umbruch vor passender Spielkulisse prüfen. Übersetzen vor Seitenumbruch, Glitch, Kürzen und Schriftmessung; keine übersetzten Anzeigezeilen als Speicher-/Netzwerk-ID verwenden.

**Game-Icon v0.69.2 · CodexAI:** [Quelle und Iconvertrag](docs/game-icon-v0692.md). `assets/icon.png` ist das neue 1024px-HQ-Drachensymbol; Nutzer-SVG und unveränderte Bildwerkzeugquelle unter `docs/branding/game-icon-v0692/`, früheres 128px-Icon im Dokumentationsarchiv. Android-Legacy und maskensichere Adaptive-/Monochrom-Ebenen unter `assets/branding/icon/`; ICO enthält 16/32/48/64/128/256px. Monochrom-OS-Maske kommt direkt aus dem SVG, keine neue Figuren-/Gameplay-Stilvorlage. Startbranding und Heldengrafiken bleiben unabhängig. Windows-Explorer-Ressourcen werden durch die bestehende `application/modify_resources=false`-Policy weiterhin nicht im Linux-Exporter umgeschrieben; ICO ist separat nutzbar, Fenster-Icon kommt aus dem Projekt-PNG. Vor einer Windows-Veröffentlichung Einbettung separat prüfen.

**Gesprächspunkte v0.69.1 · CodexAI:** [Wegführung und Nachweis](docs/gespraechsweg-v0691.md). Kapitel 7 endet nach der Landung zunächst bei `TRAIL_START` in der Lichtung. Gesprächspunkte 0–2 liegen auf der Waldkarte; tatsächliche Ritual-/Gesprächszeilen laufen über `play_trail_point` mit gepaarten Walkern. Erst nach Punkt 2 `reach_shore`, dann Punkt 3 Aufnahme/Kuss am See. `Beat.LAKE` muss `saved_point` 0–3 erhalten; Karten-/Wasser-/Colliderzustand aus diesem Index ableiten. Normales Szenenende im Wald darf niemanden ans Ufer teleportieren. Kontrollpunkt-ID `lake-shore` bleibt stabil, öffnet jetzt wirklich Punkt 3. Keine neuen Speicherfelder, Bilder, Rollen oder Änderungen am kosmischen Abspann.

**Kapitel-7-Epilog v0.69.0 · CodexAI:** [Ablauf und Abnahme](docs/see-epilog-v069.md). Aerodyne landet in separater `epilogue/clearing.png`, danach echte gemeinsame Geh-/Dialogstrecke zum vorhandenen See. Bei Raumwechsel Fahrzeug/Wasser/Kollision gemeinsam umschalten; kein unsichtbarer Lande-Collider am See. Ordensaufnahme bleibt freiwillig und vor dem Masken-/Kussmoment. Originalhelden, acht Kontaktbilder und sechs Drachenphasen erhalten; Nahaufnahmen mit weichen texturierten Fußschatten. `lake_petals.gd` bindet acht Rosenblatt-Phasen an die pausierbare Seeuhr; Windstoß beim Drachenschatten. `lake_epilogue.gd` ist CanvasLayer 8 (unter Director/Pause), kein root_only; unbekannter Schwarm erst nach Mond→Sterne→Galaxie, dann sieben Creditskarten nach Nutzerzuordnung. Pause/Skip/Abbruch/Kapitelladen dürfen keine Creditsfläche oder versteckten Figuren zurücklassen. Kapitel-/Speicher-IDs bleiben unverändert.

**Ordensnamen v0.68.1 · CodexAI (Nutzerbestätigung 22. November 2026):** Drake Gatnom = schwerer MG-Krieger (`heavy`), Swifty Dex = Roboterkopf/Kampfstab (`robot`), Tahiro Crow = Oni-Maske/Katana (`oni`), Shame Ly = weißer Ordenskrieger (`ly`). Diese Namen ersetzen frühere Rollenbezeichnungen und „Ly“ als Vollnamen. Interne IDs, Pfade, Spielstände, Bewaffnung und Schicksale bleiben erhalten. Im aktuellen NEON-KOMBAT-Kader sind diese vier Krieger noch nicht auswählbar; bei späterer Aufnahme dieselben Namen verwenden. [Zuordnung und Nachweis](docs/ordensnamen-v0681.md).

**Android/WLAN v0.62.0 · CodexAI:** [Bedienung und Plattformvertrag](docs/android-wlan-v062.md). Erste WLAN-Fassung ist Remote-Koop: ein Host simuliert und speichert, der Client zeigt Bild/Ton und sendet P2-Gamepadzustände. Keine zweite Story-Simulation. Geräte ausschließlich über `GamepadBindings.devices()` zuweisen; Touchgerät 100, Netzwerkgerät 101. Mehrfache Finger, gehaltene Trigger, Fokusverlust und Trennung müssen Tasten freigeben. Canvas-Ebenen mit `root_only` niemals ins HQ-Spielbild spiegeln; Popup-Ebene 1024 erhalten. Android-HQ maximal 1280×720, Desktop unverändert. Signierschlüssel und APKs außerhalb des Git; keine Behauptung physischer Handy-Abnahme ohne tatsächlichen Test.

**Stand v0.71.0 · CodexAI · 5. Dezember 2026; eingeführt mit v0.32.1.** Gilt für das gesamte Spiel und alle Mitwirkenden, ob Mensch oder KI. Vor Änderungen zusammen mit [AGENTS.md](AGENTS.md) lesen und die [Arbeitsvorlage](docs/vorlagen/konsistenz-auftrag.md) verwenden. Eine neuere ausdrückliche Nutzervorgabe hat Vorrang; bestätigte Änderungen anschließend hier und in den betroffenen Referenzen nachführen.

**Repository-Ordnung v0.46.2 · CodexAI:** [Statuskatalog](docs/repository-status.md) unterscheidet aktive Quellen, Vergleichsbilder, Sicherungen und verworfene Varianten. Entwicklungsarchiv unter `docs/archiv/` nicht als Laufzeit-/Grafikstandard verwenden. `legacy` in Erinnerung III bleibt aktiv; Nutzer-/Storyquellen unter `docs/universum/` bleiben verbindlich.

**Mobiles HUD v0.63.0 · CodexAI:** [Aktuelle Pixel-Bildtasten und Kreisstick](docs/touch-hud-v063.md). Große Textrechtecke sind durch transparente PNG-Ringe/Glyphen ersetzt; WLAN wird über die gemeinsame Menüliste geöffnet. Bedienflächen bleiben auf dem logischen Raster, Root-only-UI nicht ins HQ-Ziel spiegeln. Keine Figurgrafiken für UI-Symbole austauschen.

**Bedienung/Stabilität v0.64.0 · CodexAI:** [Aktueller WLAN-, Touch-, Pause-, Speicher- und Tonvertrag](docs/verbesserungen-v064.md). Arcade-Pause hält die Runde an; Touchbilder und Aktionen müssen zum aktiven Kontext passen. Originalgrafiken und Sampling bleiben unverändert. Weltkulissen sind bedarfsgeladen, separate Streambilder enthalten keine lokalen Host-Tasten; eingebettete Listen müssen sichtbar bleiben.

**Fahr-/Flugkino v0.65.0 · CodexAI:** [Neue Sichtfeld-/Überschlagsregeln und Storyanschluss](docs/fahrt-flug-v065.md). Gemeinsame Projektion erhält Kontakt-/Kollisionsanker; HUD und Landehandover bleiben korrekt. Rollkörper besitzt echte Seiten-/Unterbodenphasen. Die feste Außenansicht hinter dem Tor wird nur freigegeben, nicht mitgenommen. [Teil 8](docs/universum/teil-8/README.md) bestätigt Nomadenflug, Dialog und Zeitsprung vor dem bisherigen See-Anflug; originale Hauptfiguren unverändert.

**Nomadenflug v0.65.1 · CodexAI:** [Echtes Seitenprofil und anschließendes Nachtcockpit](docs/nomaden-cockpit-v0651.md). Nur der Wüstenflug verwendet `side-flight.png` mit eigenen horizontalen Düsenankern; ursprüngliche Drauf-/Landequellen bleiben aktiv. Vor Gesprächsbeginn ins an den Start angeglichene Nachtcockpit schneiden. Keine Fehlstart-/Schlagposen im ruhigen Gespräch verwenden.

**Szenen/Koop v0.66.0 · CodexAI:** [Aktueller Fehlerbericht und Bildbelege](docs/fehlerkorrekturen-v066.md). Jackals Nähe/Blickrichtung vor dem Duell und Shadepis Abgang in die sichtbare dunkle Gasse erhalten. Kapitel 2→3 bleibt im selben Versteck mit sichtbarem Weg zur Konsole. Garagenfahrt kontinuierlich durch echte Tor-Verdeckung, keine sichtbare Aktivierung an der Schwelle. Beweglicher ICE-Wächter behält die vorhandene Figurenquelle und ein stationäres Nahkampffenster. P2 Raven in Kenzōs Kampf und Rückweg, Naniten während der gebundenen Extraktion; Solo kämpft Shadepi allein.

**Arcade-Eingaben v0.67.0 · CodexAI:** [Steuerung und Nachweis](docs/arcade-inputs-v067.md). LMHS über J/K/L/H, U/I/O/P und X/Y/B/A; Touch sendet dieselben Facebuttons. Acht-Wege-Richtungen: feste Sprungbögen, Unten duckt, Zurück bzw. Unten-Zurück blockt hoch/tief. `fighter_input.gd` hält einen begrenzten absoluten Richtungsring und spiegelt bei Erkennung; 236/623 und 45-Frame-Charge kosten keine Energie, S ist EX für 50. Auto-Facing auch in der Luft; horizontale Ladung beim Seitenwechsel verwerfen. Pause/Rundenwechsel löschen Historie. Eigene bestehende HQ-Atlanten/Anker erhalten, Pose 15 für tiefe Haltung, keine Stauchung. Kampagnensteuerung bleibt unabhängig.

## Bebilderter Einstieg für das gesamte Spiel

**[Vollständige Stilbibel öffnen](docs/stilbibel/README.md)** · [Alle 23 Figuren mit eigenen Bildkarten](docs/stilbibel/figuren.md) · [Art Direction](docs/stilbibel/artdirection.md) · [Alle Schauplätze](docs/stilbibel/welten.md) · [Fahrzeuge und Requisiten](docs/stilbibel/fahrzeuge-requisiten.md) · [UI, FX und Ton](docs/stilbibel/oberflaechen-effekte.md).

![Alle vorhandenen Figuren und Gegnertypen als gemeinsame Referenz](docs/stilbibel/bilder/figuren-uebersicht.png)

Die Stilbibel enthält 31 aus bestehenden Spielgrafiken gerenderte Tafeln: einzelne Figurenansichten, 20 Hintergrundquellen, Fahrzeuge, neun Objektarten in drei Zuständen, sechs UI-Themen und Effektfamilien. Sie ist der visuelle Einstieg für jede neue Arbeit. Die folgenden Regeln beschreiben den gemeinsamen Arbeits- und Prüfstandard; das Heiligtum ist ein Anwendungsfall unter mehreren.

## 1. Vor Arbeitsbeginn

1. Lokale Änderungen prüfen und erhalten. Alle GitHub-Branches abrufen:

   ```sh
   git status --short
   git fetch origin '+refs/heads/*:refs/remotes/origin/*'
   git branch -r
   ```

2. Versionen **und tatsächliche Änderungen** auf den relevanten Branches vergleichen. Den passenden aktuellen Stand ohne Verlust fremder oder lokaler Arbeit übernehmen. Ein Branchname oder ein aktueller `main` allein beweist nicht, dass alle neuen Änderungen enthalten sind.
3. Betroffene Szene, ihre aktiven Ressourcen und den bisherigen Ablauf im Code ermitteln. Referenzgrafiken tatsächlich ansehen. Vorhandene passende Assets wiederverwenden; neue Grafiken gezielt erstellen.
4. Auftrag, Ausgangscommit, Referenzpfade und unveränderte Merkmale in der Arbeitsvorlage festhalten. Fehlende oder unbestätigte Angaben kennzeichnen, statt sie als Kanon zu ergänzen.

## 2. Welche Quelle gilt?

| Frage | Maßgebliche Quelle |
| --- | --- |
| Bestätigte Figurenmerkmale, Handlung und Korrekturen | Neueste ausdrückliche Nutzervorgaben; danach die bestätigten Angaben im [Universumsarchiv](docs/universum/README.md) und die dort verzeichneten Quellenunterschiede. |
| Wie eine Figur im Gameplay aussehen soll | Aktive Helden-Sprites und tatsächlich gerenderte Nachbarfiguren bei derselben Kamera und Spielgröße. Figurenblätter sichern die Identität; eine große Konzeptzeichnung ersetzt diesen Stilabgleich nicht. |
| Welche Grafik oder welcher Ablauf aktuell verwendet wird | Ressourcenverweise und Ablauf im aktuellen Code. Ein vorhandener Dateiname beweist keine aktive Verwendung. |
| Frühere Version, verworfener Entwurf oder Vorschlag | Als historisch beziehungsweise geplant gekennzeichnete Dokumente. Sie werden erst durch eine entsprechende Änderung zur aktuellen Umsetzung. |

Die ursprünglichen zwölf Figurenbilder sind als eingebettete Chatbilder beschrieben, nicht als lokale Originaldateien archiviert. Den nicht hochgeladenen Comic oder ein fehlendes Bild niemals als gesichtete Quelle ausgeben. Originalquellen nicht überschreiben. Eine technische Umsetzung wie Spritegröße oder Kamerazoom ist keine zusätzliche Lore-Angabe.

## 3. Referenzen für neue Arbeiten

Diese Auswahl bezeichnet den Stand bei Einführung der Vorlage. Wird eine aktive Quelle später geändert, die Zeile mit Version und Begründung aktualisieren.

| Bereich | Aktive Referenz und Verwendung |
| --- | --- |
| Shadepi im Gameplay | [shadepi.png](assets/sprites/heroes/shadepi.png), Darstellung über [PixelActor](scripts/pixel_actor.gd) und [SpriteAssets](scripts/sprite_assets.gd). Vorder- und Seitenansicht vor neuen Posen vergleichen. |
| Raven im Gameplay | [raven.png](assets/sprites/heroes/raven.png), dieselbe Darstellung. Besondere Handzauberposen und ihre Handanker: [raven-hand-cast.json](assets/sprites/heroes/raven-hand-cast.json). |
| Heiligtum: Sitz-, Bett- und Kontaktposen | **[poses-game.png](assets/story/sanctuary/poses-game.png)**, [Anker und Ausschnitte](scripts/sanctuary_tableau.gd), [Herkunft](assets/story/sanctuary/README.md). `poses.png` und `poses-seated.png` sind historische Blätter und keine aktuelle Stilvorlage. |
| Wohn-/Kompensatorraum | [chamber-connected.png](assets/world/painted/chamber-connected.png) und [compensator-clear.png](assets/world/painted/compensator-clear.png). Die Tür ist Teil des Wohnraums; der Sessel ist Teil der Posen. Kein zweiter Stuhl dahinter. |
| Hauptmenü | [start-heroes-hq.png](assets/menu/start-heroes-hq.png), [Menü-Laufzeit](scripts/start_menu_backdrop.gd), [Gestaltung](docs/live-startmenue.md). Die größere Menükomposition ist keine Vorlage für die Pixeldichte kleiner Gameplay-Figuren. |
| Kulissen und Atmosphäre | [painted_world.gd](scripts/painted_world.gd), [Ortsprofile](scripts/atmosphere_profiles.gd), [Designbericht](docs/design-atmosphaere.md). Eigene Karten und Transformationen der Erinnerungen berücksichtigen. |
| Gegner und Hand-/Pistolen-FX | [Kontaktanker](assets/sprites/npcs/contact-poses.json), [Kampfvergleich](docs/raven-gegner-kampf.md). Frame-, Fuß-, Hand- und Mündungsanker gehören zur Grafik. |
| Erinnerungsfiguren | Eigene Metadaten für [Angriff](assets/memories/attack/actors.json), [Lys Opfer](assets/memories/sacrifice/actors.json) und [Vermächtnis](assets/memories/legacy/actors.json), jeweils zusammen mit den referenzierten Atlanten. |
| Oberflächen und Hacks | [Pixel-UI](docs/pixel-ui.md), [Ravens Terminals](docs/ravens-terminals.md) und [Terminal-Oberfläche](scripts/terminal_ui.gd). |
| Musik | [Verbindliche Zuordnung und Austauschpfade](assets/music/README.md), umgesetzt in [music_library.gd](scripts/music_library.gd). |

### Sichtbare Referenzen aller Bereiche

Figuren und Art-Richtung werden über den [vollständigen Bildkatalog](docs/stilbibel/figuren.md) und die [Material-/Lichtregeln](docs/stilbibel/artdirection.md) abgeglichen. Die [Weltübersicht](docs/stilbibel/bilder/welten.png), [Objektgrößen neben Raven](docs/stilbibel/fahrzeuge-requisiten.md), [Fahrzeugansichten](docs/stilbibel/bilder/fahrzeuge.png) und [UI-/FX-Tafeln](docs/stilbibel/oberflaechen-effekte.md) sichern die übrigen Bereiche. Pro Figur und Objekt die passende aktive Quelle verwenden.

[Der dokumentierte Heiligtum-Stilbruch](docs/heiligtum-figuren-v032.md) bleibt ein Fehlerbeispiel. Er ist nicht die alleinige Gestaltungsvorlage des Spiels. Bekannte Unterschiede im übrigen Altbestand stehen in der [Art Direction](docs/stilbibel/artdirection.md#bekannte-unterschiede-im-altbestand).

## 4. Feste Figurenmerkmale

Für **alle 23 Figuren beziehungsweise visuellen Typen** gelten die individuellen Merkmale und Quellen im [bebilderten Figurenkatalog](docs/stilbibel/figuren.md), einschließlich Gegnern, Kriegern, Zivilpersonen, Meister und digitalen Formen. Die beiden Hauptfiguren sind hier zusätzlich als Kurzreferenz aufgeführt.

| Figur | Bei jeder neuen Ansicht und Pose erhalten |
| --- | --- |
| **Shadepi** | Schwarzer Kasa; geschlossene, segmentierte dunkle Metallmaske mit roten Augenlinsen; schwarzer Schal; dunkle taktische Weste mit Taschen, Protektoren und Handschuhen; lange ausgefranste Stoffbahnen; dunkle Stiefel; rotes Laser-Katana, sofern die Szene es zeigt. Gesicht nicht unbegründet enthüllen. Metall bleibt dunkles Metall, Stoff bleibt Stoff. |
| **Raven Black** | **160 cm**, lange schwarze Haare mit blauen Spitzen; rote Augen; goldenes Septum; schwarzer taktischer Anzug mit schmalen Cyan-Linien und Cyan-Kragenmodulen; rote Raben-Schulterembleme; Handschuhe, Gürtel, Holster und schwarze Stiefel. Bei kleinen Sprites Merkmale durch klare Pixelgruppen lesbar halten, ohne Kopf oder Schmuck zu vergrößern. |

Ravens frühere 168-cm-Angabe ist überholt. Für Shadepi hier keine unbestätigte Zentimetergröße ergänzen. Die vorhandenen Gameplay-Proportionen dienen als visueller Maßstab. Pose, Perspektive und Entfernung dürfen sichtbare Größen ändern; Identität und Körperbau bleiben erhalten. Ausdrucksvarianten nur gemäß Quelle und Szenenkontext einsetzen.

## 5. Grafik und Maßstab

- **HQ-Pixelart im Cyberpunk-Stil:** erkennbare Pixelcluster, differenzierte Schatten und materialgerechte Textur. Keine einfachen Vektorkörper, glatten Ersatzillustrationen oder bloß vergrößerten groben Sprites. Dateiauflösung allein ist kein Qualitätsnachweis.
- Die Referenz bei **tatsächlicher Spielgröße** vergleichen. Für dunkle Helden ruhige schwarze/gunmetallene Flächen mit gezielten Lichtkanten verwenden. Körnige Bronze-, Rost- oder Weißtexturen nicht über Stoff und schwarze Rüstung verteilen. Ortslicht darf die Figur beleuchten, aber ihre Materialfarben nicht ersetzen.
- Figuren-PNGs besitzen echten transparenten Außenraum. Weißes Papier, graue Matte, ungewollte Halos und abgeschnittene Haare oder Waffen sind Fehler. Ein harter Alpha-Shader ist kein Ersatz für ein passend freigestelltes Asset.
- Kamera, Perspektive, Lichtseite und Detaildichte an die aktive Szene anpassen. Kontaktschatten, Verdeckung und Bodenbezug zusammen mit dem Sprite prüfen.
- Farbwirkung aus der jeweiligen Referenz ableiten: Cyan/Magenta in der Stadt, warme Ordens-/Wohnräume, eigene virtuelle Farbwelt. Neue exakte Farbwerte nicht nachträglich als angebliche Originalpalette ausgeben.

### Technische Ausgangswerte des Helden-Renderers · v0.46.1 · CodexAI

Auf ausdrücklichen Nutzerwunsch wieder die Originale. Die v0.45.0-Variante unter `docs/archiv/assets/helden-v045/` ist verworfen und darf nicht automatisch erneut aktiviert werden.

| Eigenschaft | Aktueller Original-Heldenvertrag |
| --- | --- |
| Aktive Quellen | `assets/sprites/heroes/raven.png` und `shadepi.png`, unveränderte 1024×5120-Originale. |
| Raster | Acht Spalten, 32 Reihen: acht Richtungen, Bereitschaft/Gehen/Angriff/Treffer, acht Phasen pro Reihe. |
| Maßstab / Fußkontakt | Maßstab 0,5; Quell-Fußbasis Y=152, normaler Spriteversatz Y=-36. Sichtbare frontale Höhe ungefähr 57–59 Weltpixel, keine Zentimeterumrechnung. |
| Darstellung | Lineare Verkleinerung wie vor v0.45.0, übereinstimmende Körper-/Schattenframes. Bestehende Sonderangriffe und Hand-/Mündungsanker erhalten. |
| Sicherungen | Bytegleiche Kopien unter `backup-v0441`; Custom-Ersetzungen behalten ihren Vorrang. |
| Spielbild | Gameplay-Basis 640×360; Menü eigener Renderer in Fensterauflösung. |

Sonderatlanten für Sitzen, Liegen, Gegner oder Menü folgen ihren eigenen Metadaten. **Keinen universellen Maßstabsfaktor auf alle Grafiken anwenden.** Bei Schlafposen die Körperlänge statt der geringen liegenden Höhe vergleichen; bei Sitzposen Beinwinkel und Stuhlhöhe einbeziehen. Ein Atlaswechsel muss Körpergröße, Fußbasis und Schatten erhalten. Benutzerdefinierte Sprite-Ersetzungen gemäß `SpriteAssets.resolve()` respektieren.

**See v0.49.0 · CodexAI:** Aktive Kontakt-/Drachenquellen und feste Anker stehen im [See-Quellstatus](assets/story/lake/README.md). Echte Bildphasen statt transparenter Körper-Überblendung, Gesichtsschutz und anatomische Handzuordnung erhalten. Normale Originalhelden nicht ersetzen. Kapitel 7 nutzt vorhandenen Mond als Lichtursprung; Glanz und Schatten bleiben auf dem Wasser. Zentrales Menülayout enthält alle sichtbaren Kapitelaktionen und Hilfe im Rahmen. [Aktuelle Bilder](docs/mondsee-v049.md).

**ICE v0.50.0 · CodexAI:** Wächter nutzt acht reale Phasen aus `ice-guardian-combat.png`, Identitätsquelle bleibt `ice-guardian.png`. Cyaner offener Kern und violette Salve müssen unterscheidbar bleiben; Projektilursprung ist der Kern. Arena-Grafik, physische Deckung, Verdeckung und Zielpunkte gemeinsam transformieren. [Quellen und Spielansicht](docs/ice-kampf-v050.md).

**Netzavatar v0.50.1 · CodexAI:** Gewünschte Gittersilhouette aus Ravens aktiver Sprite-Transparenz, einschließlich Gehen und Handposen. Keine Rechteckmaske über die Figur legen oder Originalhelden ersetzen. [Darstellung und Rücksetzung](docs/netzavatar-v0501.md).

**HQ-Anzeige v0.51.0 · CodexAI:** [Anzeigemodus](docs/hq-anzeige-v051.md) nutzt vorhandene Originale bis zu echter Full-HD-Rasterung; größere Ausgaben vergrößern das fertige Bild. Logische Größe, Figuren-/Hand-/Fußanker und Kollisionen bleiben 640×360. Kein neu generierter Heldenersatz und keine pauschal hochgerechneten PNGs. Schattenkontakt und Bloom folgen weiterhin der Weltgröße.

**Dropdowns v0.51.1 · CodexAI:** [Popup-Korrektur](docs/dropdowns-v0511.md): eingebettete Listen dürfen nicht vom HQ-Präsentationsbild verdeckt oder herausgefiltert werden. Präsentation unterhalb der für eingebettete Fenster reservierten Ebene 1024 zeichnen; ursprüngliche CanvasItem-Masken nicht verändern. Geöffnete Listen zusätzlich im tatsächlichen Pixelbild prüfen.

**Arcade/Begleiter v0.61.0 · CodexAI:** Separate [Arcade-Atlanten](assets/arcade/README.md) besitzen 16 tatsächliche Posen je Figur; Originalhelden bleiben unverändert. Registrierung und Emissionsanker in `assets/arcade/fighters/atlas.json` sind Teil der Grafik. Die Karte einer Figur sichert die Identität, nicht das alte Animationsformat. Block, Sprung und K.O. sind echte Zustände; Trefferfenster und Kontaktbild müssen synchron sein. Aktive Begleiterquellen unter `assets/sprites/companions/` heißen `drone-hq.png` und `nanites-hq.png`. Frühere kleine Vorlagen sind nur Referenzen. Keine alte Generatorausgabe darüberkopieren.

## 6. Animation und räumlicher Kontakt

1. Ausgangspose, Übergang, Hauptaktion und Rückkehr als Folge ansehen. Verkleidung, Gesichtsform, Körperbreite und Detaildichte dürfen zwischen Frames nicht wechseln.
2. Fuß-/Sitz-/Liegeanker in Quellpixeln dokumentieren. Stuhl, Matratze und Plattform bleiben ortsfest; Hände treffen Maske, Handgelenk, Waffe oder Gerät tatsächlich. Bei einem Wechsel vom Lauf-Sprite zur Szenenpose die Fußpositionen im Weltkoordinatensystem vergleichen.
3. Ein Sitzender braucht passende Sitz-, Rücken-, Arm- und Fußkontakte. Eine Schlafende braucht eine echte Liegepose; einen stehenden Körper zu drehen ergibt keine glaubhafte Schlafanimation. Keine doppelten Möbel oder Figuren hinter den Posen.
4. Haar- und Stoffwind bewegt freie Enden. Kopf, Maske, Hände, Waffen und Standfüße bleiben verankert. Im Hauptmenü verschiebt die Maus die Figuren und Plattform nicht; Raven steht vollständig innerhalb der Plattformkante.
5. Ravens virtuelle Blitze beginnen an der offenen Hand; ihre Pistolenschüsse an der Mündung. Blickrichtung, Projektilursprung, sichtbarer Treffer und Spielregel passen zusammen. Ladebereitschaft, Auslösen, Treffer und Erholung bleiben unterscheidbar.
6. Nach Unterbrechung, Überspringen, Kapitelwechsel und Laden alle temporären Zustände zurücksetzen: Atlas, Pose, Rotation, Schatten, Aufhellung, Lichtstrom und FX. Asynchrone Szenenschritte dürfen die folgende Szene nicht mehr verändern.

Menü-Bodenkontakt ab v0.44.0 · CodexAI: feste Sohlenanker einschließlich Ravens separater Transformation aus `boot_contacts()`. Schatten bleiben im reduzierten Stil und vor der vorderen Dachkante sichtbar; keine Figurverschiebung als Kontaktkorrektur. [Neue Bildreferenz](docs/menue-kontrollpunkte.md). Test-Einstiege nur über den geprüften Katalog und separate Admin-Dateien; keine Normalstände durch Testvorbereitung überschreiben.

Menüreflexion ab v0.44.1 · CodexAI: Stadtmaterial und Kontaktshader verwenden dieselben Sohlenanker. Helle eingemalte Glanzspuren im unmittelbaren Standbereich dämpfen, dabei UV→Menü-Transformation der versetzten/vergrößerten Stadt beachten. Korrektur auch bei reduziertem Bildstil erhalten. [Vorher/Nachher](docs/menue-kontrollpunkte.md).

## 7. Szene, Bedienung und Ton

- Tower ab v0.33.0: Kenzō hält Raven vor Shadepis Eingreifen fest und bleibt nach der Niederlage bis zur geschützten Datenextraktion lebendig. Seine Inszenierung wird bewiesen; Motiv und Auftraggeber bleiben offen. Erst anschließend folgen Ravens endgültige Abrechnung und die sichtbare gemeinsame Flucht. [Aktuelle Reihenfolge](docs/tower-extraktion.md).

- Inszenierung ab v0.35.1 · CodexAI: Kenzō steht neben dem Sessel; Raven nähert sich vom Eingang, nach dem Griff läuft Shadepi dazu. Die Tower-Flucht beginnt **auf dem bestehenden Landeplatz**, am zuvor erspielten Abstellpunkt. Nach Abheben und Schubverlust folgt die Fassade darunter: Der Aerodyne kommt von oben am Balkon vorbei und fängt sich unterhalb ab. **Kein Start auf dem Balkon.** Im Hangar bleiben die freien Laufwege erhalten. [Kontakt-/Laufwege und Film](docs/tower-inszenierung.md).

- Handlung, Figurenwissen und Anwesenheit gegen die aktuelle Szenenquelle prüfen. Beim Heiligtum gilt: Shadepi geht zur Eindämmung **alle sechs Tage** voraus; Raven folgt nach der Aerodyne-Reparatur, schläft zwei Stunden und sucht ihn erst danach. Die Handkontaktszene führt zu den Erinnerungen.
- Erinnerung III spielt im Tempelinneren über der getarnten Hightech-Basis. Der Meister ist nach der Übertragung tot; Shadepis späterer Zusammenbruch ist keine bestätigte Todesfestlegung. Weitere Szenen nach den aktuellen Archivquellen behandeln.
- Dialoge natürlich und sprechbar halten; Aktionen durch vorhandene In-Engine-Szenen, Bewegung und passende Sprechblasen zeigen. Eine neue Bildertafel ersetzt nicht ungefragt eine Spielszenen-Inszenierung.
- Für neue oder geänderte Interaktionen Tastatur **und Controller** prüfen: Fokus, Navigation, Bestätigen, Zurück, Hilfe und Pause. Hilfetexte erklären Ziel, Eingabe und Erfolgs-/Fehlerreaktion. Belegung ist kontextabhängig; keine globale Umbelegung aus einer einzelnen Szene ableiten.
- Blut-FX ab v0.46.0 · CodexAI: [Spritzer/Tropfen/Lachen](docs/bluteffekte.md) nur bei echtem positivem Schaden an menschlichen Gegnern. Geschützte Treffer, Datenwesen und Roboter behalten ihre passende Effektfamilie. Spritzer aus Körperkontakt, fallende Tropfen und getrennte Bodenlage unter Figuren; keine unbegrenzten Spuren oder gespeicherten Dekorpflichtfelder. [Aktive Quellen/Anker](assets/fx/blood/README.md).
- FX kommen aus nachvollziehbaren Quellen: Fensterregen auf Glas, Dampf am Austritt, Glut am Feuer. Figuren, Hindernisse, Hinweise und Angriffssignale bleiben lesbar. Bestehende Qualitätsstufen und Pausenregeln erhalten; keine unbegrenzten Partikelspawner.
- Musikpfade und Groß-/Kleinschreibung nach der aktiven Zuordnung erhalten. **Musikkorrektur v0.37.0 · CodexAI:** Hauptmenü weiterhin `Level.mp3`, beide Kapitel-7-Abschnitte ausdrücklich `menu.mp3`; normale Kämpfe und Bosse ihre jeweiligen Kampfstücke. Ton-Aus und Pausenverhalten auch für neue Klänge beachten.

- See-Finale ab v0.36.0 · CodexAI: Der Aerodyne landet auf trockenem Uferboden; beide steigen aus der seitlichen Kabine aus. Nach Ravens freiwilliger Ordensaufnahme nimmt **sie** Shadepis Maske ab. **Handkorrektur v0.36.1 · CodexAI: Ravens eigene rechte Hand hebt die Maske, ihre eigene linke berührt und verdeckt sein Gesicht; auch im Kuss.** **Sein Gesicht bleibt durch Ravens Hand, Kasa und Kopfhaltung verdeckt; kein vollständiges Porträt.** Ein kurzer Drachenschatten und mystisches Leuchten bleiben auf die Wasserfläche beschnitten. Der Comic liegt nicht lokal vor; maßgeblich ist die Nutzerbeschreibung. [Aktive Quellen und Belege](docs/see-finale.md).

- Eisbad ab v0.38.0 · CodexAI: eigene Posen und Kontaktanker aus `ice_bath_sequence.gd` verwenden; vollständiger Zeichenrahmen für zurückgelehnte Haare und Kopf. Wasser-/Wannenverdeckung aus aktiver Raumquelle, keine doppelte Wanne. Sprayholen bleibt spielbar; Inventar und Szenenfortsetzung beim Laden erhalten. Normale Körper inklusive gezeichnetem Kontaktschatten vollständig ausblenden und zurücksetzen. [Aktive Quelle und Belege](docs/eisbad.md).

- Hangar ab v0.39.0 · CodexAI: Schalterfinger und Werkbanksymbol haben denselben Kontaktpunkt. Figuren und Motorrad stehen innerhalb der Plattform; tatsächliche Garagenprojektion beim Andocken übernehmen, danach weich in die Halle fahren. Tatsächliche Figuren beim Abbruch vor dem Freigeben der Filmansicht zurückhängen. Gleicher Aerodyne-Atlas in Erkundung/Abflug/Flug, unterirdisches Dach bis zum Abflug geschlossen; KOBAN-TEC-Schicht zuletzt. Cargo hält die Ausstiegsroute frei. [Quelle und Spielbelege](docs/hangar-entdeckung.md).

- Fahrzeugbewegung ab v0.40.0 · CodexAI: Banklage und Heading sind getrennte Werte. Für neue Ansichten Rumpfanker und Düsenzentren gemeinsam registrieren; Kabinenöffnung schaltet beide sofort zur geraden Mechanikquelle zurück. Motorrad-Reifenkontakt aus `motorcycle_art.gd` erhalten. Tatsächliche 418er-Zellen verwenden, unbenutzten Schussentwurf nicht als fertige Schussanimation ausgeben. [Quellen und Belege](docs/fahrzeugbewegung.md).

- Verfolger ab v0.41.0 · CodexAI: Zustandsbild, Geschützmündung und Schuss-FX teilen dieselbe Registrierung. Zweiter Schuss startet ebenfalls am Lauf und fächert erst danach auf. Frachtkörper und vier Rotorzentren bleiben während der Rotorphasen fest; Minenabwurf folgt `cargo_drone_art.gd`. Tatsächliche Raster 418/627 verwenden, nicht angeforderte Generatorraster annehmen. [Aktive Quellen und Bilder](docs/verfolger-animationen.md).

- Kapitel 1 ab v0.43.0 · CodexAI: Terminal-Handpunkt und Bodenanker aus `chapter_one_intro.gd`, tatsächliche Atlasgröße 1774×887. Neue Posen gegen normale Heldenhöhe kalibrieren; keine doppelten Körper/Schatten. Dachzwischenschnitt verwendet einen separaten vorhandenen Skyline-Ausschnitt und verändert nicht den Tower-Landeplatz. [Bild-/Ablaufnachweis](docs/kapitel1-auftakt.md).
- Technische Geräte ab v0.42.0 · CodexAI: `technology_art.gd` registriert feste Gehäuse und Bodenpunkte, bewegte Lüfter/Relais und explizite optionale Statusverbindungen. Beschädigung/Tod behalten vorhandene Schadensquellen; beim Wechsel Sprite-Raster und Basisposition zurücksetzen. Kein beliebiges Dekor zum Pflichtterminal machen, keine kaputten Geräte durch Erfolgseffekte optisch reparieren. [Quellen und Spielbelege](docs/technik-gegenstaende.md).

## 8. Verbindliche Fertigprüfung

Für jeden betroffenen Bereich im [Arbeitsnachweis](docs/vorlagen/konsistenz-auftrag.md) Ergebnis und Beleg festhalten. Unbetroffene Punkte mit Grund als „nicht betroffen“ kennzeichnen.

- [ ] Aktueller Repository-Stand und tatsächlich aktive Referenzen geprüft.
- [ ] Figurenmerkmale und bestätigte Handlung erhalten; keine fehlenden Quellen erfunden.
- [ ] Grafik bei normaler Spielkamera **neben dem bestehenden Sprite** verglichen, zusätzlich Nahansicht für Kanten und Materialdetails.
- [ ] Ganze Animation geprüft: Anfang, Kontakt/Auslösen, Ende und Rückkehr. Füße, Hände, Möbel, Haare und Waffen weder abgeschnitten noch springend.
- [ ] Vergleichbare Vorher-/Nachher-Bilder oder ein kurzer tatsächlicher Godot-Film vorhanden. Kamera, Licht und Qualität für den Vergleich gleich; Herkunft und Version angeben.
- [ ] Für den Umfang relevante Funktionen geprüft: Controller, Pause, Bildstil, Überspringen, Laden und Abbruch. Speicherstände für Tests isolieren.
- [ ] Relevante vorhandene Tests bestanden. Neue Tests nur für tatsächlich neue Fehlerfälle; keine Prüfzahlen aus früheren Versionen als aktuelle Ergebnisse übernehmen.
- [ ] Neue Ressourcen, Ankerdateien und Shader auch im Export geprüft, wenn sie geändert wurden.
- [ ] Aktuelle Version und Änderungsinfos konsistent; Änderungen überprüfbar gespeichert und gemäß bestehender Autorisierung auf GitHub gesichert.

**Eine bestandene automatisierte Prüfung bewertet keinen Grafikstil.** Eine Sichtprüfung im tatsächlichen Renderer bleibt bei Grafik-/Animationsänderungen Teil der Arbeit. Ein offener Stilbruch wird als offen dokumentiert und korrigiert; ein neuer Dateiname, eine große PNG oder ein grüner Build reicht nicht als Abschlussbeleg. Bei reinen Dokumentationsänderungen genügen Inhalts-, Link- und Versionsprüfung; keine Grafikgenerierung oder vollständige Gameplay-Prüfung dafür starten.

### Vorhandene gezielte Prüfmittel

| Betroffener Bereich | Passende bestehende Prüfungen / Bildbelege |
| --- | --- |
| Gesamtspiel, Karten und Szenenfolge | [Gameplay/Speichern](tests/run.gd), [Story](tests/story_audit.gd), [Weltübersicht](docs/stilbibel/welten.md). |
| Kampf, Gegner und Hand-/Mündungsanker | [Kampfbewegungen](tests/combat_moves.gd), [Gegner/Raven](tests/raven_enemy_combat.gd), [Wellen](tests/arcade_waves.gd), [Figurenkarten](docs/stilbibel/figuren.md). |
| Controller und Hacks | [Terminalregeln](tests/terminal_puzzles.gd), [Controller](tests/terminal_controller.gd), [fünf UI-Familien von Rätseln](docs/stilbibel/oberflaechen-effekte.md). |
| Fahrzeuge und Flug | [Fahraktion](tests/drive_action.gd), [Aerodyne](tests/aerodyne_flight.gd), [Fahrzeugreferenzen](docs/stilbibel/fahrzeuge-requisiten.md). |
| Kloster, Bewohner, Krieger und Mechs | [Klosterfiguren](tests/monastery_memory.gd), [Bots/Schutzopfer](tests/monastery_battle.gd), [Ly](tests/sacrifice_memory.gd), [Vermächtnis](tests/legacy_memory.gd). |
| Heiligtum-Gegenwart | [Posen](tests/sanctuary_art.gd), [Ablauf](tests/sanctuary_story.gd), [Fehlerbericht 8](tests/report8.gd). |
| Tower, Extraktion und Abflug | [Treffer-/Kontrollpunkt-/Phasenprüfung](tests/tower_sequence.gd), [Ablauf und Bilder](docs/tower-extraktion.md), [Galerie](tools/tower_gallery.gd). |
| Atmosphäre und Darstellung | [Ortsprofile/Pause](tests/scene_atmosphere.gd), [digitale Gegner](tests/npc_dive_visuals.gd), [Art Direction](docs/stilbibel/artdirection.md). |

```sh
godot --headless --editor --import --quit
# Nur die für die Änderung relevanten Prüfreihen aus der Tabelle ausführen.
# Referenztafeln bei geänderten Quellen mit echtem Renderer erneuern:
godot --audio-driver Dummy --script res://tools/style_bible_gallery.gd
```

Die vollständigen bestehenden Aufrufe stehen im [GitHub-Workflow](.github/workflows/build.yml). Godot muss lokal als `godot` verfügbar sein; Bildtafeln benötigen einen echten Renderer, z. B. Desktop oder Xvfb/Mesa. Sie ersetzen weder die Prüfung einer neuen Animation in der Zielszene noch die relevanten Funktionstests.

## 9. Referenzen und Versionen pflegen

Aktive Referenzänderungen mit Grund, Versionsnummer und Bildbeleg dokumentieren; historische Dateien eindeutig markieren. Eine gezielte Verbesserung gilt nicht automatisch als Austauschfreigabe für alle Kulissen oder Figuren. Die neue Arbeitsvorlage benötigt keine zusätzliche Nutzerfreigabe für bereits beauftragte Arbeit.

Versionsfelder zusammen aktualisieren: [project.godot](project.godot), Windows-Felder in [export_presets.cfg](export_presets.cfg), aktuelle Angaben in [README](README.md) und [Spieleranleitung](Spiel-README.md), neuer Eintrag in [CHANGELOG](CHANGELOG.md). Bearbeiter nachvollziehbar nennen: **CodexAI** für Codex, **ClaudeHelper** für Claude; historische Zuordnungen nicht ändern. Commit-Titel enthalten Version und Bearbeiter. Git-Push und Cloud-Veröffentlichung bleiben unterschiedliche Aktionen; die geltende Autorisierung steht in `AGENTS.md`.
