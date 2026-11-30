"""Run one numbered one-cusp RibbonLinks entry through the note 05 geodesic search."""
import argparse
from collections import Counter
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import random
import sys

import snappy
from spherogram.links.bands.search import verify_ribbon_to_unknot

HERE = Path(__file__).resolve().parent
PILOT_LIB = HERE.parents[1] / 'claude/esd_friends/lib'
sys.path.insert(0, str(PILOT_LIB))
from friends import search


def seed_info(index):
    table = snappy.RibbonLinks(num_cusps=1)
    entry = table[index]
    certificate = entry.ribbon_cert
    link = snappy.Link(certificate[0])
    exterior = link.exterior()
    isos = exterior.is_isometric_to(entry, return_isometries=True)
    maps = [iso.cusp_maps()[0] for iso in isos if iso.extends_to_link()]
    if not maps:
        raise ValueError('No meridian-preserving match to the RibbonLinks entry')
    if certificate[-1] != 'unknot':
        raise ValueError('This runner needs a ribbon certificate ending at the unknot')
    if not verify_ribbon_to_unknot(link, certificate):
        raise ValueError('Ribbon certificate did not replay')
    return exterior, dict(index=index, table_size=len(table), name=entry.name(),
                          certificate=certificate, certificate_replayed=True,
                          pd_to_entry_maps=[[[int(m[i, j]) for j in range(2)]
                                             for i in range(2)] for m in maps],
                          exterior_volume=float(exterior.volume()))


def prepare_seed(index, recursion_limit=20000):
    sys.setrecursionlimit(recursion_limit)
    random.seed(index)
    snappy.set_rand_seed(index)
    exterior, seed = seed_info(index)
    # The ribbon-certificate PD fixes the chirality of the whole experiment.
    # A table triangulation can have the opposite orientation.
    for attempt in range(30):
        if attempt:
            exterior.randomize()
        z = exterior.copy()
        z.dehn_fill((0, 1))
        if z.solution_type() == 'all tetrahedra positively oriented':
            break
    else:
        raise ValueError('No geometric triangulation found for zero surgery')
    if str(z.homology()) != 'Z':
        raise ValueError('Seed longitude failed its homology check')
    return exterior, seed, z


def next_geometry(exterior):
    for _ in range(40):
        exterior.randomize()
        z = exterior.copy()
        z.dehn_fill((0,1))
        if z.solution_type() == 'all tetrahedra positively oriented':
            return z
    raise ValueError('no geometric retriangulation for a Dirichlet retry')


class DisplacedDomain:
    """Use the same unsimplified group at a second Dirichlet basepoint."""

    def __init__(self, exterior):
        self.manifold = exterior.copy()

    def copy(self):
        return self

    def __getattr__(self, name):
        return getattr(self.manifold,name)

    def length_spectrum(self, cutoff, include_words, grouped):
        domain = self.manifold.dirichlet_domain(displacement=(0.5,0.3,-0.2),
            maximize_injectivity_radius=False, include_words=include_words)
        rows = domain.length_spectrum_dicts(cutoff,grouped=grouped)
        group = self.manifold.fundamental_group(simplify_presentation=False)
        for row in rows:
            measured = complex(group.complex_length(row['word']))
            if abs(measured-complex(row['length'])) > 1e-6:
                raise ValueError('displaced spectrum word failed its complex-length check')
        return rows


def run(index, cutoff, nmax, recursion_limit=20000):
    exterior, seed, z = prepare_seed(index, recursion_limit)
    spectrum_mode = 'default'
    for attempt in range(6):
        input_tri = exterior._to_string()
        try:
            records = search(exterior, cutoff, nmax=nmax)
            break
        except RuntimeError as error:
            if 'Dirichlet construction failed' not in str(error):
                raise
            if attempt == 5:
                records = search(DisplacedDomain(exterior), cutoff, nmax=nmax)
                spectrum_mode = 'displaced'
                break
            z = next_geometry(exterior)
    statuses = Counter(row['status'].split(':')[0] for row in records)
    result = dict(seed=seed, cutoff=cutoff, nmax=nmax, seed_triangulation=input_tri,
                  dirichlet_restarts=attempt, spectrum_mode=spectrum_mode,
                  zero_surgery_volume=float(z.volume()), geodesics=len(records),
                  status_counts=dict(statuses),
                  drilling_failures=[r for r in records if r['status'].startswith('drill failed')],
                  friends=[r for r in records if r['status'] == 'FRIEND'],
                  packages={p: version(p) for p in ['snappy','snappy_manifolds','spherogram','sympy']},
                  search_sha256=sha256((PILOT_LIB/'friends.py').read_bytes()).hexdigest())
    return result


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('index', type=int)
    p.add_argument('output', type=Path)
    p.add_argument('--cutoff', type=float, default=5.0)
    p.add_argument('--nmax', type=int, default=12)
    p.add_argument('--recursion-limit', type=int, default=20000)
    args = p.parse_args()
    if args.output.exists():
        p.error('output already exists')
    result = run(args.index, args.cutoff, args.nmax, args.recursion_limit)
    with args.output.open('x') as stream:
        json.dump(result, stream, indent=1)
        stream.write('\n')
    print(result['seed']['name'], result['status_counts'], flush=True)
