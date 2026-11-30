"""Check #75 and the #862 framed-meridian control on the two-component link."""
import argparse
import hashlib
import json
from pathlib import Path
import random
import subprocess
import sys
import tempfile
import time
from importlib.metadata import version

HERE = Path(__file__).resolve().parent
CASE = HERE.parents[3]
sys.path.insert(0, str(CASE / 'numerics/codex/gap_replay'))
from khoca_replay import resident_size


def checked_source(name, digest):
    data = (CASE / name).read_bytes()
    if hashlib.sha256(data).hexdigest() != digest:
        raise ValueError(f'Changed input: {name}')
    return json.loads(data)


def matrices(iso):
    return [[[int(m[i, j]) for j in range(2)] for i in range(2)] for m in iso.cusp_maps()]


def matches(link, manifold):
    return [iso for iso in link.exterior().is_isometric_to(manifold, return_isometries=True)
            if iso.extends_to_link() and all(m.det() == 1 for m in iso.cusp_maps())]


def verify(index):
    import snappy
    from snappy.exterior_to_link.hyp_utils import reorder_link_components
    random.seed(index)
    snappy.set_rand_seed(index)
    if index == 862:
        pilot = checked_source('numerics/claude/esd_friends/out/pilot/pilot_records_and_results.json',
                               '1e8ff13c0ecbf2fefe35898b8ed17584d386b8c6f1abdc8af4bde75d5266731b')
        rows = pilot['friends']['10_87_L5.0']['friend_records']
    else:
        rows = checked_source('numerics/codex/census/seed_1.json',
                              '00436307b52786e66c94f74afca83efc46df1912e056bcc2b874c5ff68223d82')['friends']
    row, = [r for r in rows if r['index'] == index]
    y = snappy.Manifold(row['Y_isosig'])
    lon = row['m_longitude']
    a, = row['S3_slopes']
    framing = a - lon[0]
    if lon[1] != 1 or row['k'] != [framing]:
        raise ValueError('Framed meridian slope mismatch')
    y.set_peripheral_curves([[(1, 0), (0, 1)], [(1, 0), tuple(lon)]])
    if index == 862:
        link = y.exterior_to_link(seed=index, careful_perturbation=True, check_answer=False)
        isos = matches(link, y)
        if not isos:
            link = link.mirror()
            isos = matches(link, y)
        orders = {tuple(iso.cusp_images()) for iso in isos}
        if len(orders) != 1:
            raise ValueError(f'Missing or ambiguous component orders: {orders}')
        link = reorder_link_components(link, list(orders.pop()))
    else:
        link = snappy.Link(json.loads((HERE.parent / 'row1_75/joint_pd.json').read_text())['pd'])
    pd = link.PD_code()
    restored = snappy.Link(pd)
    iso = [i for i in matches(restored, y) if list(i.cusp_images()) == [0, 1]]
    if not iso or abs(restored.linking_number()) != 1:
        raise ValueError('PD reload failed joint check')
    return dict(case=index, original_decorated_exterior=row['Y_isosig'], ordered_joint_pd=pd,
                signed_ordered_maps=[matrices(i) for i in iso], crossing_count=len(pd),
                linking_number=int(restored.linking_number()), lift_longitude=lon, friend_meridian=[a, 1],
                lift_framing=framing, ordered_cusps=['seed', 'core'],
                component_crossing_counts=[len(restored.sublink(i).crossings) for i in (0, 1)],
                software={k: version(k) for k in ['snappy', 'spherogram']})


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('index', type=int, choices=[75, 862])
    p.add_argument('output', type=Path)
    p.add_argument('--child', action='store_true')
    args = p.parse_args()
    if args.child:
        print(json.dumps(verify(args.index)))
        return
    if args.output.exists():
        p.error('select a fresh output')
    start = time.monotonic()
    peak = 0
    stop = None
    with tempfile.TemporaryFile(mode='w+') as stream:
        child = subprocess.Popen([sys.executable, __file__, *sys.argv[1:], '--child'],
                                 stdout=stream, stderr=subprocess.STDOUT)
        while child.poll() is None:
            peak = max(peak, resident_size(child.pid) or 0)
            if peak > 2 * 2**30 or time.monotonic()-start > 120:
                stop = 'RSS limit' if peak > 2 * 2**30 else 'wall limit'
                child.kill()
                break
            time.sleep(0.1)
        child.wait()
        stream.seek(0)
        output = stream.read()
    receipt = dict(case=args.index, exit=child.returncode, sampled_peak_rss_bytes=peak or None,
                   wall_seconds=round(time.monotonic()-start, 3), limit_seconds=120,
                   limit_rss_gib=2, status=stop or ('completed' if child.returncode == 0 else 'failed'))
    if receipt['status'] == 'completed':
        receipt.update(json.loads(output))
    else:
        receipt['diagnostic'] = output
    with args.output.open('x') as stream:
        json.dump(receipt, stream, indent=1)
        stream.write('\n')
    print(args.index, receipt['status'], receipt.get('crossing_count'), receipt.get('lift_framing'))


if __name__ == '__main__':
    main()
