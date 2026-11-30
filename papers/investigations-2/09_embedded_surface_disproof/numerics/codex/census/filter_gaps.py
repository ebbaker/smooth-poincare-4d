"""Screen individual geodesic lifts, retaining unknowns. Never deduplicate by volume."""
import argparse
from collections import Counter
from hashlib import sha256
import json
from math import isqrt
from pathlib import Path
import sys

import snappy

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1] / 'claude/esd_friends/lib'))
from friends import infinite_cyclic, trivial_group
from diagrams import friend_exterior


def filled(m, slope, cusp):
    x = m.copy()
    x.dehn_fill(slope, cusp)
    return snappy.Manifold(x.filled_triangulation())


def square_classes(q, upper=None):
    """Sorted positive absolute coefficients; signs, permutations and zeros omitted."""
    if q == 0:
        yield []
        return
    upper = min(isqrt(q), upper) if upper is not None else isqrt(q)
    for x in range(upper, 0, -1):
        for tail in square_classes(q - x*x, x):
            yield [x, *tail]


def dual_tau(m):
    """m already has its oriented meridian and longitude as coordinate slopes."""
    group = m.fundamental_group()
    rels = group.relators()
    if len(rels) == 1 and group.num_generators() == 2:
        # Literal two-power torus-knot presentations. Other presentations stay open.
        w = rels[0].lower()
        exps = sorted((w.count('a'), w.count('b')))
        cyclic_runs = sum(w[i] != w[i-1] for i in range(len(w))) == 2
        if cyclic_runs and exps in ([2, 3], [2, 5]) and all(
                rels[0].count(c) == 0 or rels[0].count(c.upper()) == 0 for c in 'ab'):
            p, q = exps
            cyclic = []
            for f in [p*q-1, p*q+1, 1-p*q, -1-p*q]:
                v = m.copy()
                v.dehn_fill((f, 1))
                if v.fundamental_group().num_generators() == 1 and str(v.homology()) == 'Z/'+str(abs(f)):
                    cyclic.append(f)
            signs = {1 if f > 0 else -1 for f in cyclic}
            if len(signs) == 1:
                handedness = signs.pop()
                return dict(type=f'T({p},{q})', tau=handedness*(p-1)*(q-1)//2,
                            cyclic_slopes=cyclic, torus_relator=rels[0])
    if m.solution_type() == 'all tetrahedra positively oriented' or float(m.volume()) > 0.1:
        table = snappy.HTLinkExteriors.identify(m, extends_to_link=True)
        if table:
            link = snappy.Link(table.name())
            isos = m.is_isometric_to(link.exterior(), return_isometries=True)
            determinants = set()
            for iso in isos:
                if iso.extends_to_link():
                    mat = iso.cusp_maps()[0]
                    determinants.add(int(mat[0,0]*mat[1,1] - mat[0,1]*mat[1,0]))
            tau_pd = int(link.knot_floer_homology()['tau'])
            taus = {sign*tau_pd for sign in determinants}
            if len(taus) == 1:
                return dict(type=table.name(), tau=taus.pop(), pd_tau=tau_pd,
                            orientation_signs=sorted(determinants))
    return dict(type='unresolved', tau=None, generators=group.generators(), relators=rels)


def marked_maps(a, b):
    isos = a.is_isometric_to(b, return_isometries=True)
    matrices = []
    for iso in isos:
        mat = iso.cusp_maps()[0]
        if iso.extends_to_link() and mat[0,0]*mat[1,1] - mat[0,1]*mat[1,0] == 1:
            matrices.append([[int(mat[i,j]) for j in range(2)] for i in range(2)])
    return matrices


def seed_alias(seed):
    entry = snappy.HTLinkExteriors.identify(seed, extends_to_link=True)
    if entry:
        diagram = snappy.Link(entry.name())
        matrices = [iso.cusp_maps()[0] for iso in seed.is_isometric_to(
            diagram.exterior(), return_isometries=True) if iso.extends_to_link()]
        return dict(name=entry.name(), pd_maps=[[[int(m[i,j]) for j in range(2)]
                                                for i in range(2)] for m in matrices])
    return None


