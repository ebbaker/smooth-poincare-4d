"""Test the marked lift from one 17nh friend to b. SnapPy 3.1.1."""
import argparse
import hashlib
import json
from pathlib import Path
import sys

import snappy

ROOT = Path(__file__).resolve().parents[3]
REPLAY = ROOT / 'numerics/codex/friend_markings'
sys.path.insert(0, str(REPLAY))
from replay import fill, peripheral_maps, signed_knot_maps

OUT = ROOT / 'numerics/claude/esd_friends/out'
PIPE = OUT / 'pipeline_17nh10647.json'
ROWS = OUT / 'friends_17nh10647_L5.0.json'
BANDS = OUT.parent / 'bands/runs_all.json'
PUB = REPLAY / 'hexagon/friend_K1_PD.txt'


def describe(group):
    return dict(generators=list(group.generators()), relators=list(group.relators()),
                peripheral=[list(pair) for pair in group.peripheral_curves()])


def transfer(index, seed, mode, displaced):
    snappy.set_rand_seed(seed)
    sys.setrecursionlimit(30000)
    pipe = json.loads(PIPE.read_bytes())
    if index == 1127:
        pipe.update(json.loads(BANDS.read_bytes())['diagram_17nh10647_1127.json'])
    rows = {row['index']: row for row in json.loads(ROWS.read_bytes())}
    old = rows[index]
    archived = snappy.Manifold(old['Y_isosig'])
    n, = old['S3_slopes']
    source = fill(archived, (0, 1), 0)
    source.set_peripheral_curves([[(n, 1), (-1, 0)]])
    archived_source = source.copy()
    source_pd_maps = None
    if str(index) in pipe:
        pd = snappy.Link(pipe[str(index)]['pd']).exterior()
        source_pd_maps = signed_knot_maps(source, pd)
        if mode == 'pd':
            source = pd

    target = snappy.Link(json.loads(PUB.read_text())).exterior()
    target_length = complex(*rows[48]['length'])
    errors = []
    for attempt in range(24):
        survey = source.copy()
        if attempt or mode == 'pd':
            survey.randomize()
        survey.dehn_fill((0, 1))
        try:
            if attempt < 4 or not displaced:
                spec = survey.length_spectrum(2.92, grouped=False, include_words=True)
            else:
                domain = survey.dirichlet_domain(displacement=(0.5,0.3,-0.2),
                         maximize_injectivity_radius=False, include_words=True)
                spec = domain.length_spectrum_dicts(2.92,grouped=False)
            hits = [g for g in spec if abs(complex(g['length']) - target_length) < 1e-6]
            if len(hits) != 1:
                raise ValueError(f'{len(hits)} matching lengths')
            geo = hits[0]
            presentation = survey.fundamental_group(simplify_presentation=False)
            if abs(complex(presentation.complex_length(geo['word'])) - target_length) > 1e-6:
                raise ValueError('Word length differs from the measured length')
            link = survey.drill_word(geo['word'], bits_prec=120 if attempt >= 4 else 53)
            if link.num_cusps() != 2:
                raise ValueError('Drill did not produce two cusps')
            link.dehn_fill((0, 0), 0)
            check_source = signed_knot_maps(fill(link, (1, 0), 1), archived_source)
            b_exterior = fill(link, (0, 1), 0)
            maps = peripheral_maps(b_exterior, target)
            slopes = set()
            for iso in maps:
                (a, b), (c, d) = iso['matrices'][0]
                if a*d - b*c == 1 and a == 0 and abs(c) == 1:
                    # (1,0) is the drilled meridian and goes to b's longitude.
                    # Pull back b's meridian and normalize to (coefficient,1).
                    slopes.add(-d // c)
            if len(slopes) != 1:
                raise ValueError(f'No unique signed b-meridian from {maps}')
            mer, = slopes
            new_b = b_exterior.copy()
            new_b.set_peripheral_curves([[(mer, 1), (-1, 0)]])
            check_b = signed_knot_maps(new_b, target)
            dual = fill(link, (1, 0), 0)
            group = dual.fundamental_group()
            if str(dual.homology()) != 'Z':
                raise ValueError('Dual exterior has unexpected first homology')
            # The kernel of H_1(boundary) -> H_1(dual) has one primitive slope.
            # Test via exact integral filling homology without a Sage dependency.
            for longitude in sorted(range(-100,101), key=abs):
                longitude_test = dual.copy()
                longitude_test.dehn_fill((longitude,1))
                if str(longitude_test.homology()) == 'Z':
                    break
            else:
                raise ValueError('No primitive longitude (a,1), |a| <= 100')
            k = mer - longitude
            data = dict(index=index, seed=seed, mode=mode, software=snappy.__version__,
                        use_displaced_domain=displaced and attempt>=4,
                        input_sha256={p.name:hashlib.sha256(p.read_bytes()).hexdigest()
                                      for p in (PIPE, ROWS, PUB, BANDS)},
                        attempted_retriangulations=attempt+1, errors=errors,
                        parent_to_source_pd=source_pd_maps, stored_source_isosig=old['Y_isosig'],
                        source_meridian_in_archived_basis=[n,1],
                        source_zero_surgery_isosig=survey.triangulation_isosig(),
                        length_cutoff=2.92, spectrum_count=len(spec), target_length=rows[48]['length'],
                        rediscovered_length=[float(geo['length'].real()),float(geo['length'].imag())],
                        word=geo['word'], drill_precision=120 if attempt>=4 else 53,
                        two_cusp_isosig=link.triangulation_isosig(), source_refill_maps=check_source,
                        b_exterior_maps=maps, b_meridian=[mer,1], b_rebased_maps=check_b,
                        dual_longitude=[longitude,1], dual_group=describe(group),
                        dual_isosig=dual.triangulation_isosig(),
                        framed_lift=k, cyclic=(group.num_generators()==1 and group.num_relators()==0))
            if not data['cyclic']:
                try:
                    data['dual_identifications']=[str(x) for x in dual.identify()]
                except Exception as ex:
                    data['dual_identification_error']=str(ex)
            return data
        except (RuntimeError, ValueError, ArithmeticError) as ex:
            errors.append(str(ex)[:230])
    raise RuntimeError(f'No checked drilling in 24 attempts: {errors}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('index', type=int,choices=[12,1019,1127])
    parser.add_argument('seed',type=int)
    parser.add_argument('mode',choices=['archive','pd'])
    parser.add_argument('--displaced', action='store_true', help='Try a displaced Dirichlet basepoint after four attempts')
    args = parser.parse_args()
    print(json.dumps(transfer(args.index,args.seed,args.mode,args.displaced), indent=2))
