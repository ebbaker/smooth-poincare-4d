"""Deterministic type I/II replay and marked combinatorial SnapPy probe."""

import argparse
from collections import Counter
from hashlib import sha256
from heapq import heapify, heappop, heappush
from importlib.metadata import version
import json
from pathlib import Path
import subprocess
import sys

import snappy
from spherogram import Link
from spherogram.links.simplify import has_reidemeister_I_or_II, reidemeister_I_and_II


HERE = Path(__file__).resolve().parent


def digest(obj):
    return sha256(json.dumps(obj, separators=(',', ':')).encode()).hexdigest()


def report(stage, **result):
    print(json.dumps({'stage': stage, **result}, sort_keys=True), flush=True)


def check_planar_rotation_system(link):
    crossings = set(link.crossings)
    visited = {link.crossings[0]}
    pending = list(visited)
    while pending:
        for neighbor, _ in pending.pop().adjacent:
            if neighbor not in visited:
                visited.add(neighbor)
                pending.append(neighbor)
    assert visited == crossings

    # Rotate around a vertex immediately after crossing an edge.
    darts = {(crossing, side) for crossing in crossings for side in range(4)}
    faces = 0
    while darts:
        start = here = darts.pop()
        while True:
            neighbor, side = here[0].adjacent[here[1]]
            here = (neighbor, (side + 1) % 4)
            if here == start:
                break
            darts.remove(here)
        faces += 1
    assert faces - len(crossings) == 2
    return faces


