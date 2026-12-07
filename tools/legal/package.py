#!/usr/bin/env python3
"""v0.72.0 · CodexAI. Copy full offline notices next to a native game binary."""
import argparse
import pathlib
import shutil

ROOT = pathlib.Path(__file__).resolve().parents[2]

def package(target, source=ROOT):
    target = pathlib.Path(target) / 'licenses'
    target.mkdir(parents=True, exist_ok=True)
    for path in sorted((pathlib.Path(source) / 'legal').glob('*.txt')):
        shutil.copy2(path, target / path.name)
    assert len(list(target.glob('*.txt'))) >= 9, 'Incomplete legal package'

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('target', type=pathlib.Path)
    parser.add_argument('--source', type=pathlib.Path, default=ROOT)
    args = parser.parse_args()
    package(args.target, args.source)
