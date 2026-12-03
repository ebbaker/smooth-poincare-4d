"""E34 exact Goeritz determinants from the frozen crossing rotations."""

from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
from heapq import heapify, heappop, heappush
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
ESD = HERE.parents[2] / "investigations-2" / "09_embedded_surface_disproof" / "numerics"
PINS = {
    HERE / "outgoing_chart.json": "8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57",
    ESD / "e145_positive_pair.json": "cda9656ee20a2c2e4e4508e3e7359357bfe54e1ee3ec767a423b201b206d1bbf",
}
COMPONENTS = ("U0", "U1", "R", "K", "gamma_u", "gamma_l")
PRIMES = (3, 13, 37)


def read(path):
    data = path.read_bytes()
    assert sha256(data).hexdigest() == PINS[path]
    return json.loads(data)


def cycles(chart, names):
    result = dict(zip(names, [tuple(map(tuple, cycle))
                              for cycle in chart["component_entries_by_live_slot"]], strict=True))
    visits = set(dart for cycle in result.values() for dart in cycle)
    assert sum(map(len, result.values())) == len(visits) == 2 * len(chart["crossing_labels"])
    for label, sign in zip(chart["crossing_labels"], chart["crossing_signs"], strict=True):
        incoming = [slot for slot in range(4) if (label, slot) in visits]
        assert len(incoming) == 2 and {slot % 2 for slot in incoming} == {0, 1}
        assert sign == (1 if (0 in incoming) != (1 in incoming) else -1)
    return result


def rotate(dart, quarter_turns):
    return dart[0], (dart[1] + quarter_turns) % 4


def regions(words, names):
    counts = Counter(label for name in names for label, _ in words[name])
    keep = sorted(label for label, count in counts.items() if count == 2)
    if not keep:
        assert len(names) == 1
        return keep, {}, {0: 0, 1: 1}
    labels = set(keep)
    twins = {}
    for name in names:
        kept_cycle = [dart for dart in words[name] if dart[0] in labels]
        assert kept_cycle, name
        for incoming, following in zip(kept_cycle, kept_cycle[1:] + kept_cycle[:1]):
            outgoing = rotate(incoming, 2)
            assert outgoing not in twins and following not in twins
            twins[outgoing], twins[following] = following, outgoing
    assert set(twins) == {(label, slot) for label in keep for slot in range(4)}
    face_of = {}
    face_count = 0
    for dart in sorted(twins):
        if dart in face_of:
            continue
        corner = dart
        while corner not in face_of:
            face_of[corner] = face_count
            corner = twins[rotate(corner, 1)]
        assert corner == dart
        face_count += 1
    assert face_count == len(keep) + 2
    neighbor_regions = defaultdict(set)
    for corner, face in face_of.items():
        neighbor = face_of[rotate(corner, -1)]
        assert face != neighbor
        neighbor_regions[face].add(neighbor)
        neighbor_regions[neighbor].add(face)
    color = {0: 0}
    queue = [0]
    for face in queue:
        for neighbor in sorted(neighbor_regions[face]):
            if neighbor not in color:
                color[neighbor] = 1 - color[face]
                queue.append(neighbor)
            assert color[neighbor] != color[face]
    assert len(color) == face_count
    return keep, face_of, color


def goeritz(labels, face_of, colors, selected):
    faces = sorted(face for face, color in colors.items() if color == selected)
    index = {face: i for i, face in enumerate(faces)}
    rows = [Counter() for _ in faces]
    incidences = []
    for label in labels:
        sectors = [face_of[label, slot] for slot in range(4)]
        parity = 0 if colors[sectors[0]] == selected else 1
        opposite = parity + 2
        assert colors[sectors[opposite]] == selected
        i, j = index[sectors[parity]], index[sectors[opposite]]
        sign = 1 if parity == 0 else -1
        incidences.append((label, faces[i], faces[j], sign))
        if i != j:
            rows[i][i] += sign
            rows[j][j] += sign
            rows[i][j] -= sign
            rows[j][i] -= sign
    assert all(sum(row.values()) == 0 for row in rows)
    assert all(rows[j][i] == value for i, row in enumerate(rows) for j, value in row.items())
    reduced = [{j - 1: b for j, b in sorted(row.items()) if j > 0 and b} for row in rows[1:]]
    return len(faces), reduced, sha256(json.dumps(incidences, separators=(",", ":")).encode()).hexdigest()


