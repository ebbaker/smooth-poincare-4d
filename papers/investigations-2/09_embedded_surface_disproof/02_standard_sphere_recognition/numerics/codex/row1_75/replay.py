"""Replay the signed #75 drilling, joint diagrams and seed collar isotopy."""
import argparse
from contextlib import redirect_stdout
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import sys

import snappy
from snappy.exterior_to_link.hyp_utils import reorder_link_components
from spherogram.links import simplify
from spherogram.links.links_base import CrossingStrand

HERE = Path(__file__).resolve().parent
INVESTIGATION = HERE.parents[3]
CENSUS = INVESTIGATION / 'numerics/codex/census'
sys.path.insert(0, str(CENSUS))
from run_census import prepare_seed
from friends import abelianization_to_Z, word_class

ID = [[1, 0], [0, 1]]
NEG_ID = [[-1, 0], [0, -1]]
JOINT_NEAR_PATH = (
    ((1, 2), (16, 2), (2, 3)),
    ((1, 0), (15, 0), (0, 1)),
    ((0, 2), (7, 0), (1, 3)),
    ((2, 0), (10, 2), (1, 1)),
    ((1, 2), (27, 2), (2, 3)),
    ((1, 0), (8, 0), (0, 1)),
    ((0, 2), (20, 0), (1, 3)),
    ((1, 0), (28, 0), (0, 1)),
)
SEED_PATH = (
    ('III', ((1, 2), (15, 2), (0, 3))),
    ('III', ((0, 0), (7, 2), (1, 1))),
    ('III', ((1, 2), (8, 2), (0, 3))),
    ('III', ((0, 0), (20, 2), (1, 1))),
    ('III', ((1, 2), (28, 2), (0, 3))),
    ('III', ((3, 0), (26, 2), (0, 1))),
    ('III', ((0, 2), (25, 0), (3, 3))),
    ('I', 3),
)


def read(path):
    return json.loads(path.read_bytes())


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def finite_fill(manifold, cusp, slope):
    filled = manifold.copy()
    filled.dehn_fill(slope, cusp)
    return snappy.Manifold(filled.filled_triangulation())


def cusp_data(isomorphisms):
    return [dict(cusp_images=iso.cusp_images(),
                 cusp_matrices=[[[int(mat[i, j]) for j in range(2)] for i in range(2)]
                                for mat in iso.cusp_maps()],
                 extends_to_link=bool(iso.extends_to_link()))
            for iso in isomorphisms]


def canonical_match(source, target):
    source_canonical = source.canonical_retriangulation()
    target_canonical = target.canonical_retriangulation()
    isomorphisms = source_canonical.isomorphisms_to(target_canonical)
    return dict(source=source_canonical.triangulation_isosig(),
                target=target_canonical.triangulation_isosig(),
                isomorphisms=cusp_data(isomorphisms))


def assert_mark(match, cusp_images, matrices):
    assert match['isomorphisms'] == [dict(cusp_images=cusp_images,
                                        cusp_matrices=matrices, extends_to_link=True)], match


def rooted_chart(root, offset):
    """List adjacency, over/under parity and oriented tails from one root dart."""
    visits = [root]
    indices = {root: (0, offset)}
    rows = []
    for crossing in visits:
        _, shift = indices[crossing]
        neighbors = []
        for pos in range(4):
            other, port = crossing.adjacent[(pos + shift) % 4]
            if other not in indices:
                indices[other] = len(visits), port
                visits.append(other)
            j, other_shift = indices[other]
            neighbors.append((j, (port - other_shift) % 4))
        tails = tuple(sorted((a - shift) % 4 for a, _ in crossing.directions))
        rows.append((shift % 2, tuple(neighbors), tails))
    return rows, [(c.label, indices[c][1]) for c in visits]


def diagram_state(link):
    return dict(crossing_labels=[c.label for c in link.crossings],
                crossing_signs=[c.sign for c in link.crossings], pd=link.PD_code())


def triangle_darts(link):
    return [tuple((dart.crossing.label, dart.strand_index) for dart in face)
            for face in simplify.possible_type_III_moves(link)]


def perform_three_move(link, darts):
    assert darts in triangle_darts(link)
    by_label = {c.label: c for c in link.crossings}
    triangle = [CrossingStrand(by_label[i], port) for i, port in darts]
    simplify.reidemeister_III(link, triangle)


