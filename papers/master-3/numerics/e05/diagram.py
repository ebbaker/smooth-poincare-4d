#!/usr/bin/env python3
"""Build and check the marked pure-braid diagrams from RETURN_E05."""

from itertools import product
from math import gcd
from pathlib import Path
import sys

REPOSITORY = Path(__file__).resolve().parents[4]
ENGINE = REPOSITORY / "papers/master-2/numerics/claude/program_review_20261203"
sys.path.insert(0, str(ENGINE))
from wirt import Diagram


STRANDS = ("b1", "c1", "c2", "b2", "b3", "c3")
WORDS = {"T21": "123", "T15": "123", "I3": "12323",
         "I5": "123123123", "I5prime": "123"}
CHARGES = {
    "T21": ((1, 2, 3, 1), (2, 3, 3, 2), (3, 1, 2, -1)),
    "T15": ((1, 2, 3, 2), (2, 3, 3, 2), (3, 1, 2, -1)),
    "I": ((1, 2, 3, 1), (2, 3, 5, 2), (3, 1, 2, -1)),
}


def inverse(word):
    return tuple(-x for x in reversed(word))


def cat(*words):
    out = []
    for word in words:
        for x in word:
            if out and out[-1] == -x:
                out.pop()
            else:
                out.append(x)
    return tuple(out)


def power(word, exponent):
    if exponent < 0:
        return power(inverse(word), -exponent)
    return cat(*([word] * exponent))


def commutator(a, b):
    return cat(a, b, inverse(a), inverse(b))


def slope_pairs():
    return [(p, q) for p, q in product(range(7), range(-6, 7))
            if (p or q > 0) and gcd(p, q) == 1]


def make_diagram(word):
    points = [(-1, 0, 1)]
    for edge in word:
        x = STRANDS.index("b" + edge)
        transverse = [(x-.5, 1), (x-.5, 0), (x+.25, -1),
                      (x+.5, 0), (x-.25, 1), (-1, 1)]
        for horizontal, height in transverse:
            points.append((horizontal, len(points), height))
    diagram = Diagram()
    for index, strand in enumerate(STRANDS):
        diagram.add(strand + "_", [(index, -1, 0), (index, len(points)+2, 0)], False)
    diagram.add("L_", points + [(-2, len(points), 1), (-2, -1, 1)], True)
    return diagram.build()


def signed_crossing(crossing):
    a, b = crossing["to"]
    c, d = crossing["tu"]
    return 1 if a*d-b*c > 0 else -1


def make_presentation(case):
    diagram = make_diagram(WORDS[case])
    diagram.relations()
    names = (*STRANDS, "mu")
    current = {i: (i+1,) for i in range(len(names))}
    initial = current.copy()
    longitude = ()
    crossing_table = []
    for crossing in sorted(diagram.crossings, key=lambda cross: cross["over"][1]
                           if cross["over"][0] == 6 else cross["under"][1]):
        over = crossing["over"][0]
        under = crossing["under"][0]
        assert over == 6 or under == 6
        sign = signed_crossing(crossing)
        crossing_table.append((names[over], names[under], sign))
        conjugator = power(current[over], sign)
        if under == 6:
            longitude = cat(longitude, conjugator)
        current[under] = cat(inverse(conjugator), current[under], conjugator)

    mu = initial[6]
    relators = [power(initial[i], 2) for i in range(6)]
    closure = cat(inverse(mu), current[6])
    assert closure == commutator(inverse(mu), inverse(longitude))
    relators.append(closure)
    for incoming, outgoing, order, charge in CHARGES.get(case, CHARGES["I"]):
        def boundary_letter(prefix, edge, end):
            j = STRANDS.index(prefix + str(edge))
            oriented_up = edge != 2
            return (current if oriented_up == end else initial)[j]

        start = (boundary_letter("b", outgoing, False),
                 boundary_letter("c", outgoing, False))
        end = (boundary_letter("b", incoming, True),
               boundary_letter("c", incoming, True))
        d = cat(end[0], start[0])
        f = cat(start[1], start[0])
        relators.append(cat(start[0], start[1], end[1], end[0]))
        relators.append(cat(power(d, order), power(f, -charge)))
    return names, relators, longitude, crossing_table


def meridional_word(longitude):
    result = []
    for letter in longitude:
        label = abs(letter)
        if label == 7:
            continue
        if result and result[-1] == label:
            result.pop()
        else:
            result.append(label)
    return "".join(STRANDS[i-1][-1] for i in result)


def print_input():
    """Format one line per presentation for the compiled enumerator."""
    for case in WORDS:
        _, relators, longitude, _ = make_presentation(case)
        for p, q in slope_pairs():
            # An even longitude coefficient has odd q by primitivity.
            fill = cat(power(longitude, p), power((7,), q))
            print(case, p, q, 7, len(relators)+1)
            for relation in (*relators, fill):
                print(len(relation), *relation)


