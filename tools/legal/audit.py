#!/usr/bin/env python3
"""v0.72.0 · CodexAI. Reproducible media ledger and license/export regressions.

--write-inventory records bytes and declared provenance; it never grants rights.
The audit checks documentation coverage, NOT authorship or legal clearance.
"""
import argparse
import ast
import configparser
import fnmatch
import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
LEDGER = ROOT / 'docs/legal/media-inventory.json'
MEDIA = {'.png', '.webp', '.wav', '.mp3', '.ttf', '.ico'}
RECIPES = ROOT / 'tools/audio/import_free_sfx.py'
SYNTH = {
    'hack': 'tools/generate_assets.cjs', 'neon-loop': 'tools/generate_assets.cjs',
    'electric': 'tools/generate_combat_audio.py',
    **dict.fromkeys(['legacy_aura', 'legacy_transfer'], 'tools/generate_legacy_audio.py'),
    **dict.fromkeys(['drive_knock', 'drive_engine_fail', 'drive_engine_restart'], 'tools/generate_drive_audio.py'),
    **dict.fromkeys(['drive_roll', 'drive_near_miss', 'drive_laser_warn', 'drive_brake', 'drive_touchdown',
                     'calib_tick', 'calib_lock', 'calib_error', 'calib_alarm', 'calib_accept'], 'tools/flight/generate_flight_audio.py'),
    **dict.fromkeys(['ambient_rain', 'ambient_city', 'ambient_vent', 'ambient_lake', 'ambient_net'], 'tools/ambient/generate_ambient.py')
}
RISKS = {
    'assets/branding/game-logos.png': 'Third-party OpenAI/Claude marks: brand-use review outstanding; user supplied exact image.',
    'assets/world/painted/hangar.png': 'Original flag persists in source image beneath opaque runtime KOBAN-TEC overlay.',
    'assets/story/departure/hangar-empty.png': 'Original flag persists in source image beneath opaque runtime KOBAN-TEC overlay.'
}

def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()

def recipes():
    # Read literal declarations without importing/executing the audio generator.
    values = {}
    for node in ast.parse(RECIPES.read_text()).body:
        if not isinstance(node, ast.Assign) or not isinstance(node.targets[0], ast.Name): continue
        name = node.targets[0].id
        if name in ['W', 'T', 'KI', 'KS', 'V']:
            values[name] = ast.literal_eval(node.value)
        elif name == 'JOBS':
            def evaluate(n):
                if isinstance(n, ast.Name): return values[n.id]
                if isinstance(n, ast.BinOp) and isinstance(n.op, ast.Add): return evaluate(n.left) + evaluate(n.right)
                if isinstance(n, (ast.List, ast.Tuple)): return [evaluate(v) for v in n.elts]
                return ast.literal_eval(n)
            return {ast.literal_eval(k): evaluate(v) for k, v in zip(node.value.keys, node.value.values)}
    raise AssertionError('No sound recipe ledger')

def inventory():
    cfg = configparser.ConfigParser(interpolation=None); cfg.read(ROOT / 'export_presets.cfg')
    excluded = cfg['preset.1']['exclude_filter'].strip('"').split(',')
    jobs = recipes(); entries = []
    for path in sorted((ROOT / 'assets').rglob('*')):
        if path.suffix not in MEDIA: continue
        relative = path.relative_to(ROOT).as_posix()
        item = {'path': relative, 'sha256': sha(path), 'bytes': path.stat().st_size,
                'export_filter': 'excluded-reference' if any(fnmatch.fnmatchcase(relative, rule) for rule in excluded) else 'eligible-resource-not-proof-of-use'}
        if path.suffix == '.ttf':
            item.update(rights_basis='SIL-OFL-1.1', evidence='font binary metadata and original OFL files')
        elif path.suffix == '.mp3':
            item.update(rights_basis='owner-declaration-Suno-Pro', evidence='2026-12-07 user confirmation; current terms/account receipts not independently verified')
        elif path.suffix == '.wav':
            if path.stem in jobs:
                item.update(rights_basis='declared-CC0-source-recordings', evidence='legal/SOUND-SOURCES.txt and docs/legal/evidence/',
                            transformation='tools/audio/import_free_sfx.py', source_layers=jobs[path.stem][0])
            else:
                if path.stem not in SYNTH: raise AssertionError('Unmapped WAV: ' + relative)
                item.update(rights_basis='project-procedural-synthesis', evidence=SYNTH[path.stem])
        else:
            item.update(rights_basis='owner-declared-art-and-generated-output', evidence='2026-12-07 owner declaration; no independent third-party clearance')
        if relative in RISKS: item['open_issue'] = RISKS[relative]
        entries.append(item)
    return {'schema': 1, 'version': '0.72.0', 'author': 'CodexAI', 'date': '2026-12-07',
            'scope': 'All PNG/WebP/WAV/MP3/TTF/ICO source media in assets, including excluded references. Import derivatives, docs, tools and source archives are not independent art clearance.',
            'legal_clearance': 'NOT-CERTIFIED', 'entries': entries}

def main():
    parser = argparse.ArgumentParser(description=__doc__); parser.add_argument('--write-inventory', action='store_true')
    args = parser.parse_args(); data = inventory()
    if args.write_inventory: LEDGER.write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n')
    assert json.loads(LEDGER.read_text()) == data, 'Media changed: review provenance and refresh inventory'
    for a, b in [('legal/GODOT-LICENSE.txt', 'docs/GODOT-LICENSE.txt'), ('legal/GODOT-COPYRIGHT.txt', 'docs/GODOT-COPYRIGHT.txt'),
                 ('legal/OFL-ShadepiPixel-Jersey10.txt', 'assets/fonts/OFL-ShadepiPixel-Jersey10.txt'), ('legal/OFL-Silkscreen.txt', 'assets/fonts/OFL-Silkscreen.txt')]:
        assert sha(ROOT / a) == sha(ROOT / b), 'License text altered: ' + a
    cfg = configparser.ConfigParser(interpolation=None); cfg.read(ROOT / 'export_presets.cfg')
    for i in range(4):
        assert 'legal/*.txt' in cfg[f'preset.{i}']['include_filter'], 'Notices missing from export'
    for path in [*(ROOT / 'scripts').rglob('*.gd'), ROOT / 'localization/game.en.po']:
        assert not re.search(r'\b(arasaka|militech)\b', path.read_text(), re.I), 'Foreign setting name in active text: ' + str(path)
    assert len(list((ROOT / 'assets/music').glob('*.mp3'))) == 6
    assert len(list((ROOT / 'assets/audio').glob('*.wav'))) == len(recipes()) + len(SYNTH)
    assert all((ROOT / p).is_file() for p in SYNTH.values())
    print(f'Rights documentation: {len(data["entries"])} media fingerprints, {len(recipes())} CC0 transformations, {len(SYNTH)} synthesis outputs; documentation checks passed. Legal clearance is NOT certified.')
    return 0

if __name__ == '__main__': sys.exit(main())