def screen(r, seed=None):
    y = snappy.Manifold(r['Y_isosig'])
    if len(r['S3_slopes']) != 1 or r['m_longitude'][0] is None:
        return dict(category='unresolved peripheral data')
    n, a = r['S3_slopes'][0], r['m_longitude'][0]
    k = n-a
    m = filled(y, (1, 0), 0)
    longitude_test = m.copy()
    longitude_test.dehn_fill((a,1))
    friend_s3 = y.copy()
    friend_s3.dehn_fill((0, 1), 0)
    friend_s3.dehn_fill((n, 1), 1)
    if str(longitude_test.homology()) != 'Z' or k != r['k'][0] or not trivial_group(friend_s3):
        return dict(category='unresolved peripheral replay')
    m.set_peripheral_curves([[(1,0),(a,1)]])
    j = filled(y, (n, 1), 1)
    info = dict(k=k, m_cyclic=infinite_cyclic(m), j_cyclic=infinite_cyclic(j))
    if seed is not None:
        restored = filled(y, (1, 0), 1)
        maps = marked_maps(restored, seed)
        if not maps:
            return dict(info, category='unresolved seed marking')
        info['restored_seed_map'] = maps[0]
    if info['m_cyclic']:
        if info['j_cyclic']:
            return dict(info, category='two unknotted duals')
        return dict(info, category='unknotted m only')
    if not info['j_cyclic']:
        # (0,1) on the former seed cusp is the meridian of J. Test its
        # proposed homological longitude before identifying this marked knot.
        j_longitude = (-1, -k)
        test_j = j.copy()
        test_j.dehn_fill(j_longitude)
        if str(test_j.homology()) == 'Z':
            j.set_peripheral_curves([[(0,1), j_longitude]])
            info['j'] = dual_tau(j)
            info['j_longitude'] = list(j_longitude)
    knot = dual_tau(m)
    tau = knot['tau']
    info['m'] = knot
    if tau is None or k == 0:
        return dict(info, category='unresolved definite disk')
    sign = 1 if k > 0 else -1
    allowed = [v for v in square_classes(abs(k)) if 2*sign*tau+sum(v) <= abs(k)]
    info['adjunction_permitted'] = allowed
    if not allowed:
        return dict(info, category='adjunction excludes this lift disk')
    if knot['type'] == 'K7a4' and abs(tau) == 1 and k*tau > 0 and abs(k) >= 4:
        return dict(info, category='signed 7_2 definite disk on this side')
    if knot['type'] == 'T(2,5)' and k*tau > 0 and abs(k) >= 8:
        return dict(info, category='cinquefoil definite disk on this side')
    if knot['type'] == 'T(2,3)':
        # The square-four disk and the opposite-sign null disk supply this side
        # for the trefoil, with extra unit classes as necessary (note 02 §4).
        return dict(info, category='trefoil definite disk on this side')
    return dict(info, category='unresolved definite disk')


def screen_rows(rows, seed=None):
    results = []
    for row in rows:
        try:
            check = screen(row, seed)
        except (ValueError, RuntimeError, KeyError, IndexError, ArithmeticError) as error:
            check = dict(category='unresolved replay error', error=repr(error))
        results.append(dict(index=row['index'], **check))
    return results


def marked_classes(records, seed):
    groups = []
    for r in records:
        vol = r['X_volume']
        try:
            x = friend_exterior(r)
            for group in groups:
                if group['exterior'] is not None and abs(vol-group['volume']) < 1e-6:
                    maps = marked_maps(x, group['exterior'])
                    if maps:
                        group['members'].append(dict(index=r['index'], cusp_map=maps[0]))
                        break
            else:
                seed_maps = marked_maps(x, seed) if abs(vol-float(seed.volume())) < 1e-6 else []
                groups.append(dict(volume=vol, exterior=x, representative=r['index'],
                                   members=[dict(index=r['index'], cusp_map=[[1,0],[0,1]])],
                                   is_seed=bool(seed_maps)))
        except (ValueError, RuntimeError, KeyError, IndexError, ArithmeticError) as error:
            groups.append(dict(volume=vol, exterior=None, representative=r['index'],
                               members=[dict(index=r['index'])], error=repr(error)))
    for group in groups:
        del group['exterior']
    return groups


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('seed', type=Path)
    p.add_argument('output', type=Path)
    p.add_argument('--retry', type=Path, help='Matched retry output for the same seed')
    args = p.parse_args()
    if args.output.exists():
        p.error('output already exists')
    raw = args.seed.read_bytes()
    seed = json.loads(raw)
    friends = list(seed['friends'])
    if args.retry:
        retry = json.loads(args.retry.read_bytes())
        if retry['seed_sha256'] != sha256(raw).hexdigest():
            p.error('retry came from a different seed file')
        friends.extend(r for r in retry['records'] if r['status'] == 'FRIEND')
    exterior = snappy.Manifold(seed['seed_triangulation'])
    friends.sort(key=lambda r: r['index'])
    rows = screen_rows(friends, exterior)
    result = dict(seed=seed['seed']['name'], seed_sha256=sha256(raw).hexdigest(),
                  ht_seed=seed_alias(exterior),
                  counts=dict(Counter(r['category'] for r in rows)), rows=rows,
                  marked_classes=marked_classes(friends, exterior))
    with args.output.open('x') as stream:
        json.dump(result, stream, indent=1)
        stream.write('\n')
    print(result['seed'], result['counts'])
