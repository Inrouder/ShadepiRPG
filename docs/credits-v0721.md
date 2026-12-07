# Credits im Spiel

**v0.72.1 · CodexAI.** Die gemeinsamen Haupt- und Pausenoptionen öffnen unter **Credits / Lizenzen** dieselbe Ansicht.

![Schriften, Tonquellen und Lizenztexte](previews/credits-licenses-v0721.png)

## Bereiche und Bedienung

- **Mitwirkende:** Idee, Story, Figuren, Illustration, Umsetzung und Musik.
- **Schriften & Ton:** Schrift- und Tonquellen mit vollständigen OFL-/CC0-Texten.
- **Engine & Bibliotheken:** Godot-Lizenz, Copyright-Angaben und die Lizenztexte der laufenden Engine.

Mit Maus oder Touch einen Bereich auswählen und im Text scrollen. Tastatur: Tab, Enter, Pfeile im Text und Esc zurück. Controller: A auswählen, D-Pad im Text scrollen, LB/RB Bereich wechseln und B zurück. Beim Schließen kehrt der Fokus zu den Optionen zurück. Die Bedienoberfläche ist Deutsch/Englisch; Original-Lizenztexte bleiben unverändert.

## Paketierung

Alle vier Exportpresets enthalten `legal/*.txt`. Windows-/Linux-/Mac-Pakete legen diese Dateien zusätzlich neben die Binaries in `licenses/` ab. `tools/legal/package.py` kopiert die acht Hinweisdateien und bereinigt überholte Dateien im Zielordner. Die Schriften- und Godot-Lizenzkopien entsprechen den vorhandenen Originaltexten.

`tests/legal_credits.gd` prüft Originaltexte, Controller-Eingaben, Scrollen und die Rückkehr zu den Optionen. Spielmechaniken, Story, Grafiken und Speicherstände bleiben unverändert.