def seed_collar(joint, literal_seed):
    seed = joint.sublink(0)
    states = [dict(move=None, **diagram_state(seed))]
    for kind, data in SEED_PATH:
        if kind == 'III':
            perform_three_move(seed, data)
        else:
            crossing, = [c for c in seed.crossings if c.label == data]
            eliminated, _ = simplify.reidemeister_I(seed, crossing)
            assert eliminated == {crossing}
        seed._rebuild(same_components_and_orientations=True)
        seed._check_crossing_orientations()
        assert len(seed.link_components) == 1 and seed.is_planar()
        states.append(dict(move=[kind, data], **diagram_state(seed)))

    code, left = rooted_chart(seed.crossings[0], 0)
    endpoint_maps = []
    for crossing in literal_seed.crossings:
        for shift in (0, 2):
            candidate, right = rooted_chart(crossing, shift)
            if candidate == code:
                endpoint_maps.append(sorted((a, b, (s - r) % 4)
                                            for (a, r), (b, s) in zip(left, right)))
    assert len(endpoint_maps) == 1 and all(r == 0 for _, _, r in endpoint_maps[0])

    first_triangle = tuple(SEED_PATH[0][1])
    joint_triangles = triangle_darts(joint)
    assert first_triangle not in joint_triangles
    return dict(states=states, endpoint_maps=endpoint_maps,
                first_move_is_a_joint_reidemeister_triangle=False,
                initial_joint_reidemeister_triangles=joint_triangles)


def joint_near_state(joint):
    near = joint.copy()
    for darts in JOINT_NEAR_PATH:
        perform_three_move(near, darts)
        near._rebuild(same_components_and_orientations=True)
        near._check_crossing_orientations()
        assert near.is_planar() and near.linking_number() == 1
    blocked_triangle = ((3, 2), (26, 0), (0, 3))
    assert blocked_triangle in triangle_darts(near.sublink(0))
    assert blocked_triangle not in triangle_darts(near)
    start, = [c for c in near.crossings if c.label == 3]
    current, port = start.adjacent[2]
    mixed = []
    while current.strand_components[port] != current.strand_components[(port + 1) % 4]:
        assert current.strand_components[port] == 0
        mixed.append((current.label, port, 'over' if port % 2 else 'under'))
        current, port = current.adjacent[(port + 2) % 4]
    assert mixed == [(23, 1, 'over'), (2, 0, 'under')]
    assert (current.label, port) == (0, 0)
    return dict(moves=JOINT_NEAR_PATH, endpoint=diagram_state(near),
                blocked_pure_triangle=blocked_triangle, blocked_edge=[[3, 2], [0, 0]],
                intervening_mixed_crossings=mixed)


def rebase_joint(y):
    manifold = y.copy()
    manifold.set_peripheral_curves([[(1, 0), (0, 1)], [(1, 0), (-3, 1)]])
    return manifold


def extract(manifold, seed):
    with redirect_stdout(sys.stderr):
        link = manifold.exterior_to_link(verbose=True, seed=seed, check_answer=False,
                                        careful_perturbation=True, simplify_link=True)
    iso, = [iso for iso in link.exterior().is_isometric_to(manifold, return_isometries=True)
            if iso.extends_to_link() and iso.cusp_maps()[0].det() > 0]
    ordered = reorder_link_components(link, iso.cusp_images())
    return dict(pd=ordered.PD_code(), seed_pd=ordered.sublink(0).PD_code(),
                core_pd=ordered.sublink(1).PD_code(), linking_number=ordered.linking_number())


