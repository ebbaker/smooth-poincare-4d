"""Replay the capped opposite dot, drilled single turn and local meridian control."""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
from itertools import combinations, product
import json
from pathlib import Path


BASE = Path(__file__).resolve().parents[1]
SOURCES = {
    "row1_move4_face_replay/receipt.json":
        "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    "row1_cap2_upper_disk/receipt.json":
        "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
}


def interval(cycle, start, stop, direction=1):
    i, j = cycle.index(start), cycle.index(stop)
    count = direction * (j - i) % len(cycle)
    assert count > 0
    return [cycle[(i + direction*k) % len(cycle)] for k in range(1, count)]


def insert(cycle, updates):
    result = []
    for visit in cycle:
        before, after = updates.get(visit, ((), ()))
        result.extend((*before, visit, *after))
    return result


def normal_cycles(cycles, signs):
    count = Counter(j for cycle in cycles.values() for j, _ in cycle)
    assert set(count.values()) <= {1, 2}
    return {
        name: [(j, 0 if not slot % 2 else 3 if signs[j] > 0 else 1)
               for j, slot in cycle if count[j] == 2]
        for name, cycle in cycles.items()
    }


def rotation(cycles):
    twins = {}
    for cycle in cycles.values():
        for (j, s), target in zip(cycle, cycle[1:] + cycle[:1]):
            source = (j, (s+2) % 4)
            assert source not in twins and target not in twins
            twins[source], twins[target] = target, source
    remaining = set(twins)
    face_count = 0
    while remaining:
        start = dart = min(remaining)
        face_count += 1
        while True:
            remaining.remove(dart)
            j, s = twins[dart]
            dart = (j, (s+1) % 4)
            if dart == start:
                break
    crossings = len(twins) // 4
    assert face_count == crossings + 2
    return [crossings, face_count]


def wirtinger(cycles, signs):
    above, incoming, after = {}, {}, {}
    for name, cycle in cycles.items():
        current = next(j for j, slot in reversed(cycle) if not slot % 2)
        for j, slot in cycle:
            if slot % 2:
                above[j] = (current, name)
            else:
                incoming[j] = (current, name)
                current = j
            after[j] = (current, name)
    assert set(incoming) == set(above)
    return {j: (incoming[j], above[j], signs[j]) for j in sorted(incoming)}, after


def linking(cycles, signs):
    links = {}
    for a, b in combinations(cycles, 2):
        mixed = {j for j, _ in cycles[a]} & {j for j, _ in cycles[b]}
        total = sum(signs[j] for j in mixed)
        assert total % 2 == 0
        links[a+b] = total // 2
    return links


def fox_matrix(relations, values):
    indices = {label: i for i, label in enumerate(relations)}
    matrix = []
    for label, ((under, u_comp), (over, o_comp), sign) in relations.items():
        u, o = values[u_comp], values[o_comp]
        row = [0] * len(relations)
        if sign > 0:
            row[indices[over]] += u-1
            row[indices[under]] += 1
            row[indices[label]] -= o
        else:
            row[indices[over]] += 1-u
            row[indices[under]] += o
            row[indices[label]] -= 1
        matrix.append(row)
    return matrix


