"""Replay the eight saved whole-link moves and the local signed #75 lift."""
from collections import defaultdict
from hashlib import sha256
from importlib.metadata import version
from itertools import product
import json
from pathlib import Path

from spherogram import Link
from spherogram.links import simplify
from spherogram.links.links_base import CrossingStrand


HERE = Path(__file__).resolve().parent
JOINT = HERE.parent / "row1_75"
SEED = HERE.parents[3] / "numerics/codex/census/seed_1.json"
LOCAL_CROSSINGS = {0, 2, 3, 23, 26}
NEW_CROSSINGS = (31, 32)
LOCAL_THREE = (
    ((2, 0), (31, 2), (0, 1)),
    ((23, 3), (32, 2), (0, 3)),
    ((3, 0), (26, 2), (0, 1)),
    ((0, 2), (25, 0), (3, 3)),
)


def read(path):
    return json.loads(path.read_bytes())


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def crossings(link):
    return {c.label: c for c in link.crossings}


def diagram(link):
    return dict(
        crossing_labels=[c.label for c in link.crossings],
        crossing_signs=[c.sign for c in link.crossings],
        pd=link.PD_code(),
    )


def ports(link, *darts):
    by_name = crossings(link)
    return [CrossingStrand(by_name[c], p) for c, p in darts]


def twin_map(link):
    """Pair darts by edge label in the raw planar diagram."""
    ids = [c.label for c in link.crossings]
    incidence = defaultdict(list)
    for label, quad in zip(ids, link.PD_code()):
        for p, edge in enumerate(quad):
            incidence[edge].append((label, p))
    pairs = {}
    for a, b in incidence.values():
        pairs[a] = b
        pairs[b] = a
    return pairs


def rotate(dart, n):
    c, p = dart
    return c, (p + n) % 4


def face_walks(link):
    pairs = twin_map(link)
    unused = set(pairs)
    faces = []
    while unused:
        start = min(unused)
        face = []
        current = start
        while current in unused:
            unused.remove(current)
            face.append(current)
            current = pairs[rotate(current, 1)]
        assert current == start
        faces.append(tuple(face))
    return faces


def cyclic_min(word):
    return min(word[i:] + word[:i] for i in range(len(word)))


def sign_by_label(link):
    return {c.label: c.sign for c in link.crossings}


def writhe(link, component):
    return sum(c.sign for c in link.crossings if set(c.strand_components) == {component})


def update_orientations(link):
    link._rebuild(same_components_and_orientations=True)
    link._check_crossing_orientations()
    assert len(link.link_components) == 2
    assert len(face_walks(link)) - len(link.crossings) == 2
    assert link.linking_number() == 1 and writhe(link, 1) == 3


def move_three(link, darts):
    assert cyclic_min(darts) in {cyclic_min(face) for face in face_walks(link)}
    assert len({c for c, _ in darts}) == 3
    assert 0 < sum(p % 2 for _, p in darts) < 3
    assert darts[1][1] % 2 == 0 and darts[2][1] % 2 == 1
    signs = sign_by_label(link)
    simplify.reidemeister_III(link, ports(link, *darts))
    update_orientations(link)
    assert sign_by_label(link) == signs
    return dict(move="RIII", face=darts, **diagram(link))


def inspect_patch(link, inside):
    """Read the oriented perimeter and follow the four through-strands."""
    twin = twin_map(link)
    verts = crossings(link)
    boundary = {inner: outer for inner, outer in twin.items()
                if inner[0] in inside and outer[0] not in inside}
    start = min(boundary)
    perimeter = [start]
    next_port = rotate(start, 1)
    while next_port != start:
        if next_port in boundary:
            perimeter.append(next_port)
            next_port = rotate(next_port, 1)
        else:
            assert next_port[0] in inside
            next_port = rotate(twin[next_port], 1)
    assert set(perimeter) == set(boundary) and len(perimeter) == 8
    perimeter_ext = tuple(boundary[d] for d in perimeter)
    strands = []
    for inside_entry in perimeter:
        label, p = inside_entry
        if (p, (p + 2) % 4) not in verts[label].directions:
            continue
        current = inside_entry
        strand_ports = []
        while current[0] in inside:
            strand_ports.append(current)
            current = twin[rotate(current, 2)]
        strands.append(dict(
            start=boundary[inside_entry],
            end=current,
            entries=strand_ports,
            component=verts[label].strand_components[p],
        ))
    assert len(strands) == 4
    return dict(exterior_perimeter=cyclic_min(perimeter_ext), oriented_strands=strands)


def strand_signature(patch):
    return {(
        item["start"], item["end"], item["component"]
    ) for item in patch["oriented_strands"]}