def replay(extraction=None):
    seed_file = CENSUS / 'seed_1.json'
    friend_file = CENSUS / 'gap_1_75_pd.json'
    comparison_file = CENSUS / 'comparison_1_75.json'
    joint_file = HERE / 'joint_pd.json'
    alternate_file = HERE / 'joint_pd_alternate.json'
    source = read(seed_file)
    row, = [r for r in source['friends'] if r['index'] == 75]
    assert row['m_longitude'] == [-3, 1] and row['S3_slopes'] == [0] and row['k'] == [3]
    friend_pd = read(friend_file)['pd']
    normalized_pd_sha256 = sha256(json.dumps(friend_pd, separators=(',', ':')).encode()).hexdigest()
    assert normalized_pd_sha256 == read(comparison_file)['pd_sha256']

    seed, seed_info, seed_zero = prepare_seed(1)
    assert json.loads(json.dumps(seed_info['certificate'])) == source['seed']['certificate']
    assert seed_info['certificate_replayed'] and str(seed_zero.homology()) == 'Z'
    archived_seed = snappy.Manifold(source['seed_triangulation'])
    assert seed.triangulation_isosig() == archived_seed.triangulation_isosig()
    group = seed_zero.fundamental_group(simplify_presentation=False)
    word = row['word']
    complex_length = complex(group.complex_length(word))
    assert abs(complex_length - complex(*row['length'])) < 1e-7
    generator = word_class(abelianization_to_Z(seed_zero), word)
    assert generator == row['class'] == 1
    fresh = seed_zero.drill_word(word)
    assert [tuple(c) for c in fresh.cusp_info('filling')] == [(0, 1), (0, 0)]
    fresh.dehn_fill((0, 0), 0)
    y = snappy.Manifold(row['Y_isosig'])
    assert y.num_cusps() == 2 and all(y.cusp_info('is_complete'))
    fresh_match = canonical_match(fresh, y)
    assert_mark(fresh_match, [0, 1], [ID, ID])

    if extraction is not None:
        manifold = y if extraction == 75 else fresh
        return extract(rebase_joint(manifold), extraction)

    seed_pd = snappy.Link(source['seed']['certificate'][0])
    seed_refill = finite_fill(y, 1, (1, 0))
    seed_match = canonical_match(seed_pd.exterior(), seed_refill)
    assert_mark(seed_match, [0], [ID])
    friend = finite_fill(y, 0, (0, 1))
    friend.set_peripheral_curves([[(0, 1), (-1, 0)]])
    friend_match = canonical_match(snappy.Link(friend_pd).exterior(), friend)
    assert_mark(friend_match, [0], [NEG_ID])

    seed_s3 = y.copy()
    seed_s3.dehn_fill([(1, 0), (1, 0)])
    friend_s3 = y.copy()
    friend_s3.dehn_fill([(0, 1), (0, 1)])
    common = y.copy()
    common.dehn_fill([(0, 1), (1, 0)])
    assert seed_s3.fundamental_group().num_generators() == 0
    assert friend_s3.fundamental_group().num_generators() == 0
    assert str(common.homology()) == 'Z'
    core = finite_fill(y, 0, (1, 0))
    for slope, homology in (((-3, 1), 'Z'), ((0, 1), 'Z/3')):
        filled_core = core.copy()
        filled_core.dehn_fill(slope)
        assert str(filled_core.homology()) == homology

    joints = []
    for path in (joint_file, alternate_file):
        drawing = read(path)
        joint = snappy.Link(drawing['pd'])
        assert joint.sublink(0).PD_code() == [tuple(x) for x in drawing['seed_pd']]
        assert joint.sublink(1).PD_code() == [tuple(x) for x in drawing['core_pd']]
        assert joint.linking_number() == drawing['linking_number'] == 1
        assert [len(joint.sublink(i).crossings) for i in (0, 1)] == [14, 3]
        assert {cross.sign for cross in joint.sublink(1).crossings} == {1}
        joint_match = canonical_match(joint.exterior(), rebase_joint(y))
        assert_mark(joint_match, [0, 1], [ID, ID])
        joints.append(dict(file=path.name, crossings=len(joint.crossings),
                           link_exterior_to_rebased_y=joint_match))

    primary = snappy.Link(read(joint_file)['pd'])
    pure_seed_match = canonical_match(primary.sublink(0).exterior(), seed_pd.exterior())
    assert_mark(pure_seed_match, [0], [ID])
    controls = INVESTIGATION / 'examples/10_87/signed_seed_transport.json'
    return dict(date='2026-11-30', prepared_for='Edward B. Baker III',
                assistance='OpenAI Codex helper; precise serving model and effort unavailable',
                baseline='4ff25d1426b5', python=sys.version.split()[0],
                versions={p: version(p) for p in ('snappy', 'snappy_manifolds', 'spherogram')},
                input_sha256={str(p.relative_to(INVESTIGATION)): digest(p)
                              for p in (seed_file, friend_file, comparison_file, controls)},
                joint_pd_sha256={p.name: digest(p) for p in (joint_file, alternate_file)},
                row=row, normalized_friend_pd_sha256=normalized_pd_sha256,
                seed_peripheral_isosig=seed.triangulation_isosig(),
                drill=dict(word=word, complex_length=[complex_length.real, complex_length.imag],
                           primitive_homology_image=generator, fresh=fresh.triangulation_isosig(),
                           fresh_to_archived=fresh_match),
                seed_pd_to_seed_refill=seed_match, friend_pd_to_friend_refill=friend_match,
                cusp_order=['seed', 'core'], seed_meridian=[1, 0], seed_longitude=[0, 1],
                core_meridian=[1, 0], core_longitude=[-3, 1],
                friend_meridian_in_y=[0, 1], friend_longitude_in_y=[-1, 0], lift_framing=3,
                seed_sphere_fill=[[1, 0], [1, 0]], friend_sphere_fill=[[0, 1], [0, 1]],
                common_zero_surgery_fill=[[0, 1], [1, 0]],
                common_zero_surgery_homology=str(common.homology()),
                joint_diagrams=joints, pure_seed_to_literal_seed=pure_seed_match,
                seed_collar=seed_collar(primary, seed_pd), joint_near_state=joint_near_state(primary))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--extract', type=int, choices=(75, 1130))
    args = parser.parse_args()
    print(json.dumps(replay(args.extract), indent=1))
