# Schwierigkeits-QA · v0.71.0 · CodexAI

`gallery.gd` erfasst Medium, Liste, Easy, Hard/Englisch und die Hardware-Reparatur mit zwei Versuchen als echte 1280×720-Spielbilder. Ein X11-Testdisplay und isolierte Daten unter `/tmp/shadepi-…` sind erforderlich. Ausgabe ausschließlich nach `/tmp/shadepi-difficulty-gallery/`; keine produktiven Spielstände und keine Grafikgenerierung.

```sh
XDG_DATA_HOME=/tmp/shadepi-difficulty-qa godot --headless --script res://tests/difficulty.gd
DISPLAY=:96 LIBGL_ALWAYS_SOFTWARE=1 XDG_DATA_HOME=/tmp/shadepi-difficulty-gallery-user godot --audio-driver Dummy --script res://tools/difficulty-v071/gallery.gd
```

Displaynummer an ein tatsächlich verfügbares Testdisplay anpassen. [Balance, Bilder und Prüfnachweis](../../docs/schwierigkeit-v071.md).
