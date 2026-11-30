"""Replay the oriented seed, drilled manifold, surgery marking and PD."""
import argparse
import json
import hashlib
from pathlib import Path
import sys

import networkx as nx
import snappy

BASE = Path(__file__).resolve().parent
PILOT = BASE.parents[1] / 'claude/esd_friends/out/pilot/pilot_records_and_results.json'


def cusp_maps(source, target):
    for attempt in range(8):
        try:
            isos = source.is_isometric_to(target, return_isometries=True)
            return [(list(iso.cusp_images()),
                     [[[int(mat[i, j]) for j in range(2)] for i in range(2)]
                      for mat in iso.cusp_maps()]) for iso in isos]
        except RuntimeError:
            if attempt == 7:
                raise
            source = source.copy()
            target = target.copy()
            source.randomize()
            target.randomize()


def filled(Y, cusp, slope):
    M = Y.copy()
    M.dehn_fill(slope, cusp)
    return snappy.Manifold(M.filled_triangulation())


def shadow(pd):
    graph = nx.MultiGraph()
    edges = {}
    for i, crossing in enumerate(pd):
        for label in crossing:
            if label in edges:
                graph.add_edge(edges[label], i)
            else:
                edges[label] = i
    return graph


def check(d, seed, redrill=False, redraw=False):
    data = json.loads(PILOT.read_text())
    assert hashlib.sha256(PILOT.read_bytes()).hexdigest() == d['pilot_file_sha256']
    n, idx = d['seed_knot'], d['pilot_index']
    rec = next(r for r in data['friends'][n + '_L5.0']['friend_records'] if r['index'] == idx)
    old = snappy.Manifold(rec['Y_isosig'])
    Y = snappy.Manifold(d['fresh_drilled_isosig'])
    identity = [[1, 0], [0, 1]]
    neg = [[-1, 0], [0, -1]]
    m = d['fresh_to_pilot_cusp_maps']
    assert ([0, 1], m) in cusp_maps(Y, old)
    assert m[0] == identity and m[1][0][0] == m[1][1][1] == 1 and m[1][1][0] == 0
    shear = m[1][0][1]
    # Drilled meridian (1,0) recovers the seed as a peripherally marked knot.
    K = filled(Y, 1, (1, 0))
    assert any(cm[0] in (identity, neg) for _, cm in cusp_maps(K, snappy.Manifold(n)))
    X = filled(Y, 0, (0, 1))
    # Locate the S^3 slope by a fresh scan. A positive group recognition
    # makes the filled closed orientable 3-manifold simply connected.
    found = []
    for j in range(-12, 13):
        M = X.copy()
        M.dehn_fill((j, 1))
        if M.fundamental_group().num_generators() == 0:
            found.append(j)
    assert len(found) == 1 and found[0]+shear == rec['S3_slopes'][0]
    X.set_peripheral_curves([[(found[0], 1), (-1, 0)]])
    # The friend 0-filling now refills the drilled meridian, up to sign.
    L = snappy.Link(d['pd'])
    maps = cusp_maps(L.exterior(), X)
    assert any(cm[0] in (identity, neg) for _, cm in maps)
    pilot_pd = data['pipeline'][n][str(idx)]['pd']
    distinct_graph = not nx.is_isomorphic(shadow(pilot_pd), shadow(d['pd']))
    assert distinct_graph
    D = filled(Y, 0, (1, 0))
    longitudes = []
    for a in range(-15, 16):
        B = D.copy()
        B.dehn_fill((a, 1))
        if str(B.homology()) == 'Z':
            longitudes.append(a)
    assert len(longitudes) == 1
    a, = longitudes
    assert a + shear == rec['m_longitude'][0] and str(D.homology()) == 'Z'
    D.set_peripheral_curves([[(1, 0), (a, 1)]])
    small = D.exterior_to_link(seed=882, check_answer=(n == '10_35'),
                               careful_perturbation=True)
    cyclic = {}
    for j in (-7, -5):
        M = D.copy()
        M.dehn_fill((j, 1))
        group = M.fundamental_group()
        cyclic[str(j)] = [group.generators(), group.relators()]
    r = {'seed_knot': n, 'pilot_index': idx, 'fresh_basis_meridian_slope': [found[0], 1],
         'fresh_basis_dual_longitude': [a, 1], 'k': found[0]-a,
         'nonisomorphic_projection_graphs': distinct_graph, 'friend_crossings': len(d['pd']),
         'friend_PD_to_fresh_marked_exterior': maps, 'dual_pd': small.PD_code(),
         'dual_writhe': small.writhe(), 'dual_surgery_presentations': cyclic}
    if redraw:
        replacement = X.exterior_to_link(seed=d['exterior_to_link_seed'])
        replacement.simplify('global')
        checked_maps = cusp_maps(replacement.exterior(), X)
        assert any(cm[0] in (identity, neg) for _, cm in checked_maps)
        r['new_draw'] = {'pd': replacement.PD_code(), 'maps': checked_maps}
    if n == '10_35':
        r['dual_maps_to_SnapPy_7_2'] = cusp_maps(D, snappy.Manifold('7_2'))
    if redrill:
        # Words depend on the particular triangulation and fundamental group.
        # Locate fresh words by complex length, then distinguish by the full
        # ordered-cusp isometry. The length alone is not the identifier.
        snappy.SnapPy.set_rand_seed(seed)
        for attempt in range(24):
            Z = snappy.Manifold(n)
            Z.randomize()
            Z.dehn_fill((0, 1))
            target = complex(*rec['length'])
            try:
                spec = Z.length_spectrum(target.real+0.00005, include_words=True, grouped=False)
            except RuntimeError:
                continue
            for g in spec:
                if abs(complex(g['length'])-target) > 1e-6:
                    continue
                try:
                    N = Z.drill_word(g['word'])
                    N.dehn_fill((0, 0), 0)
                    matches = [(images, mats) for images, mats in cusp_maps(N, Y)
                               if images == [0,1] and mats[0] in (identity, neg)
                               and mats[1][1][0] == 0 and mats[1][0][0] == mats[1][1][1]
                               and abs(mats[1][0][0]) == 1]
                except (RuntimeError, ValueError):
                    continue
                if matches:
                    r['redrill'] = {'word': g['word'], 'length': [float(g['length'].real()), float(g['length'].imag())],
                                    'cusp_maps_to_fresh_record': matches}
                    return r
        raise RuntimeError('fresh redrill did not produce a marked isometry in 24 attempts')
    return r


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('input', type=Path)
    p.add_argument('--redrill', action='store_true')
    p.add_argument('--redraw', action='store_true')
    p.add_argument('--dual-invariants', action='store_true')
    p.add_argument('--seed', type=int, default=1921)
    args = p.parse_args()
    sys.setrecursionlimit(200000)
    result = check(json.loads(args.input.read_text()), args.seed, args.redrill, args.redraw)
    if args.dual_invariants:
        import knot_floer_homology
        from khoca_replay import worker
        pd = result['dual_pd']
        result['dual_tau'] = knot_floer_homology.pd_to_hfk(str(pd))['tau']
        result['dual_s'] = {str(f): worker(pd, f, 1907, 2) for f in (2, 3, 0)}
    print(json.dumps(result, indent=2))