def literal_maps(source, target):
    """Find orientation-preserving planar maps with source names retained."""
    left, right = twin_map(source), twin_map(target)
    lc, rc = crossings(source), crossings(target)
    base = min(lc)
    maps = []
    for destination, shift in product(rc, (0, 2)):
        assigned = {base: (destination, shift)}
        queue = [base]
        for x in queue:
            y, offset = assigned[x]
            got = {((a + offset) % 4, (b + offset) % 4) for a, b in lc[x].directions}
            if got != rc[y].directions or lc[x].sign != rc[y].sign:
                break
            consistent = True
            for a in range(4):
                xn, xa = left[x, a]
                yn, ya = right[y, (a + offset) % 4]
                entry = yn, (ya - xa) % 4
                if entry[1] % 2 or (xn in assigned and assigned[xn] != entry):
                    consistent = False
                    break
                if xn not in assigned:
                    assigned[xn] = entry
                    queue.append(xn)
            if not consistent:
                break
        else:
            if len({y for y, _ in assigned.values()}) == len(lc) == len(rc):
                maps.append([[x, *assigned[x]] for x in sorted(assigned)])
    return maps


def check():
    initial_file, replay_file = JOINT / "joint_pd.json", JOINT / "replay.json"
    initial, previous = read(initial_file), read(replay_file)
    saved = previous["joint_near_state"]
    link = Link(initial["pd"])
    old_moves = [move_three(link, tuple(map(tuple, face))) for face in saved["moves"]]
    assert json.loads(json.dumps(diagram(link))) == saved["endpoint"]

    pure_triangle = ((3, 2), (26, 0), (0, 3))
    pentagon = ((26, 0), (0, 3), (2, 2), (23, 0), (3, 2))
    bigon = ((23, 3), (2, 3))
    top, core = (0, 3), (23, 0)
    assert cyclic_min(pure_triangle) in face_walks(link.sublink(0))
    faces = face_walks(link)
    assert cyclic_min(pure_triangle) not in faces
    assert cyclic_min(pentagon) in faces and cyclic_min(bigon) in faces
    twin = twin_map(link)
    assert twin[23, 0] == (2, 3)
    assert twin[3, 2] == (23, 1) and twin[23, 3] == (2, 0) and twin[2, 2] == (0, 0)
    before = inspect_patch(link, LOCAL_CROSSINGS)

    signs = sign_by_label(link)
    simplify.reverse_type_II(link, *ports(link, top, core), *NEW_CROSSINGS, rebuild=False)
    update_orientations(link)
    by_label = crossings(link)
    assert all(by_label[k].sign == s for k, s in signs.items())
    assert [by_label[i].sign for i in NEW_CROSSINGS] == [-1, 1]
    assert all(by_label[i].strand_components == [1, 0, 1, 0] for i in NEW_CROSSINGS)
    lifted = [dict(move="mixed RII insertion", face=cyclic_min(pentagon),
                   over_edge_head=top, under_edge_head=core, new_labels=NEW_CROSSINGS,
                   **diagram(link))]
    lifted.extend(move_three(link, face) for face in LOCAL_THREE[:3])
    after = inspect_patch(link, LOCAL_CROSSINGS | set(NEW_CROSSINGS))
    assert before["exterior_perimeter"] == after["exterior_perimeter"]
    assert strand_signature(before) == strand_signature(after)

    lifted.append(move_three(link, LOCAL_THREE[3]))
    monogon = ((3, 1),)
    assert monogon in face_walks(link)
    removed, _ = simplify.reidemeister_I(link, crossings(link)[3])
    assert {c.label for c in removed} == {3}
    update_orientations(link)
    lifted.append(dict(move="RI deletion", face=monogon, **diagram(link)))

    endpoint = link.sublink(0)
    literal = Link(read(SEED)["seed"]["certificate"][0])
    maps = literal_maps(endpoint, literal)
    assert len(maps) == 1
    assert [len(link.sublink(i).crossings) for i in (0, 1)] == [13, 3]
    assert len(link.crossings) == 32
    assert sign_by_label(link)[31] == -1 and sign_by_label(link)[32] == 1
    return dict(
        baseline="3d3099cedac4",
        hashes={p.name: digest(p) for p in (initial_file, replay_file, SEED)},
        spherogram=version("spherogram"),
        saved_moves_replayed=old_moves,
        pure_triangle=pure_triangle,
        blocking_pentagon=pentagon,
        blocking_bigon=bigon,
        core_cap_edge=[[23, 0], [2, 3]],
        seed_sides=dict(bottom=[[3, 2], [0, 0]], middle=[[3, 3], [26, 0]],
                        top=[[26, 1], [0, 3]]),
        bottom_mixed_over_under=[[23, 1, "seed over"], [2, 0, "seed under"]],
        local_tangle_before=before,
        lifted_moves=lifted,
        local_tangle_after_first_pure_RIII=after,
        endpoint=diagram(link),
        endpoint_literal_seed_maps=maps,
        endpoint_linking=int(link.linking_number()),
        endpoint_core_self_writhe=writhe(link, 1),
        core_seifert_framing=3,
    )


if __name__ == "__main__":
    print(json.dumps(check(), indent=1))

