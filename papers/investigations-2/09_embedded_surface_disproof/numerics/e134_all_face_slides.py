"""Enumerate the original signed cofacial bands and test their unit-dot deletions."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, product
import json

from e127_slide_replay import (
    DIGEST, DOTS, display, edge_pairs, face_count, pack, retain, rotate_to,
    shift, signs, source,
)

FRAMED = ("m", "gamma_u", "gamma_l")
COLORS = DOTS + ("slide",)


def clockwise_faces(mates):
    unseen = set(mates)
    while unseen:
        dart = start = min(unseen)
        face = []
        while True:
            unseen.remove(dart)
            face.append(dart)
            dart = shift(mates[dart], -1)
            if dart == start:
                break
        yield tuple(face)


def pick_coordinate(data, dart, mates):
    pair = (dart, mates[dart])
    occupied = set()
    for site in data["material"]:
        edge = site.get("edge", site.get("edge_from_old_germ"))
        if edge:
            entry_pair = pack(edge)
            if entry_pair == pair or entry_pair[::-1] == pair:
                t = Fraction(*site.get("fraction_from_first_dart", site.get("fraction")))
                occupied.add(t if entry_pair == pair else 1-t)
    t = next(q for q in (Fraction(1, 2), Fraction(1, 3), Fraction(2, 3), Fraction(1, 4))
             if q not in occupied)
    return t.numerator, t.denominator


def combined_words(cycles, first, first_port, second, second_port, mates):
    first_in = first_port in cycles[first]
    second_in = second_port in cycles[second]
    factor = 1 if first_in == second_in else -1
    first_word = cycles[first]
    second_word = (cycles[second] if factor > 0
                   else tuple(d ^ 2 for d in reversed(cycles[second])))
    assert (first_port in first_word) == (second_port in second_word) == first_in
    first_head = first_port if first_in else mates[first_port]
    second_head = second_port if first_in else mates[second_port]
    first_word = rotate_to(first_word, first_head)
    second_word = rotate_to(second_word, second_head)
    assert first_word[-1] ^ 2 == mates[first_head]
    assert second_word[-1] ^ 2 == mates[second_head]
    quartet = retain({**{n: cycles[n] for n in DOTS}, "slide": first_word + second_word}, COLORS)
    return factor, quartet


def dot_linking(w, crossing_signs):
    labels = {d // 4 for d in w["slide"]}
    result = []
    for name in DOTS:
        mixed = labels & {d // 4 for d in w[name]}
        total = sum(crossing_signs[j] for j in mixed)
        assert total % 2 == 0
        result.append(total // 2)
    return tuple(result)


def diagram_rows(words, crossing_signs):
    owners, over, incoming = {}, {}, {}
    for n, w in words.items():
        start = next((d // 4 for d in reversed(w) if not d % 2), -1-COLORS.index(n))
        if start < 0:
            owners[start] = n
        arc = start
        for d in w:
            j = d // 4
            if d % 2:
                over[j] = arc
            else:
                incoming[j] = arc
                owners[j] = n
                arc = j
    assert over.keys() == incoming.keys()
    return owners, [(j, incoming[j], over[j], crossing_signs[j]) for j in sorted(over)]


def rank_rows(columns, prime):
    pivots = {}
    for vector in columns:
        while vector:
            pivot = min(vector)
            coefficient = vector[pivot]
            if pivot not in pivots:
                inverse = pow(coefficient, -1, prime)
                pivots[pivot] = {j: a*inverse % prime for j, a in vector.items()}
                break
            for j, a in pivots[pivot].items():
                value = (vector.get(j, 0) - coefficient*a) % prime
                if value:
                    vector[j] = value
                else:
                    vector.pop(j, None)
    return len(pivots)


def h1(diagram, char, prime, extension=None):
    owners, relations = diagram
    values = {j: char[n] for j, n in owners.items()}
    columns = []
    for j, a, o, sign in relations:
        x, y = values[a], values[o]
        coefficient = pow(y, -sign, prime)
        # Expand the signed prefix sums of o^-s a o^s j^-1.
        terms = [(a, coefficient), (j, -1),
                 (o, coefficient*(x-1) if sign == 1 else 1-x)]
        vector = {}
        for i, value in terms:
            vector[i] = (vector.get(i, 0) + value) % prime
        columns.append({i: value for i, value in vector.items() if value})
    if extension:
        deleted_dot, target = extension
        generator = max(values) + 1
        values[generator] = char[deleted_dot]
        columns.append({i: entry % prime for i, entry in
                        ((generator, 1-values[target]), (target, values[generator]-1))
                        if entry % prime})
    assert all(sum(a*(values[i]-1) for i, a in column.items()) % prime == 0 for column in columns)
    rank_d1 = int(any(t != 1 for t in values.values()))
    rank_d2 = rank_rows(columns, prime)
    return len(values), rank_d1, rank_d2, len(values)-rank_d1-rank_d2


def compare(quartet, crossing_signs, dot):
    source = diagram_rows(quartet, crossing_signs)
    base_words = retain(quartet, tuple(n for n in COLORS if n != dot))
    base = diagram_rows(base_words, crossing_signs)
    target = min(j for j, owner in base[0].items() if owner == "slide")
    for p in (3, 5, 7):
        for values in product(range(1, p), repeat=4):
            char = dict(zip(COLORS, values, strict=True))
            actual = h1(source, char, p)
            control = h1(base, char, p, (dot, target))
            if actual[-1] != control[-1]:
                return {"prime": p, "values": values, "actual": actual, "control": control,
                        "target_arc": target}
    return {"finite_scan": "equal over F3, F5, F7"}


def main():
    data, cycles = source()
    mates = edge_pairs(cycles)
    owners = {dart: n for n, word in cycles.items() for d in word for dart in (d, d ^ 2)}
    faces = list(clockwise_faces(mates))
    assert len(faces) == 130
    rows = []
    for first, second in combinations(FRAMED, 2):
        for face in faces:
            for a, b in product((d for d in face if owners[d] == first),
                                (d for d in face if owners[d] == second)):
                factor, quartet = combined_words(cycles, first, a, second, b, mates)
                signed = signs(quartet)
                assert face_count(quartet) == len(signed) + 2
                lk = dot_linking(quartet, signed)
                tests = {n: compare(quartet, signed, n) for n, ell in zip(DOTS, lk) if abs(ell) == 1}
                rows.append({
                    "pair": [first, second],
                    "face": display(face),
                    "ports": display((a, b)),
                    "fractions": [pick_coordinate(data, d, mates) for d in (a, b)],
                    "sign": factor, "dot_linking": lk,
                    "tests": tests,
                })
    cases = Counter((tuple(row["pair"]), row["sign"]) for row in rows)
    fields = Counter(test.get("prime") for row in rows for test in row["tests"].values())
    targets = Counter(dot for row in rows for dot in row["tests"])
    print(json.dumps({
        "chart_sha256": DIGEST,
        "cases_by_pair_and_sign": [(*pair, sign, count) for (pair, sign), count in sorted(cases.items())],
        "targets": targets,
        "fields": {str(p): count for p, count in fields.items()},
        "rows": rows,
    }, separators=(",", ":")))


if __name__ == "__main__":
    main()
