#!/usr/bin/env python3
"""v0.72.0 · CodexAI. Pack the editable itch page, evidence and offline notices."""
import argparse
import hashlib
import pathlib
import zipfile

ROOT = pathlib.Path(__file__).resolve().parents[2]

def build(destination):
    destination.mkdir(parents=True, exist_ok=True)
    target = destination / 'ShadepiRPG-itchio-v0.72.0.zip'
    files = []
    for folder in ['docs/itchio', 'docs/legal', 'legal']:
        files.extend(p for p in (ROOT / folder).rglob('*') if p.is_file() and p.suffix != '.import')
    files += [ROOT / 'docs/previews' / name for name in ['itchio-page-v072.png', 'itchio-mobile-v072.png', 'credits-licenses-v072.png']]
    files.append(ROOT / 'docs/rechte-itchio-v072.md')
    with zipfile.ZipFile(target, 'w', compression=zipfile.ZIP_DEFLATED) as archive:
        archive.writestr('START-HERE.txt', 'ShadepiRPG v0.72.0 · CodexAI\n\nOpen docs/itchio/index.html for the page preview.\nRead docs/itchio/README.md for itch.io setup and docs/legal/README.md for the rights review.\nPaste description.de.html or description.en.html into the itch description editor.\nImages and full license texts are included. No game binaries are included.\nThis package has not been published to itch.io. Open rights issues remain documented.\n')
        for path in sorted(files): archive.write(path, path.relative_to(ROOT))
    with zipfile.ZipFile(target) as archive:
        assert archive.testzip() is None
        assert 'docs/itchio/index.html' in archive.namelist()
        assert len([n for n in archive.namelist() if n.startswith('legal/')]) == 9
    print(target)
    print('SHA256', hashlib.sha256(target.read_bytes()).hexdigest())
    return target

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('destination', type=pathlib.Path)
    build(parser.parse_args().destination.resolve())
