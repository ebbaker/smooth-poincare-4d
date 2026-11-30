"""Independent two-cusp witnesses for the three named PDs. SnapPy 3.1.1."""
import argparse
import hashlib
import json
import sys
from pathlib import Path

import snappy

HERE = Path(__file__).resolve().parent
INPUTS = HERE.parent.parent / 'claude' / 'esd_friends' / 'out'
HEX = HERE / 'hexagon'
CASES = {
    '17nh10647': ('xcdhlXqLTCvumPWsoAikRHbnEDfJg', [20, 48]),
    '18nh98198': ('rcbgiHMRfPlnJAIOdBcqEKg', [11]),
}


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def fill(manifold, slope, cusp=0):
    result = manifold.copy()
    result.dehn_fill(slope, cusp)
    return snappy.Manifold(result.filled_triangulation())


def peripheral_maps(source, target):
    """Find actual simplicial isomorphisms. Hyperbolic shapes guide retriangulation."""
    for attempt in range(8):
        left, right = source.copy(), target.copy()
        if attempt:
            left.randomize()
            right.randomize()
        try:
            left = left.canonical_retriangulation()
            right = right.canonical_retriangulation()
            maps = left.isomorphisms_to(right)
        except (RuntimeError, ValueError):
            if attempt == 7:
                raise
            continue
        if maps:
            return [dict(permutation=list(map(int, iso.cusp_images())),
                         matrices=[[[int(m[i, j]) for j in range(2)] for i in range(2)]
                                   for m in iso.cusp_maps()]) for iso in maps]
    raise ValueError('No simplicial match between the two retriangulations')


def signed_knot_maps(source, target):
    maps = peripheral_maps(source, target)
    if not any(x['matrices'][0] in ([[1, 0], [0, 1]], [[-1, 0], [0, -1]]) for x in maps):
        raise ValueError(f'No positive meridian-longitude match: {maps}')
    return maps


def rbg_cores(dt):
    exterior = snappy.Link('DT:' + dt).exterior()
    exterior.dehn_fill((-1, 1), 0)
    return [fill(exterior, (0, 1), partner) for partner in (2, 1)]


def split_meridian_and_longitude(link_exterior):
    """Unknown meridian of the friend in (g-meridian,g-parallel) coordinates."""
    exterior = fill(link_exterior, (0, 1))
    hits = []
    for coefficient in range(-12, 13):
        test = exterior.copy()
        test.dehn_fill((coefficient, 1))
        group = test.fundamental_group()
        if group.num_generators() == 0:
            hits.append(coefficient)
    if len(hits) != 1:
        raise ValueError(f'Expected one simplification to a trivial presentation, found {hits}')
    n = hits[0]
    exterior.set_peripheral_curves([[(n, 1), (-1, 0)]])
    return n, exterior


def replay_lift(candidate, pd, old, spectrum, zero):
    target_length = complex(*old['length'])
    geos = [g for g in spectrum if abs(complex(g['length']) - target_length) < 1e-6]
    if len(geos) != 1:
        raise ValueError('No unique complex-length match on new triangulation')
    geo = geos[0]
    link = zero.drill_word(geo['word'])
    link.dehn_fill((0, 0), 0)
    isosig = link.triangulation_isosig()
    candidate_maps = signed_knot_maps(fill(link, (1, 0), 1), candidate)
    n, exterior = split_meridian_and_longitude(link)
    pd_exterior = snappy.Link(pd).exterior()
    pd_maps = signed_knot_maps(exterior, pd_exterior)
    old_maps = peripheral_maps(link, snappy.Manifold(old['Y_isosig']))
    if not any(x['permutation'] == [0, 1] and
               x['matrices'][0] in ([[1, 0], [0, 1]], [[-1, 0], [0, -1]]) and
               x['matrices'][1][1][0] == 0 and
               x['matrices'][1][0][0] * x['matrices'][1][1][1] == 1 for x in old_maps):
        raise ValueError('Old drilled exterior did not match the ordered meridians')
    dual = fill(link, (1, 0), 0)
    group = dual.fundamental_group()
    assert group.num_generators() == 1 and group.num_relators() == 0
    abelian_words = list(group.peripheral_curves()[0])
    generator, = group.generators()
    meridian, parallel = [w.count(generator) - w.count(generator.upper()) for w in abelian_words]
    assert abs(meridian) == 1
    a = -parallel // meridian
    assert a * meridian + parallel == 0
    # Test that a single ordered, orientation-preserving map transports both slopes.
    def carries_slope(matrix, source, target):
        vector = [sum(u*v for u, v in zip(row, source)) for row in matrix]
        return vector == target or vector == [-v for v in target]

    assert any(
        iso['permutation'] == [0, 1] and
        iso['matrices'][0] in ([[1, 0], [0, 1]], [[-1, 0], [0, -1]]) and
        carries_slope(iso['matrices'][1], [1, 0], [1, 0]) and
        carries_slope(iso['matrices'][1], [n, 1], [old['S3_slopes'][0], 1]) and
        carries_slope(iso['matrices'][1], [a, 1], old['m_longitude'])
        for iso in old_maps
    )
    return dict(new_word=geo['word'], complex_length=[float(geo['length'].real()), float(geo['length'].imag())],
                new_link_isosig=isosig, both_cusp_maps_new_to_old=old_maps,
                candidate_maps=candidate_maps, friend_to_pd_maps=pd_maps,
                dual_group=dict(generators=group.generators(), relators=group.relators(),
                                peripheral_words=abelian_words),
                friend_meridian=[n, 1], dual_longitude=[a, 1], framing=n-a,
                zero_surgery_homology=str(fill(pd_exterior, (0, 1)).homology()),
                pd_crossings=len(pd))


