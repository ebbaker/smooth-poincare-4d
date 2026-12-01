"""Exact reflection coloring comparison for ±1 filling on the E133 survivor."""

from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
E133 = "e133_all_face_pairs.json"
PARSER = "e117_full_replay.py"
FROZEN = {
    E133: "a3e32fe34c0125979c1b6639a5b8c619552d298a3a777ca20c107f1911deac92",
    PARSER: "ccef2659bcb6927fb7be883348995589da5d21e5a78494bfd53d632f36d91f2f",
}


def select(words):
    totals = Counter(c for word in words for c, _ in word)
    return tuple(tuple((c, s) for c, s in word if totals[c] == 2) for word in words)


def physical_pair():
    for file, digest in FROZEN.items():
        assert sha256((HERE / file).read_bytes()).hexdigest() == digest
    source = runpy.run_path(str(HERE / PARSER))
    raw = source["read"](source["CHART"])
    chart = raw["chart_in_raw_slots_and_inherited_printed_arrows"]
    diagram = source["Diagram"](chart["component_entries_by_live_slot"])
    assert diagram.signs == dict(zip(chart["crossing_labels"], chart["crossing_signs"]))
    assert len(diagram.mates) == 512
    ports = (51, 1), (140, 2)
    row, = [r for r in json.loads((HERE / E133).read_bytes())
            if tuple(map(tuple, r["ports"])) == ports]
    face = source["exact_face"](diagram, tuple(map(tuple, row["face"])))
    assert [diagram.owners[d] for d in ports] == ["m", "gamma_l"]
    assert row["orientation"] == 1 and row["component_pair"] == [3, 5]
    assert (ports[0] in diagram.entries) == (ports[1] in diagram.entries)
    cut_words = []
    for port, word in zip(ports, (diagram.words[3], diagram.words[5])):
        arrival = port if port in word else diagram.mates[port]
        i = word.index(arrival)
        cut_words.append(word[i:] + word[:i])
    new_curve = cut_words[0] + cut_words[1]
    quartet = select(diagram.words[:3] + (new_curve,))
    owners = {c: set() for w in quartet for c, _ in w}
    for i, w in enumerate(quartet):
        for c, _ in w:
            owners[c].add(i)
    entries = {d for w in quartet for d in w}
    signs = {c: 1 if ((c, 0) in entries) != ((c, 1) in entries) else -1 for c in owners}
    signed = [sum(s for c, s in signs.items() if owners[c] == {i, 3}) // 2 for i in range(3)]
    assert signed == row["signed_incidence"] == [0, 1, 0]
    assert len(signs) == 102
    axis, slide = select((quartet[1], quartet[3]))
    assert len({c for c, _ in axis}) == len(axis)
    reduced_slide, = select((slide,))
    return (axis, slide), reduced_slide, face, signed, source["FROZEN"][source["CHART"]]


def wirtinger(words):
    incoming, over, component = {}, {}, {}
    for i, cycle in enumerate(words):
        earlier = next(c for c, slot in reversed(cycle) if slot % 2 == 0)
        for c, slot in cycle:
            if slot % 2 == 1:
                over[c] = earlier
            else:
                incoming[c] = earlier
                previously_present = c in component
                assert not previously_present
                component[c] = i
                earlier = c
    arcs = tuple(sorted(incoming))
    assert set(arcs) == over.keys()
    used = {d for cycle in words for d in cycle}
    sign = {c: 1 if ((c, 0) in used) != ((c, 1) in used) else -1 for c in arcs}
    relations = [((over[c], -sign[c]), (incoming[c], 1), (over[c], sign[c]), (c, -1))
                 for c in arcs]
    return arcs, relations, over, sign, component


def opposite(word):
    return tuple((arc, -exponent) for arc, exponent in reversed(word))


def freely_reduce(word):
    reduced = []
    for arc, exponent in word:
        if reduced and reduced[-1] == (arc, -exponent):
            reduced.pop()
        else:
            reduced.append((arc, exponent))
    return tuple(reduced)


def reflection_row(word, arcs):
    # Both powers of a reflection have the same translation coefficient.
    # Compose in word order so contributions have alternating signs.
    assert len(word) % 2 == 0
    coefficients = Counter()
    for i, (arc, _) in enumerate(word):
        coefficients[arc] += (-1) ** i
    row = [coefficients[arc] for arc in arcs]
    assert sum(row) == 0
    return row


def integral_elimination(rows):
    # Unimodular Euclidean row operations triangularize the relation lattice.
    matrix = [list(row[:-1]) for row in rows]
    pivots = []
    for column in range(len(matrix[0])):
        i = len(pivots)
        j = next(k for k in range(i, len(matrix)) if matrix[k][column])
        matrix[i], matrix[j] = matrix[j], matrix[i]
        for k in range(i + 1, len(matrix)):
            while matrix[k][column]:
                quotient = matrix[i][column] // matrix[k][column]
                matrix[i] = [a - quotient * b for a, b in zip(matrix[i], matrix[k])]
                matrix[i], matrix[k] = matrix[k], matrix[i]
        pivots.append(abs(matrix[i][column]))
    assert all(not any(row) for row in matrix[len(pivots):])
    return pivots


def field_rank(rows, modulus):
    matrix = [[entry % modulus for entry in row] for row in rows]
    rank = 0
    for col in range(len(matrix[0])):
        j = next((j for j in range(rank, len(matrix)) if matrix[j][col]), None)
        if j is None:
            continue
        matrix[rank], matrix[j] = matrix[j], matrix[rank]
        scale = pow(matrix[rank][col], -1, modulus)
        matrix[rank] = [x * scale % modulus for x in matrix[rank]]
        for i in range(rank + 1, len(matrix)):
            factor = matrix[i][col]
            matrix[i] = [(x - factor * y) % modulus for x, y in zip(matrix[i], matrix[rank])]
        rank += 1
    return rank


def coloring_data(arcs, relators):
    rows = [reflection_row(w, arcs) for w in relators]
    pivots = integral_elimination(rows)
    determinant = 1
    for p in pivots:
        determinant *= p
    fields = {}
    for p in (3, 11):
        rank = field_rank(rows, p)
        fields[str(p)] = {"rank": rank, "reflected_meridian_homomorphisms": p ** (len(arcs) - rank)}
    return {"arcs": arcs, "integer_index": determinant, "lattice_pivots": pivots,
            "finite_fields": fields, "reflection_relation_rows": rows}


def audit():
    (axis, slide), pure, face, incidence, raw_sha = physical_pair()
    arcs, relators, over, sign, component = wirtinger((axis, slide))
    assert len(arcs) == 37
    start = axis.index((17, 0))
    under = tuple(c for c, s in axis[start + 1:] + axis[:start + 1] if s % 2 == 0)
    assert all(component[over[c]] == 1 for c in under)
    raw_longitude = tuple((over[c], sign[c]) for c in under)
    assert sum(exponent for _, exponent in raw_longitude) == 1
    longitude = freely_reduce(raw_longitude)
    assert longitude == ((56, 1), (123, -1), (10, 1))
    slope_words = {
        "plus": ((17, 1),) + longitude,
        "minus": ((17, 1),) + opposite(longitude),
    }
    pure_arcs, pure_relators, _, _, _ = wirtinger((pure,))
    assert len(pure_arcs) == 3
    original = coloring_data(pure_arcs, pure_relators)
    filling = {name: coloring_data(arcs, relators + [word]) for name, word in slope_words.items()}
    example, *_ = [colors for colors in product(range(3), repeat=len(pure_arcs))
                   if len(set(colors)) > 1 and all(sum(a * b for a, b in zip(row, colors)) % 3 == 0
                                                  for row in original["reflection_relation_rows"])]
    assert original["integer_index"] == 3
    assert original["finite_fields"]["3"]["reflected_meridian_homomorphisms"] == 9
    for result in filling.values():
        assert result["integer_index"] == 11
        assert result["finite_fields"]["3"]["reflected_meridian_homomorphisms"] == 3
        assert result["finite_fields"]["11"]["reflected_meridian_homomorphisms"] == 121
    return {"task": "E136", "date": "2026-12-01", "baseline": "726be8d23549",
            "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
            "actual_serving_model_and_effort": "unavailable", "input_sha256": FROZEN,
            "raw_chart_sha256": raw_sha, "cofacial_support": face, "quartet_dot_incidence": incidence,
            "axis_and_slide_oriented_cycles": [axis, slide], "slide_alone_cycle": pure,
            "axis_longitude_basing_arc": 17, "axis_longitude_raw": raw_longitude,
            "axis_longitude_reduced": longitude, "slope_relators": slope_words,
            "original_slide": original, "original_nonconstant_F3_example": example,
            "unit_fills": filling}


if __name__ == "__main__":
    print(json.dumps(audit(), separators=(",", ":")))
