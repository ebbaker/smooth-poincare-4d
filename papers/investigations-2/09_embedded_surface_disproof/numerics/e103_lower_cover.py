"""Replay the fourteen RII moves and four-hit disk on signed #75."""
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import runpy

BRANCH = Path(__file__).resolve().parents[1]
SSR = BRANCH / "02_standard_sphere_recognition/numerics/codex"
SOURCE = SSR / "row1_lower_strip/receipt.json"
LOADER = SSR / "row1_dot_boundary/replay.py"
DIAGRAM_READER = SSR / "row1_move3_check/replay.py"
INPUTS = {
    SOURCE: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    DIAGRAM_READER: "7cfde76511f5e0456b96ddfc8b2c4fc323da4bfee5c6e50b242eed0481da9675",
}
NAMES = ("U1", "U2", "m", "gamma_l")
DOT, RIM, TREFOIL, LOWER = range(1, 5)
MOVES = (
    ((3, 3), (73, 0)), ((20, 0), (76, 1)), ((46, 2), (47, 3)),
    ((91, 1), (93, 0)), ((95, 2), (96, 3)), ((65, 2), (66, 3)),
    ((63, 3), (94, 0)), ((64, 3), (92, 0)), ((116, 0), (118, 1)),
    ((85, 2), (86, 3)), ((110, 2), (114, 1)), ((115, 2), (117, 3)),
    ((55, 2), (56, 3)), ((109, 2), (113, 1)),
)
HEIGHTS = {
    (2, 1): 1, (12, 0): -1, (21, 0): -2, (21, 3): -1,
    (22, 0): -1, (34, 0): -1, (45, 0): -1, (48, 0): -1,
    (59, 2): -1, (60, 2): -1, (74, 2): -1, (75, 3): 1,
    (77, 1): 1, (78, 3): 1, (119, 0): -1, (120, 0): -1,
}


def rotate(dart, shift):
    return dart[0], (dart[1] + shift) % 4


def project(diagram, indices, prefix=()):
    words = [diagram.words[i] for i in indices]
    visits = Counter(label for word in words for label, _ in word)
    signs = {label: diagram.signs[label] for label, count in visits.items() if count == 2}
    return diagram.rebuild([*prefix, *(tuple(d for d in word if d[0] in signs)
                                        for word in words)], signs)


def connected_spherical(diagram):
    dart = min(diagram.mate)
    reached = {dart}
    pending = [dart]
    for dart in pending:
        for port in (diagram.mate[dart], rotate(dart, 1)):
            if port not in reached:
                reached.add(port)
                pending.append(port)
    assert reached == diagram.mate.keys()
    assert len(diagram.faces(-1)) == len(diagram.signs) + 2


def reduce_bigon(diagram, face):
    assert face in diagram.faces(-1)
    a, b = face
    deleted = {a[0], b[0]}
    assert len(deleted) == 2
    assert diagram.signs[a[0]] + diagram.signs[b[0]] == 0
    assert diagram.mate[a] == rotate(b, 1) and diagram.mate[b] == rotate(a, 1)
    assert (a[1] % 2, b[1] % 2) in ((0, 1), (1, 0))
    ports = sorted((d, end) for d, end in diagram.mate.items()
                   if d[0] in deleted and end[0] not in deleted)
    assert len(ports) == 4 and len({end for _, end in ports}) == 4
    signs = {c: s for c, s in diagram.signs.items() if c not in deleted}
    words = [tuple(d for d in word if d[0] in signs) for word in diagram.words]
    assert all(words[1:])
    child = diagram.rebuild(words, signs)
    connected_spherical(child)
    for dart, mate in child.mate.items():
        route, reached = diagram.walk(dart, signs)
        assert reached == mate
        if len(route) > 1:
            assert (diagram.mate[dart], dart) in ports
            assert (diagram.mate[mate], mate) in ports
    return child, {"face": face, "external_ports": ports, "crossings": len(signs)}


def dot_levels(diagram):
    word = diagram.words[TREFOIL]
    start = word.index((123, 0)) + 1
    owners = diagram.slots()
    rim = diagram.words[RIM]
    assert rim[0] == (2, 0)
    assert all(slot % 2 or owners[(label, 1)] != DOT for label, slot in rim)
    running = 0
    levels, based_word = {}, []
    for label, slot in word[start:] + word[:start]:
        if slot % 2 == 0:
            over = owners[(label, 1)]
            if over == DOT:
                running += diagram.signs[label]
            if over in (DOT, RIM):
                based_word.append((1 if over == DOT else 2) * diagram.signs[label])
        levels[label, slot] = running
    assert running == 0
    return levels, based_word