def eliminate(matrix, prime=None):
    normalize = (lambda value: value) if prime is None else (lambda value: value % prime)
    rows = [{j: normalize(x) for j, x in row.items() if normalize(x)} for row in matrix]
    columns = defaultdict(set)
    for i, row in enumerate(rows):
        for j in row:
            columns[j].add(i)
    heap = [(len(row), i) for i, row in enumerate(rows) if row]
    heapify(heap)
    rank, determinant = 0, 1
    while heap:
        size, i = heappop(heap)
        row = rows[i]
        if not size or len(row) != size:
            continue
        j = min(row, key=lambda j: (len(columns[j]), abs(row[j]) != 1, j))
        pivot = row[j]
        determinant = normalize(determinant * pivot)
        rank += 1
        if prime is not None:
            inverse = pow(pivot, -1, prime)
        for target in sorted(columns[j] - {i}):
            affected = rows[target]
            entry = affected.pop(j)
            ratio = Fraction(entry, pivot) if prime is None else entry * inverse % prime
            for k, coefficient in row.items():
                if k == j:
                    continue
                value = normalize(affected.get(k, 0) - ratio * coefficient)
                if value:
                    affected[k] = value
                    columns[k].add(target)
                else:
                    affected.pop(k, None)
                    columns[k].discard(target)
            if affected:
                heappush(heap, (len(affected), target))
        for k in row:
            columns[k].remove(i)
        del columns[j]
        rows[i] = {}
    if rank < len(matrix):
        return rank, 0
    if prime is None:
        assert int(determinant) == determinant
        determinant = abs(int(determinant))
    return rank, determinant


def compare(words, names):
    labels, corners, colors = regions(words, names)
    result = dict(components=names, crossings=len(labels), faces=len(colors), checkerboards=[])
    for color in (0, 1):
        face_count, matrix, incidence_digest = goeritz(labels, corners, colors, color)
        rational_rank, absolute_det = eliminate(matrix)
        nullities = {prime: len(matrix) - eliminate(matrix, prime)[0] for prime in PRIMES}
        assert all((nullity == 0) == (absolute_det % prime != 0) for prime, nullity in nullities.items())
        result["checkerboards"].append(dict(color=color, regions=face_count, reduced_rank=rational_rank,
                                             absolute_determinant=absolute_det, nullities=nullities,
                                             sparse_matrix=matrix, signed_incidence_sha256=incidence_digest))
    primary, dual = result["checkerboards"]
    assert primary["nullities"] == dual["nullities"]
    assert primary["absolute_determinant"] == dual["absolute_determinant"]
    result["absolute_determinant"] = primary["absolute_determinant"]
    result["nullities"] = primary["nullities"]
    return result


def main():
    outgoing = read(HERE / "outgoing_chart.json")
    assert tuple(outgoing["ordered_components"]) == ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
    words = cycles(outgoing["full_chart"], COMPONENTS)
    pair = read(ESD / "e145_positive_pair.json")
    original = cycles(pair["initial"], ("U1", "K"))
    endpoint = cycles(pair["endpoint"], ("U1", "K"))
    control = [compare(original, names) for names in (("U1", "K"), ("K",))]
    control += [compare(endpoint, names) for names in (("U1", "K"), ("K",))]
    hopf_words = {"U1": ((1, 0), (2, 3)), "K": ((1, 3), (2, 0))}
    hopf = compare(hopf_words, ("U1", "K"))
    unknot = compare(hopf_words, ("K",))
    assert hopf["absolute_determinant"] == 2 * unknot["absolute_determinant"] == 2
    comparisons = []
    for spectators in ((), ("U0",), ("R",), ("U0", "R")):
        drilled = compare(words, ("U1", *spectators, "K"))
        deleted = compare(words, (*spectators, "K"))
        hopf_model_det = 2 * deleted["absolute_determinant"]
        comparisons.append(dict(spectators=spectators, drilled=drilled, deleted=deleted,
                                hopf_meridian_model_determinant=hopf_model_det))
    receipt = dict(task="SP4-M2C E34", inputs_sha256={path.name: pin for path, pin in PINS.items()},
                   primes=PRIMES, archived_E145_controls=control, Hopf_controls=[hopf, unknot],
                   outgoing_comparisons=comparisons)
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