def four_inputs():
    base_file = HEX / 'K_17nh_0010647_PD.txt'
    friend_file = HEX / 'friend_K1_PD.txt'
    job_file = HEX / 'knotjob_friend_diagram1.txt'
    base = json.loads(base_file.read_text())
    friend = json.loads(friend_file.read_text())
    job = json.loads(job_file.read_text().split('PD ', 1)[1])
    assert [[x-1 for x in c] for c in job] == friend
    return base, friend, {p.name: digest(p) for p in (base_file, friend_file, job_file)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, help='Print JSON by default')
    args = parser.parse_args()
    # SnapPy 3.1.1 walks the subdivided vertex links recursively while drilling.
    sys.setrecursionlimit(max(8000, sys.getrecursionlimit()))
    snappy.set_rand_seed(1130)
    base, other, hashes = four_inputs()
    result = dict(snappy=snappy.__version__, seed=1130, source_sha256=hashes, cases={})
    for tag, (dt, indices) in CASES.items():
        candidate, rbg_friend = rbg_cores(dt)
        diagrams = INPUTS / f'pipeline_{tag}.json'
        records = INPUTS / f'friends_{tag}_L5.0.json'
        result['source_sha256'].update({p.name: digest(p) for p in (diagrams, records)})
        pds = json.loads(diagrams.read_text())
        old = {r['index']: r for r in json.loads(records.read_text())}
        if tag == '17nh10647':
            seed = snappy.Link(base).exterior()
            repo_b = snappy.Link(pds['48']['pd']).exterior()
            result['hexagon_maps'] = dict(base_to_rbg=signed_knot_maps(seed, candidate),
                                          published_friend_to_rbg=signed_knot_maps(snappy.Link(other).exterior(), rbg_friend),
                                          published_friend_to_repo=signed_knot_maps(snappy.Link(other).exterior(), repo_b))
        else:
            seed = candidate.copy()
        for attempt in range(100):
            seed.randomize()
            zero = seed.copy()
            zero.dehn_fill((0, 1))
            if zero.solution_type() != 'all tetrahedra positively oriented':
                continue
            try:
                spectrum = zero.length_spectrum(2.93, grouped=False, include_words=True)
                break
            except RuntimeError:
                continue
        else:
            raise RuntimeError('No positive triangulation with Dirichlet spectrum')
        result['cases'][tag] = dict(rbg_dt=dt, source_isosig=seed.triangulation_isosig(), lifts={})
        for idx in indices:
            print(f'Replaying {tag} #{idx}', file=sys.stderr, flush=True)
            result['cases'][tag]['lifts'][idx] = replay_lift(candidate, pds[str(idx)]['pd'], old[idx], spectrum, zero)
    named_file = HERE / 'dg_named_pds.json'
    named = json.loads(named_file.read_text())
    result['source_sha256'][named_file.name] = digest(named_file)
    result['dg_quick_access_to_rbg'] = {}
    for tag, name in [('17nh10647', '17nh_0010647'), ('18nh98198', '18nh_00098198')]:
        candidate, _ = rbg_cores(CASES[tag][0])
        maps = peripheral_maps(snappy.Link(named[name]).exterior(), candidate)
        assert all(iso['matrices'][0] in ([[1, 0], [0, -1]], [[-1, 0], [0, 1]]) for iso in maps)
        result['dg_quick_access_to_rbg'][name] = maps
    serialized = json.dumps(result, indent=2) + '\n'
    if args.output:
        args.output.write_text(serialized)
    else:
        print(serialized, end='')


if __name__ == '__main__':
    main()