def disk_witness(diagram, cut_sides):
    sides, counts = cut_sides(diagram)
    assert counts == {"left": 28, "right": 9}
    for index in (DOT, LOWER):
        for entry in diagram.words[index]:
            assert sides[entry] == sides[rotate(entry, 2)] == "left"
    visits = diagram.words[TREFOIL]
    edges = [(a, b) for a, b in zip(visits, visits[1:] + visits[:1])
             if sides[rotate(a, 2)] == "right"]
    assert HEIGHTS.keys() == {d for edge in edges for d in edge}
    rim = {d[0] for d in diagram.words[RIM]}
    for label, slot in HEIGHTS:
        if label in rim:
            assert HEIGHTS[label, slot] == (1 if slot % 2 else -1)
        elif slot % 2 == 0:
            over, = (d for d in HEIGHTS if d[0] == label and d[1] % 2)
            assert HEIGHTS[label, slot] < HEIGHTS[over]
    levels, _ = dot_levels(diagram)
    hits = []
    for a, b in edges:
        assert levels[a] == levels[b]
        if HEIGHTS[a] * HEIGHTS[b] > 0:
            continue
        step = abs(HEIGHTS[a]), abs(HEIGHTS[b] - HEIGHTS[a])
        sign = -1 if HEIGHTS[b] > HEIGHTS[a] else 1
        hits.append({"departure": rotate(a, 2), "arrival": b, "fraction": step,
                     "sign": sign, "trefoil_sheet_at_rim_zero": -levels[a]})
    assert Counter((hit["trefoil_sheet_at_rim_zero"], hit["sign"]) for hit in hits) == {
        (-1, -1): 1, (0, -1): 1, (0, 1): 1, (1, 1): 1,
    }
    return counts, hits


def cyclic_reduce(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == -letter:
            reduced.pop()
        else:
            reduced.append(letter)
    while len(reduced) > 1 and reduced[0] == -reduced[-1]:
        reduced = reduced[1:-1]
    return reduced


def main():
    for path, expected in INPUTS.items():
        assert sha256(path.read_bytes()).hexdigest() == expected
    reader = runpy.run_path(str(LOADER))
    payload = json.loads(SOURCE.read_bytes())
    original = reader["Diagram"].read(payload["chart_in_raw_slots_and_inherited_printed_arrows"])
    assert len(original.signs) == 128
    indices = [payload["ordered_components"].index(name) for name in NAMES]
    # The shared cut checker uses numbered slots with the rim in slot two.
    diagram = project(original, indices, prefix=((),))
    assert len(diagram.signs) == 63
    connected_spherical(diagram)
    hopf = project(diagram, (DOT, LOWER))
    assert hopf.words == (((140, 3), (141, 2)), ((140, 0), (141, 1)))
    assert hopf.signs == {140: 1, 141: 1}
    connected_spherical(hopf)
    _, based_word = dot_levels(diagram)
    reduced_word = cyclic_reduce(based_word)
    assert len(based_word) == 30 and reduced_word == [-2, -1, 2, 1, 2, 1, -2, -1]
    supports = []
    for face in MOVES:
        diagram, support = reduce_bigon(diagram, face)
        supports.append(support)
    assert len(diagram.signs) == 35
    counts, hits = disk_witness(diagram, reader["cut_sides"])
    print(json.dumps({
        "source_sha256": INPUTS[SOURCE], "reader_sha256": INPUTS[DIAGRAM_READER],
        "ordered_components": NAMES, "input_crossings": 63, "output_crossings": 35,
        "positive_hopf_component_cycles": hopf.words, "positive_hopf_signs": hopf.signs,
        "signed_dot_word_a_is_1_b_is_2": based_word, "cyclically_reduced_word": reduced_word,
        "decreases": supports, "terminal_component_cycles": diagram.words[1:],
        "disk_side": "right", "faces_by_side": counts,
        "trefoil_heights": sorted(HEIGHTS.items()), "trefoil_hits": hits,
    }, indent=2))


if __name__ == "__main__":
    main()
