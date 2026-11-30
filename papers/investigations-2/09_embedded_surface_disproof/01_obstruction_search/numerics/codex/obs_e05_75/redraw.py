"""Reconstruct the #75 recipient projection from its archived two-cusp filling."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import time
from importlib.metadata import version

HERE = Path(__file__).resolve().parent
CASE = HERE.parents[3]
CENSUS = CASE / 'numerics/codex/census'
sys.path.insert(0, str(CASE / 'numerics/codex/gap_replay'))
from khoca_replay import resident_size


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def reconstruct(output):
    import snappy
    sys.path.insert(0, str(CENSUS))
    from draw_friend import draw, marked_maps

    seed = CENSUS / 'seed_1.json'
    original = CENSUS / 'gap_1_75_pd.json'
    if sha(seed) != '00436307b52786e66c94f74afca83efc46df1912e056bcc2b874c5ff68223d82':
        raise ValueError('row-1 source digest changed')
    if sha(original) != '1fcdfba66d20db9448d77f86ca28ef456773542c39ce02f7002201ef03f6fb8a':
        raise ValueError('original recipient digest changed')
    row, = [item for item in json.loads(seed.read_text())['friends'] if item['index'] == 75]
    result = draw(row, seed=7531, restarts=1)
    held = json.loads(original.read_text())['pd']
    a = snappy.Link(result['pd'])
    b = snappy.Link(held)
    result['new_to_original_peripheral'] = marked_maps(a.exterior(), b.exterior())
    if not result['new_to_original_peripheral'] or held == result['pd']:
        raise ValueError('redraw or signed equivalence failed')
    result.update(row_file_sha256=sha(seed), held_file_sha256=sha(original),
                  versions={k: version(k) for k in ('snappy', 'spherogram')})
    output.write_text(json.dumps(result, indent=1) + '\n')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('output', type=Path)
    parser.add_argument('--child', action='store_true')
    args = parser.parse_args()
    if args.child:
        reconstruct(args.output)
        return
    if args.output.exists():
        parser.error('output must be fresh')
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp) / 'projection.json'
        start = time.monotonic()
        child = subprocess.Popen([sys.executable, __file__, str(work), '--child'],
                                 stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        high = 0
        stop = None
        while child.poll() is None:
            high = max(high, resident_size(child.pid) or 0)
            if high > 2 * 2**30 or time.monotonic() - start > 180:
                stop = 'RSS limit' if high > 2 * 2**30 else 'wall limit'
                child.kill()
                break
            time.sleep(0.1)
        out, _ = child.communicate()
        result = dict(status=stop or ('completed' if child.returncode == 0 else 'failed'),
                      exit=child.returncode, wall_seconds=round(time.monotonic()-start, 3),
                      sampled_peak_bytes=high or None, limits=dict(wall_seconds=180, rss_gib=2),
                      stdout=out.strip())
        if result['status'] == 'completed':
            result.update(json.loads(work.read_text()))
        with args.output.open('x') as stream:
            json.dump(result, stream, indent=1)
            stream.write('\n')
        print(result['status'], result.get('crossings'), result.get('new_to_original_peripheral'))


if __name__ == '__main__':
    main()
