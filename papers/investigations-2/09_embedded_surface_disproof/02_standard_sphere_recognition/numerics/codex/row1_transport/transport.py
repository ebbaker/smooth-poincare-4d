"""Replay the fixed #75 joint collar by legal oriented diagram moves."""
from importlib.metadata import version
import json
from pathlib import Path
import sys

import snappy
from spherogram.links import simplify
from spherogram.links.links_base import CrossingStrand

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'row1_75'))
import replay as collar

BLOCKED = ((3, 2), (26, 0), (0, 3))
PATH = (
    ('II+', ((0, 3), (23, 0))),
    ('III', ((2, 0), (31, 2), (0, 1))),
    ('III', ((23, 3), (32, 2), (0, 3))),
    ('III', ((3, 0), (26, 2), (0, 1))),
    ('III', ((0, 2), (25, 0), (3, 3))),
    ('I-', 3),
)


def vertex(link, label):
    crossing, = [c for c in link.crossings if c.label == label]
    return crossing


def port(link, name):
    label, slot = name
    return CrossingStrand(vertex(link, label), slot)


def dart_names(face):
    return tuple((dart.crossing.label, dart.strand_index) for dart in face)


def anchor_data(link):
    return [(i, sorted(vertex(link, i).directions), list(vertex(link, i).strand_components))
            for i in (7, 11)]


def endpoint_maps(source, target):
    reference, first = collar.rooted_chart(source.crossings[0], 0)
    maps = []
    for c in target.crossings:
        for shift in (0, 2):
            chart, second = collar.rooted_chart(c, shift)
            if reference == chart:
                maps.append(sorted((a, b, (s-r) % 4) for (a, r), (b, s) in zip(first, second)))
    return maps


def triangle_edges(link, face):
    height = {0: 'bottom', 1: 'middle', 2: 'top'}
    edges = {}
    for i, corner in enumerate(face):
        a = port(link, corner).rotate()
        b = port(link, face[(i + 1) % 3])
        assert a.opposite() == b
        key = height[a.strand_index % 2 + b.strand_index % 2]
        assert key not in edges
        assert a.crossing.strand_components[a.strand_index] == b.crossing.strand_components[b.strand_index]
        edges[key] = dict(endpoints=dart_names((a, b)),
                          component=a.crossing.strand_components[a.strand_index])
    assert set(edges) == set(height.values())
    return edges


def step(link, kind, data):
    old_signs = {c.label: c.sign for c in link.crossings}
    dropped = set()
    edge_data = None
    if kind == 'II+':
        face, = [dart_names(f) for f in link.faces() if set(data) <= set(dart_names(f))]
        assert face == ((26, 0), (0, 3), (2, 2), (23, 0), (3, 2))
        a, b = [port(link, d) for d in data]
        assert a.crossing.strand_components[a.strand_index] == 0
        assert b.crossing.strand_components[b.strand_index] == 1
        simplify.reverse_type_II(link, a, b, 31, 32, rebuild=True)
        assert [vertex(link, i).sign for i in (31, 32)] == [-1, 1]
        assert all(list(vertex(link, i).strand_components) == [1, 0, 1, 0] for i in (31, 32))
    elif kind == 'III':
        face = data
        edge_data = triangle_edges(link, face)
        collar.perform_three_move(link, data)
        link._rebuild(same_components_and_orientations=True)
    else:
        face = ((3, 1),)
        assert face in [dart_names(f) for f in link.faces()]
        crossing = vertex(link, data)
        assert set(crossing.strand_components) == {0}
        eliminated, _ = simplify.reidemeister_I(link, crossing)
        assert eliminated == {crossing}
        dropped.add(data)
        link._rebuild(same_components_and_orientations=True)
    assert all(vertex(link, i).sign == sign for i, sign in old_signs.items() if i not in dropped)
    return face, edge_data


def record_state(link):
    return dict(**collar.diagram_state(link),
                oriented_component_slots=[dart_names(c) for c in link.link_components],
                linking_number=link.linking_number(),
                core_self_writhe=sum(c.sign for c in link.sublink(1).crossings))


def check():
    paths = (collar.HERE / 'joint_pd.json', collar.HERE / 'replay.json',
             collar.CENSUS / 'seed_1.json', HERE.parent / 'row1_movie/stage_1.json',
             HERE.parent / 'row1_movie/stage_2.json')
    drawing, saved, archive = map(collar.read, paths[:3])
    start = snappy.Link(drawing['pd'])
    for darts in collar.JOINT_NEAR_PATH:
        collar.perform_three_move(start, darts)
        start._rebuild(same_components_and_orientations=True)
    assert json.loads(json.dumps(collar.diagram_state(start))) == saved['joint_near_state']['endpoint']
    assert BLOCKED not in collar.triangle_darts(start)
    expected = start.sublink(0)
    stable = CrossingStrand(vertex(expected, 7), 2)
    collar.perform_three_move(expected, BLOCKED)
    # Reorient from a dart outside the triangle. A component start within the
    # changed triangle can be stale after the isolated diagram mutation.
    expected.link_components = [[stable]]
    expected._rebuild(same_components_and_orientations=True)

    anchors = anchor_data(start)
    core = start.sublink(1)
    assert {c.label for c in core.crossings} == {11, 17, 22}
    literal = snappy.Link(archive['seed']['certificate'][0])
    states = [dict(move=None, supporting_face=None, **record_state(start))]
    frozen_projection_maps = []
    for move in PATH:
        support, edges = step(start, *move)
        start._check_crossing_orientations()
        assert start.is_planar() and anchor_data(start) == anchors
        assert start.linking_number() == 1 and len(start.link_components) == 2
        assert len(start.sublink(1).crossings) == 3
        assert sum(c.sign for c in start.sublink(1).crossings) == 3
        states.append(dict(move=move, supporting_face=support, triangle_edges=edges, **record_state(start)))
        if len(states) == 5:
            frozen_projection_maps = endpoint_maps(start.sublink(0), expected)
            assert len(frozen_projection_maps) == 1

    seed = start.sublink(0)
    literal_maps = endpoint_maps(seed, literal)
    assert len(literal_maps) == 1 and len(seed.crossings) == 13
    assert len(start.crossings) == 32
    row, = [friend for friend in archive['friends'] if friend['index'] == 75]
    target = collar.rebase_joint(snappy.Manifold(row['Y_isosig']))
    reread = snappy.Link(start.PD_code())
    whole_match = collar.canonical_match(reread.exterior(), target)
    collar.assert_mark(whole_match, [0, 1], [collar.ID, collar.ID])

    return dict(date='2026-11-30', prepared_for='Edward B. Baker III', baseline='3d3099cedac4',
                dispatch='gpt-6.2-sol / ultra', exact_server_telemetry='unavailable',
                python=sys.version.split()[0],
                software={name: version(name) for name in ('snappy', 'snappy_manifolds', 'spherogram')},
                input_sha256={str(p.relative_to(collar.INVESTIGATION)): collar.digest(p) for p in paths},
                ordered_components=['seed', 'core'], framing=[0, 3], initial_near_state=states[0],
                frozen_pure_move=BLOCKED, frozen_projection_maps=frozen_projection_maps,
                states=states[1:], final_joint_PD=start.PD_code(), final_seed_PD=seed.PD_code(),
                final_core_PD=start.sublink(1).PD_code(), final_seed_labels=sorted(c.label for c in seed.crossings),
                final_seed_to_literal_maps=literal_maps, final_marked_exterior=whole_match)


if __name__ == '__main__':
    print(json.dumps(check(), indent=1))
