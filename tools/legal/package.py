#!/usr/bin/env python3
"""v0.72.1 · CodexAI. Copy full offline notices next to a native game binary."""
import argparse
import pathlib
import shutil

ROOT = pathlib.Path(__file__).resolve().parents[2]

def package(target, source=ROOT):
    target = pathlib.Path(target) / 'licenses'
    target.mkdir(parents=True, exist_ok=True)
    for obsolete in ['PROJECT-USE-NOTICE.txt', 'MUSIC-AND-ART.txt']:
        (target / obsolete).unlink(missing_ok=True)
    for path in sorted((pathlib.Path(source) / 'legal').glob('*.txt')):
        shutil.copy2(path, target / path.name)
    required = {'PROJECT-CREDITS.txt', 'README.txt', 'SOUND-SOURCES.txt', 'CC0-1.0.txt',
                'OFL-ShadepiPixel-Jersey10.txt', 'OFL-Silkscreen.txt',
                'GODOT-LICENSE.txt', 'GODOT-COPYRIGHT.txt'}
    assert required <= {p.name for p in target.glob('*.txt')}, 'Incomplete license package'

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('target', type=pathlib.Path)
    parser.add_argument('--source', type=pathlib.Path, default=ROOT)
    args = parser.parse_args()
    package(args.target, args.source)