def signed_linking(link):
    doubled = [[0] * len(link.link_components) for _ in link.link_components]
    for crossing in link.crossings:
        a, b = crossing.strand_components[0], crossing.strand_components[1]
        if a != b:
            doubled[a][b] += crossing.sign
            doubled[b][a] += crossing.sign
    assert all(number % 2 == 0 for row in doubled for number in row)
    return [[number // 2 for number in row] for row in doubled]


def remove_type_one_and_two(link):
    alive = {c.label: c for c in link.crossings}
    pending = list(alive)
    heapify(pending)
    queued = set(pending)
    moves = []
    while pending:
        index = heappop(pending)
        queued.remove(index)
        if index not in alive:
            continue
        eliminated, affected = reidemeister_I_and_II(link, alive[index])
        if not eliminated:
            continue
        assert len(eliminated) in (1, 2) and len(link.link_components) == 3
        assert link.unlinked_unknot_components == 0
        removed = sorted(c.label for c in eliminated)
        for j in removed:
            del alive[j]
        neighbors = sorted(c.label for c in affected)
        moves.append([index, removed, neighbors])
        for j in neighbors:
            if j not in queued:
                heappush(pending, j)
                queued.add(j)

    link._build_components([component[0] for component in link.link_components])
    assert not has_reidemeister_I_or_II(link)
    return moves


def marked_reduction():
    frozen = json.loads((HERE / 'm2c_b44_exterior.json').read_text())
    exporter = HERE / 'm2c_b44_exterior.py'
    assert sha256(exporter.read_bytes()).hexdigest() == (
        '3d35cb4cc77c5f16cda5078bf95ed1ed33dd04b56bb534929bc10697f5072f77'
    )
    data = json.loads(subprocess.check_output([sys.executable, '-B', exporter, '--export']))
    assert data['marked_sha256'] == frozen['marked_sha256']
    pd = data['PD']
    assert digest(pd) == frozen['PD_sha256']
    link = Link(pd, check_planarity=False)
    input_faces = check_planar_rotation_system(link)
    assert len(link.link_components) == 3
    tracked_branches = {
        (c.label, side): c.strand_components[side]
        for c in link.crossings for side in range(2)
    }
    names = {}
    marks = {'x': frozen['hole_edge_labels'][0], 'y': frozen['hole_edge_labels'][1], 'K': 3}
    for name, edge in marks.items():
        names[name], = {tracked_branches[i, s % 2] for i, row in enumerate(pd)
                        for s, label in enumerate(row) if label == edge}
    assert set(names.values()) == {0, 1, 2}
    linking = signed_linking(link)
    report('input', crossings=len(pd), faces=input_faces, components=names, linking=linking)

    moves = remove_type_one_and_two(link)
    reduced_faces = check_planar_rotation_system(link)
    transported = {i: set() for i in names.values()}
    for c in link.crossings:
        for side in range(2):
            transported[tracked_branches[c.label, side]].add(c.strand_components[side])
    assert all(len(choices) == 1 for choices in transported.values())
    image = {i: next(iter(choices)) for i, choices in transported.items()}
    expected_indices = {name: image[i] for name, i in names.items()}
    assert set(image.values()) == {0, 1, 2}
    # The local moves do not rotate the surviving crossing objects before
    # rebuilding component labels. Verify the oriented linking matrix too.
    reduced_linking = signed_linking(link)
    assert [[reduced_linking[image[i]][image[j]] for j in range(3)]
            for i in range(3)] == linking
    assert all(c.strand_components[0] != c.strand_components[1]
               or c.strand_components[0] == expected_indices['K'] for c in link.crossings)
    report('reduced', crossings=len(link.crossings), faces=reduced_faces, components=expected_indices,
           moves=dict(Counter(len(step[1]) for step in moves)),
           move_sha256=digest(moves), pd_sha256=digest(link.PD_code()))
    return link, expected_indices


def export_marked_signature(filled, out):
    signature = filled.triangulation_isosig(
        decorated=True, ignore_cusp_ordering=False,
        ignore_curve_orientations=False, ignore_orientation=False,
    )
    restored = snappy.Triangulation(signature, remove_finite_vertices=False)
    assert restored.num_tetrahedra() == filled.num_tetrahedra()
    assert restored.num_cusps() == 1 and restored.cusp_info(0).topology == 'torus cusp'
    assert any(
        list(iso.cusp_images()) == [0]
        and all(iso.cusp_maps()[0][i, j] == int(i == j) for i in range(2) for j in range(2))
        for iso in filled.isomorphisms_to(restored)
    )
    payload = (signature + '\n').encode('ascii')
    assert len(payload) <= 1024**2
    out.write_bytes(payload)
    report('signature', bytes=len(payload), sha256=sha256(payload).hexdigest())


def probe(stage, export):
    link, marks = marked_reduction()
    if stage == 'moves':
        return
    exterior = link.exterior(with_hyperbolic_structure=False)
    assert exterior.num_cusps() == 3 and exterior.is_orientable()
    report('auxiliary', tetrahedra=exterior.num_tetrahedra(), homology=str(exterior.homology()),
           cusps=marks)
    for mark in ('x', 'y'):
        exterior.dehn_fill((0, 1), marks[mark])
    assert exterior.cusp_info(marks['K']).is_complete
    report('two_slopes_assigned', tetrahedra=exterior.num_tetrahedra(),
           homology=str(exterior.homology()))
    # Meridionally restore K in a copy while retaining the same two zero slopes.
    restored = exterior.copy()
    restored.dehn_fill((1, 0), marks['K'])
    assert str(restored.homology()) == 'Z + Z'
    report('ambient_homology_control', homology=str(restored.homology()))
    if stage == 'fill':
        filled = exterior.filled_triangulation()
        assert filled.num_cusps() == 1 and filled.is_orientable()
        cusp = filled.cusp_info(0)
        assert cusp.is_complete and cusp.topology == 'torus cusp'
        report('one_cusp', tetrahedra=filled.num_tetrahedra(), homology=str(filled.homology()),
               finite_vertices=filled._num_fake_cusps(), topology=cusp.topology)
        if export is not None:
            export_marked_signature(filled, export)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage', choices=('moves', 'auxiliary', 'fill'))
    parser.add_argument('--seed', type=int, default=66, help='SnapPy triangulation move seed')
    parser.add_argument('--export-isosig', type=Path, help='Save the verified decorated signature')
    args = parser.parse_args()
    if args.export_isosig is not None and args.stage != 'fill':
        parser.error('--export-isosig requires the fill stage')
    snappy.set_rand_seed(args.seed)
    report('versions', snappy=snappy.__version__, spherogram=version('spherogram'), seed=args.seed)
    probe(args.stage, args.export_isosig)