def modular_nullity(matrix, prime):
    rows = [[v % prime for v in row] for row in matrix]
    rank = 0
    for col in range(len(rows)):
        pivot = next((i for i in range(rank, len(rows)) if rows[i][col]), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        inv = pow(rows[rank][col], -1, prime)
        rows[rank] = [(v*inv) % prime for v in rows[rank]]
        for i in range(rank+1, len(rows)):
            coefficient = rows[i][col]
            if coefficient:
                rows[i] = [(a-coefficient*b) % prime for a, b in zip(rows[i], rows[rank])]
        rank += 1
    return len(rows) - rank


def determinant(matrix):
    rows = [[Fraction(v) for v in row] for row in matrix]
    result = Fraction(1)
    for col in range(len(rows)):
        pivot = next((i for i in range(col, len(rows)) if rows[i][col]), None)
        if pivot is None:
            return 0
        if pivot != col:
            rows[col], rows[pivot] = rows[pivot], rows[col]
            result = -result
        divisor = rows[col][col]
        result *= divisor
        rows[col] = [a/divisor for a in rows[col]]
        for i in range(col+1, len(rows)):
            scale = rows[i][col]
            if scale:
                rows[i] = [a-scale*b for a, b in zip(rows[i], rows[col])]
    assert result.denominator == 1
    return abs(result.numerator)


def reduce_word(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == -letter:
            reduced.pop()
        else:
            reduced.append(letter)
    return reduced


def based_meridian(word, relations, anchor):
    def row(label):
        under, over, sign = relations[label]
        return under[0], over[0], sign

    assert row(9) == (22,101,1)
    assert row(26) == (101,22,1)
    assert row(101) == (102,26,-1)
    assert row(102) == (60,22,1)
    assert row(46) == (9,anchor,-1)
    reduced = reduce_word(word)
    assert reduced == [-anchor,-46,48,anchor,60,22,-26]
    # Solve 102 for 60, then 101 for 102.
    tail = reduce_word([22,-26,101,26,-22,22,-26])
    assert tail == [22,-26,101]
    # Substitute the 26 relation, then recognize the relation for 9.
    assert reduce_word([22,-22,-101,22,101]) == [-101,22,101]
    # The last two meridians [anchor,9] equal [46,anchor].
    assert reduce_word([anchor,9,-anchor,anchor]) == [anchor,9]
    return [-anchor,-46,48,46,anchor]


def run():
    sources = {}
    for path, expected in SOURCES.items():
        blob = (BASE / path).read_bytes()
        assert sha256(blob).hexdigest() == expected
        sources[path] = json.loads(blob)
    chart, disk = sources.values()
    chart = chart["spherogram_endpoint"]
    disk = disk["full"]
    old, rim, trefoil, _ = [list(map(tuple, x)) for x in chart["component_entries_by_live_slot"]]
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    dot = interval(old, (33, 0), (39, 3))
    alpha = interval(old, (6, 0), (13, 0))
    reverse = interval(rim, (4, 0), (11, 1), -1)
    cap_rim = interval(rim, (43, 3), (11, 1), -1)[:11]
    assert [j for j, _ in cap_rim] == [44,25,0,22,2,1,12,48,34,47,33]
    assert len(dot) == 15 and len(alpha) == 8
    punctures = disk["witnesses"][0]["punctures"]
    assert [punctures[i]["edge"] for i in (0,3,5)] == [
        [[40,0],[39,3]], [[33,0],[6,3]], [[20,3],[3,0]],
    ]
    quad = [[44,2],[43,3],[40,1],[39,3]]
    assert quad in disk["lobes"][0]["faces"] and disk["lobes"][0]["normal"] == -1
    interior = {(tuple(a), tuple(b)) for a, b, _, normal in disk["edges"] if normal == 1}
    cap_contacts = [(22,0,True),(2,1,False),(1,3,True),(12,0,True),
                    (48,0,True),(34,0,False),(47,0,False)]
    updates = {}
    for j, slot, before in cap_contacts:
        v = (j, slot)
        assert any((b if before else a) == v for a, b in interior)
        updates[v] = ([(j+100, slot)], []) if before else ([], [(j+100, slot)])
        signs[j+100] = -signs[j]
    signs.update({60:1, 61:-1, 160:-1, 161:1, 162:1, 203:1, 301:1, 302:1})
    cap = [(60,0),(61,1),(122,1),(102,0),(101,0),(112,1),(148,1),(134,1),(147,1)]
    dot = insert(dot, updates) + cap
    trefoil = insert(trefoil, updates)
    rim = insert(rim, {(0,0): ([(61,0)],[]), (0,1): ([(60,1)],[])})
    base = {"C": dot, "R": rim, "m": trefoil}

    for j in (1,2,12,20,22,34,35,47,48):
        signs[j+200] = -signs[j]
    k = [(11,0),(18,0),(5,1),(17,0),(29,1),(8,1),(4,1),(220,0),
         (203,0),(235,1),(160,1),(161,0),(162,0),(222,1),(202,0),
         (201,0),(212,1),(248,1),(234,1),(247,1)]
    trial = {
        "C": insert(dot, {(1,3): ([(201,1)],[]), (35,0): ([],[(235,0)]),
                          (61,1): ([],[(162,1)])}),
        "R": insert(rim, {(0,0): ([],[(160,0)]), (0,1): ([],[(161,1)])}),
        "m": insert(trefoil, {
            (2,1): ([],[(202,1)]), (22,0): ([(222,0)],[]),
            (12,0): ([(212,0)],[]), (48,0): ([(248,0)],[]),
            (34,0): ([],[(234,0)]), (47,0): ([],[(247,0)]),
            (20,3): ([],[(220,1)]), (3,0): ([(203,1)],[]),
        }),
        "K": k,
    }
    control = {**base, "m": insert(trefoil, {(17,3): ([],[(301,1),(302,0)])}),
               "K": [(301,0),(302,1)]}
    diagrams = {name: normal_cycles(cycles, signs)
                for name, cycles in (("base",base),("trial",trial),("control",control))}
    rotations = {name: rotation(cycles) for name, cycles in diagrams.items()}
    assert list(rotations.values()) == [[31,33],[51,53],[33,35]]
    links = linking(diagrams["trial"], signs)
    assert links == linking(diagrams["control"], signs) and links["mK"] == 1

    # Read K in the complement before drilling its tube. Ignore intersections
    # where it is over, but keep each overpass on the three spectator cycles.
    relations, _ = wirtinger(diagrams["base"], signs)
    owners = {j: name for name, cyc in base.items() for j,s in cyc if s % 2}
    before_drilling = {}
    for name, cycle in base.items():
        generator = next(j for j,s in reversed(cycle) if not s % 2 and j in relations)
        for j,s in cycle:
            if s % 2:
                before_drilling[j] = generator
            elif j in relations:
                generator = j
    original_over = {11:11,18:18,17:17,220:20,161:0,162:61,202:2,201:1}
    word = [signs[j]*(relations[3][0][0] if j == 203
                      else before_drilling[original_over[j]])
            for j,s in k if not s % 2]
    assert owners[61] == "C"
    assert word == [-20,-46,48,-12,12,20,60,22,-26]
    undrilled_conjugate = based_meridian(word, relations, 20)

    full_relations = [wirtinger(diagrams[name], signs)[0] for name in ("trial","control")]
    longitude = [(full_relations[0][j][1][0], signs[j]) for j,s in k if not s % 2]
    assert full_relations[0][17][1] == (48, "m")
    assert {j for j,s in diagrams["trial"]["K"] if s % 2}.isdisjoint(
        j for j,s in diagrams["trial"]["K"] if not s % 2
    )
    longitude_word = [label*sign for label,sign in longitude]
    assert longitude_word == [-4,-46,48,-8,8,4,60,22,-26]
    drilled_conjugate = based_meridian(longitude_word, full_relations[0], 4)
    differences = {}
    for prime in (3, 5, 7):
        count = 0
        for parameters in product(range(1, prime), repeat=4):
            values = dict(zip(trial, parameters, strict=True))
            dims = [modular_nullity(fox_matrix(r, values), prime) for r in full_relations]
            count += int(dims[0] != dims[1])
        assert count == 0
        differences[prime] = {"assignments": (prime-1)**4, "nullity_differences": count}
    determinants = {}
    for keep in ("mK","RmK","CmK","CRmK"):
        values = dict.fromkeys(keep, -1)
        result = []
        for raw in (trial, control):
            cycles = normal_cycles({name: raw[name] for name in keep}, signs)
            matrix = fox_matrix(wirtinger(cycles, signs)[0], values)
            result.append(determinant([row[:-1] for row in matrix[:-1]]))
        assert result[0] == result[1]
        determinants[keep] = result
    assert determinants == {"mK":[6,6],"RmK":[16,16],"CmK":[20,20],"CRmK":[32,32]}
    used = {j for diagram in diagrams.values() for cycle in diagram.values() for j,_ in cycle}
    return {
        "packet": "SSR-E03db", "baseline": "6945e9e9c890", "source_sha256": SOURCES,
        "old_positive_arc": interval(old,(33,0),(39,3)), "old_negative_arc": alpha,
        "reverse_rim": reverse, "cap_reverse_rim": cap_rim, "cap_contacts": cap_contacts,
        "diagram_component_cycles": diagrams, "signs": {j: signs[j] for j in sorted(used)},
        "crossings_and_faces": rotations, "linking": links,
        "undrilled_relations": relations, "undrilled_word": word,
        "undrilled_based_meridian": undrilled_conjugate,
        "preferred_longitude_generator_and_power": longitude,
        "drilled_based_meridian": drilled_conjugate,
        "trial_relations": full_relations[0],
        "abelian_character_fox_checks": differences,
        "integer_fox_cofactors_trial_and_control": determinants,
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
