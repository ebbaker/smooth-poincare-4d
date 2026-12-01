"""Signed boundary words of the two bigons and the endpoint push on signed #75."""
from hashlib import sha256
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
BASE = HERE.parent
FILES = {
    "chart": BASE / "row1_move4_face_replay/receipt.json",
    "disk": BASE / "row1_cap2_upper_disk/receipt.json",
    "postband": BASE / "row1_lower_strip/receipt.json",
}
# Letters A,B,C are the trefoil arcs beginning at undercrossings 16,10,21.
NAMES = {16: "A", 10: "B", 21: "C"}
IDENTITY = (1, 0, 0, 1)


def inverse(word):
    return [(g, -e) for g, e in reversed(word)]


def reduce_word(word):
    result = []
    for g, e in word:
        if result and result[-1] == (g, -e):
            result.pop()
        else:
            result.append((g, e))
    return result


def product(a, b):
    x, y, z, w = a
    q, r, s, t = b
    return (x*q + y*s, x*r + y*t, z*q + w*s, z*r + w*t)


def matrix(word, generators):
    result = IDENTITY
    for name, exponent in word:
        x, y, z, w = generators[name]
        assert x*w - y*z == 1 and exponent in (-1, 1)
        step = (x, y, z, w) if exponent == 1 else (w, -y, -z, x)
        result = product(result, step)
    return result


def between(cycle, start, end, direction=1):
    index = cycle.index(start)
    visits = []
    for distance in range(1, len(cycle) + 1):
        entry = cycle[(index + direction*distance) % len(cycle)]
        if entry == end:
            return visits
        visits.append(entry)
    raise ValueError("missing endpoint")


def arc_names(trefoil):
    start = next(i for i, (label, slot) in enumerate(trefoil)
                 if label in NAMES and slot % 2 == 0)
    names, relations = {}, []
    name = None
    for label, slot in trefoil[start:] + trefoil[:start]:
        if label in NAMES and slot % 2 == 0:
            name = NAMES[label]
        names[label, slot] = name
    for i, (label, slot) in enumerate(trefoil):
        if label in NAMES and slot % 2 == 0:
            over, = (p for p in trefoil if p[0] == label and p[1] % 2)
            relations.append((label, names[trefoil[i-1]], names[over], names[label, slot]))
    return names, sorted(relations)


def run():
    chart = json.loads(FILES["chart"].read_bytes())["spherogram_endpoint"]
    disk = json.loads(FILES["disk"].read_bytes())["full"]
    endpoint = json.loads(FILES["postband"].read_bytes())
    node = [list(map(tuple, comp)) for comp in chart["component_entries_by_live_slot"]]
    old, rim, trefoil, upper = node
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    assert set(p[0] for p in trefoil).isdisjoint(p[0] for p in upper)
    names, relations = arc_names(trefoil)
    spectators = {label: ("m", names[label, slot]) for label, slot in trefoil}
    spectators.update({label: ("gamma_u", "G") for label, _ in upper})
    assert all(signs[l] == 1 for l in NAMES)
    assert relations == [(10, "A", "C", "B"), (16, "C", "B", "A"), (21, "B", "A", "C")]

    def read_path(visits, direction):
        return [(label, slot, *spectators[label], direction*signs[label])
                for label, slot in visits if label in spectators]

    def under(rows):
        return [(letter, e) for _, slot, _, letter, e in rows if slot % 2 == 0]

    def linking(rows):
        totals = [sum(e for _, _, component, _, e in rows if component == name)
                  for name in ("m", "gamma_u")]
        assert all(n % 2 == 0 for n in totals)
        return [n//2 for n in totals]

    segment = read_path(between(old, (11, 0), (4, 3)), 1)
    circles, words = {}, {}
    for direction, key in [(1, "forward"), (-1, "reverse")]:
        collar = between(rim, (4, 0), (11, 1), direction)
        rows = segment + read_path(collar, direction)
        words[key] = under(rows)
        circles[key] = dict(collar=collar, signed_mixed_visits=rows,
                            linking_m_upper=linking(rows), underword=words[key])

    # The spokes run along single projected half-edges, on the disk above m.
    witness = disk["witnesses"][0]
    heights = {tuple(port): h for port, h in witness["heights"]}
    punctures = witness["punctures"]
    stems = {}
    for key, number, end, rim_entry, direction in [
        ("X", 5, (46, 0), (46, 1), -1), ("Y", 6, (3, 0), (3, 3), 1)
    ]:
        hit = punctures[number-1]
        assert hit["component"] == "m" and tuple(hit["edge"][1]) == end
        assert heights[end] == -1 and hit["parameter"] == [1, 2]
        collar = between(rim, (11, 1), rim_entry, direction)
        path_word = under(read_path(collar, direction))
        meridian = [(names[end], 1)]
        stems[key] = dict(collar=collar, rim_word=path_word, puncture=number,
                          based_word=path_word + meridian + inverse(path_word))
    X, Y = stems["X"]["based_word"], stems["Y"]["based_word"]
    W = words["reverse"]
    assert X == [("C", 1)] and Y == [("C", -1), ("A", 1), ("C", 1)]
    push = Y + Y + inverse(X) + inverse(Y)
    # At 21, C = A^-1 B A. Eliminate B by B = A C A^-1.
    expanded = []
    for g, e in W:
        expanded.extend([("A", 1), ("C", e), ("A", -1)] if g == "B" else [(g, e)])
    assert reduce_word(expanded) == reduce_word(Y + X + inverse(Y) + inverse(Y))
    assert reduce_word(expanded + push) == []
    full_rim = between(rim, (11, 1), (11, 1))
    turn = [t for t in under(read_path(full_rim, 1)) if t[0] != "G"]
    assert turn == [("C", -1), ("A", 1)]
    gens = {"A": (1, 1, 0, 1), "B": (1, 0, -1, 1)}
    gens["C"] = matrix([("A", -1), ("B", 1), ("A", 1)], gens)
    for _, incoming, over, outgoing in relations:
        assert matrix([(over, -1), (incoming, 1), (over, 1)], gens) == gens[outgoing]
    w, v = matrix(W, gens), matrix(turn, gens)
    assert product(w, v) != product(v, w)
    assert endpoint["with_belt_crossing_count"] == 128
    assert len(endpoint["material"]) == 21
    assert endpoint["handle_counts"] == [1, 3, 3, 0, 1]
    return dict(baseline="31ec30b9b93e", tasks=["SSR-E03cj", "SSR-E03ck", "SSR-E03cl", "SSR-E03cm"],
                inputs_sha256={k: sha256(p.read_bytes()).hexdigest() for k, p in FILES.items()},
                trefoil_arcs=NAMES, wirtinger_in_over_out=relations,
                circles=circles, turn_at_11_in_trefoil=turn, generators_SL2=gens,
                reverse_matrix=w, turn_matrix=v, WV=product(w, v), VW=product(v, w),
                puncture_stems=stems, endpoint_travel=["Y", "Y", "X^-1", "Y^-1"],
                corrected_reduced_word=reduce_word(expanded + push),
                unchanged_handles=endpoint["handle_counts"])


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))