def canonical(word, involutions):
    result = []
    for letter in word:
        if result and (result[-1] == -letter or
                       abs(letter) in involutions and abs(result[-1]) == abs(letter)):
            result.pop()
        else:
            result.append(abs(letter) if abs(letter) in involutions else letter)
    while len(result) > 1 and (result[0] == -result[-1] or
                               result[0] == result[-1] and result[0] in involutions):
        result = result[1:-1]
    return tuple(result)


def eliminate(relators, chosen, relation):
    index = next(i for i, letter in enumerate(relation) if abs(letter) == chosen)
    assert sum(abs(letter) == chosen for letter in relation) == 1
    replacement = cat(relation[index+1:], relation[:index])
    if relation[index] > 0:
        replacement = inverse(replacement)
    result = []
    for word in relators:
        if word == relation:
            continue
        result.append(cat(*(replacement if letter == chosen else
                            inverse(replacement) if letter == -chosen else
                            (letter,) for letter in word)))
    return result


def reduced_presentation(relators, fill):
    remaining = list(range(1, 8))
    involutions = set(range(1, 7))
    relators = [*relators[6:], fill]
    for chosen, relation_index in ((2, 1), (3, 2)):
        relators = eliminate(relators + [(chosen, chosen)], chosen,
                             relators[relation_index])
        remaining.remove(chosen)
        involutions.remove(chosen)
    if fill == (7,):
        relators = eliminate(relators, 7, (7,))
        remaining.remove(7)
    reductions = sorted({canonical(word, involutions) for word in relators} - {()},
                        key=lambda word: (len(word), word))
    relators = [(i, i) for i in sorted(involutions)] + reductions
    renumber = {letter: i+1 for i, letter in enumerate(remaining)}
    return len(remaining), [tuple(renumber[abs(i)] if i > 0 else -renumber[-i]
                                  for i in word) for word in relators]


def print_reduced_input():
    for case in WORDS:
        _, relators, longitude, _ = make_presentation(case)
        for p, q in slope_pairs():
            fill = cat(power(longitude, p), power((7,), q))
            generators, words = reduced_presentation(relators, fill)
            print(case, p, q, generators, len(words))
            for word in words:
                print(len(word), *word)


def print_diagrams():
    for case in WORDS:
        names, relators, longitude, crossings = make_presentation(case)
        assert meridional_word(longitude) == WORDS[case]
        print(case, "crossings", len(crossings), "exponent sums",
              [sum((i > 0)-(i < 0) for i in longitude if abs(i) == j)
               for j in range(1, 8)])
        print("  crossing table", crossings)
        for label, word in [("lambda", longitude), *
                            [(f"r{i}", rel) for i, rel in enumerate(relators, 1)]]:
            print(" ", label, " ".join(names[abs(i)-1] + ("^-1" if i < 0 else "")
                                        for i in word))


def print_svg():
    print('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1095 690">')
    print('<title>E05 marked braid boxes in front projection</title>')
    print('<rect width="1095" height="690" fill="white"/>')
    colors = ["#333f55"] * 6 + ["#971b37"]
    for panel, word in enumerate(("123", "12323", "123123123")):
        diagram = make_diagram(word)
        origin = 100+365*panel
        height = 540/(6*len(word)+3)

        def point(x, t):
            return f"{origin+43*x:.3f},{620-height*t:.3f}"

        print(f'<text x="{origin-80}" y="30" font-size="19" '
              f'font-family="sans-serif">Braid word {word}</text>')
        for i, component in enumerate(diagram.comps):
            points = component["pts"]
            if component["closed"]:
                points = points + [points[0]]
            data = " ".join(point(x, t) for x, t, _ in points)
            print(f'<polyline points="{data}" fill="none" stroke="{colors[i]}" '
                  'stroke-width="2.2" stroke-linejoin="round"/>')
        for crossing in diagram.crossings:
            component, parameter = crossing["over"]
            points = diagram.comps[component]["pts"]
            segment = int(parameter)
            fraction = parameter-segment
            start = points[segment]
            end = points[(segment+1) % len(points)]
            dx, dt = end[0]-start[0], end[1]-start[1]
            x, t = start[0]+fraction*dx, start[1]+fraction*dt
            length = ((43*dx)**2+(height*dt)**2)**.5
            offset = 4.4/length
            ends = (point(x-offset*dx, t-offset*dt),
                    point(x+offset*dx, t+offset*dt))
            for line_color, width in (("white", 6.8), (colors[component], 2.2)):
                print(f'<polyline points="{" ".join(ends)}" fill="none" '
                      f'stroke="{line_color}" stroke-width="{width}"/>')
        for i, name in enumerate(STRANDS):
            print(f'<text x="{origin+43*i}" y="668" text-anchor="middle" '
                  f'font-size="13" font-family="sans-serif">{name}</text>')
        print(f'<text x="{origin-65}" y="668" fill="{colors[-1]}" '
              'font-size="13" font-family="sans-serif">L</text>')
    print("</svg>")


if __name__ == "__main__":
    if "--svg" in sys.argv:
        print_svg()
    elif "--reduce" in sys.argv:
        print_reduced_input()
    elif "--cosets" in sys.argv:
        print_input()
    else:
        print_diagrams()
