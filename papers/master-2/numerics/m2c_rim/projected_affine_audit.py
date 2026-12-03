"""E40 independent affine counts on the eleven frozen E39 assemblies."""

from collections import defaultdict
from hashlib import sha256
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
PINS = {
    "outgoing_chart.json": "8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57",
    "projected_lift_freeze.json": "4969fd191e35f480ef788ab5bad341bf3b26173b91862f7629e316bc83ab8d18",
    "projected_joint_freeze.json": "fa53c73d1113ee9cb575241d10b4b0cb52f430b8c108d3700e82974297d5eefd",
}
COMPONENTS = ("U0", "U1", "R", "K", "gamma_u", "gamma_l")
R_BOXES = (1518, 1522, 1534, 1614, 1650, 1674, 1710, 1734, 1742, 1786, 1794)
U0_BOXES = (154, 358)


def encode(value):
    return json.dumps(value, separators=(",", ":")).encode()


def read(name):
    data = (HERE / name).read_bytes()
    assert sha256(data).hexdigest() == PINS[name]
    return json.loads(data)


def rotated_chart(parent, switches):
    labels = parent["crossing_labels"]
    assert switches <= set(labels)
    words = tuple(tuple((label, (slot + (label in switches)) % 4) for label, slot in cycle)
                  for cycle in parent["component_entries_by_live_slot"])
    edges, entries = [], defaultdict(list)
    for word in words:
        for (label, slot), following in zip(word, word[1:] + word[:1], strict=True):
            edges.append(tuple(sorted(((label, (slot + 2) % 4), following))))
            entries[label].append(slot)
    edge_number = {dart: i for i, edge in enumerate(sorted(edges)) for dart in edge}
    assert len(edge_number) == 4 * len(labels)
    signs = []
    for label, old_sign in zip(labels, parent["crossing_signs"], strict=True):
        under, over = sorted(entries[label], key=lambda slot: slot % 2)
        assert (under % 2, over % 2) == (0, 1)
        sign = 1 if (over - under) % 4 == 3 else -1
        assert sign == (-old_sign if label in switches else old_sign)
        signs.append(sign)
    return dict(crossing_labels=labels, crossing_signs=signs,
                pd=[[edge_number[label, slot] for slot in range(4)] for label in labels],
                component_entries_by_live_slot=words)


def arc_system(chart, kept):
    visits = dict(zip(COMPONENTS, chart["component_entries_by_live_slot"], strict=True))
    entries = defaultdict(list)
    for name in kept:
        for dart in visits[name]:
            entries[dart[0]].append(dart)
    surviving = {label for label, darts in entries.items() if len(darts) == 2}
    arcs, incoming, outgoing = [], {}, {}
    for name in kept:
        word = visits[name]
        index = {}
        # Each oriented edge starts at a visit, including visits removed by
        # deletion. Join the two adjacent edges at an over or erased visit.
        representative = list(range(len(word)))

        def find(edge):
            while representative[edge] != edge:
                representative[edge] = representative[representative[edge]]
                edge = representative[edge]
            return edge

        for i, (label, slot) in enumerate(word):
            if label not in surviving or slot % 2:
                a, b = sorted((find(i), find((i - 1) % len(word))))
                representative[b] = a
        for i, dart in enumerate(word):
            leader = find(i)
            if leader not in index:
                index[leader] = len(arcs)
                arcs.append((name, *word[leader]))
            outgoing[dart] = index[leader]
        for i, dart in enumerate(word):
            incoming[dart] = outgoing[word[i - 1]]

    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    words = []
    for label in sorted(surviving):
        under, over = sorted(entries[label], key=lambda dart: dart[1] % 2)
        i, o, j = incoming[under], incoming[over], outgoing[under]
        sign = signs[label]
        assert o == outgoing[over] and arcs[i][0] == arcs[j][0]
        words.append((label, ((o, -sign), (i, 1), (o, sign), (j, -1))))
    mark = outgoing[10, 0]
    assert arcs[mark][0] == "K"
    return arcs, words, mark


def affine_row(word, multipliers, prime):
    row, slope = {}, 1
    for arc, sign in word:
        t = multipliers[arc]
        if sign == 1:
            factor, shift = t, 1
        else:
            factor = pow(t, -1, prime)
            shift = -factor
        row[arc] = (row.get(arc, 0) + slope * shift) % prime
        slope = slope * factor % prime
    assert slope == 1
    return {column: value for column, value in row.items() if value}


def affine_value(word, multipliers, values, prime):
    """Act on zero by the original signed word, from right to left."""
    x = 0
    for arc, sign in reversed(word):
        t, b = multipliers[arc], values[arc]
        x = (t * x + b) % prime if sign == 1 else ((x - b) * pow(t, -1, prime)) % prime
    return x


def row_echelon(rows, prime):
    pivots = {}
    for row in rows:
        current = row.copy()
        while current:
            head = min(current)
            coefficient = current[head]
            if head not in pivots:
                inverse = pow(coefficient, -1, prime)
                pivots[head] = {column: value * inverse % prime for column, value in current.items()}
                break
            for column, value in pivots[head].items():
                difference = (current.get(column, 0) - coefficient * value) % prime
                if difference:
                    current[column] = difference
                else:
                    current.pop(column, None)
    return pivots


def solve(chart, kept, prime, character, local=False):
    arcs, words, mark = arc_system(chart, kept)
    if local:
        meridian = len(arcs)
        arcs.append(("U1", "local"))
        words.append(("centralizer", ((mark, 1), (meridian, 1), (mark, -1), (meridian, -1))))
    multipliers = [character[arc[0]] for arc in arcs]
    assert all(0 < t < prime for t in multipliers)
    rows = [affine_row(word, multipliers, prime) for _, word in words]
    if local:
        expected = {mark: (1 - character["U1"]) % prime, meridian: (character["K"] - 1) % prime}
        assert rows[-1] == {column: value for column, value in expected.items() if value}

    pivots = row_echelon(rows, prime)
    descending_pivots = sorted(pivots, reverse=True)
    free = sorted(set(range(len(arcs))) - pivots.keys())
    kernel = []
    for column in free:
        values = [0] * len(arcs)
        values[column] = 1
        for head in descending_pivots:
            values[head] = -sum(value * values[j] for j, value in pivots[head].items()) % prime
        assert [values[j] for j in free] == [int(j == column) for j in free]
        assert all(sum(value * values[j] for j, value in row.items()) % prime == 0 for row in rows)
        assert all(affine_value(word, multipliers, values, prime) == 0 for _, word in words)
        kernel.append(dict(free_arc=arcs[column], coefficients="".join(map(str, values))))
    return dict(generators=len(arcs), relations=len(words), rank=len(pivots), nullity=len(free),
                assignments=prime ** len(free), marked_K_arc=arcs[mark],
                arc_order_sha256=sha256(encode(arcs)).hexdigest(),
                original_words_sha256=sha256(encode(words)).hexdigest(), kernel_basis=kernel)


def test(chart, prime, character):
    kept = tuple(character)
    actual = solve(chart, kept, prime, character)
    model = solve(chart, tuple(name for name in kept if name != "U1"), prime, character, local=True)
    return dict(prime=prime, character=character, outgoing=actual, local_meridian=model,
                separates=actual["assignments"] != model["assignments"])


def main():
    parent = read("outgoing_chart.json")
    single = read("projected_lift_freeze.json")
    joint = read("projected_joint_freeze.json")
    assert joint["E31_file_sha256"] == single["E31_file_sha256"] == PINS["outgoing_chart.json"]
    assert joint["family_file_sha256"] == PINS["projected_lift_freeze.json"]
    assert sha256(encode(rotated_chart(parent["full_chart"], set()))).hexdigest() == parent["full_chart_sha256"]
    boxes = {name: {row["labels"][0]: row["labels"] for row in single[name]} for name in ("R", "U0")}
    first_whisker = {label for key in U0_BOXES for label in boxes["U0"][key]}
    r_tests = []
    for key in R_BOXES:
        switches = first_whisker | set(boxes["R"][key])
        assert len(switches) == 12
        chart = rotated_chart(parent["full_chart"], switches)
        chart_sha256 = sha256(encode(chart)).hexdigest()
        if key == R_BOXES[0]:
            assert switches == set(joint["selected_labels"])
            assert chart_sha256 == joint["full_chart_sha256"] == sha256(encode(joint["full_chart"])).hexdigest()
            selected = chart
        r_tests.append(dict(R_box=key, U0_boxes=U0_BOXES, chart_sha256=chart_sha256,
                            **test(chart, 7, {"U1": 2, "R": 4, "K": 2})))
    u0_test = test(selected, 5, {"U0": 2, "U1": 2, "K": 4})
    joint_test = test(selected, 3, {"U0": 2, "U1": 2, "R": 1, "K": 2})

    def counts(trial):
        return (trial["outgoing"]["assignments"], trial["local_meridian"]["assignments"])

    assert counts(r_tests[0]) == (49, 7) and counts(u0_test) == (5, 25)
    print(encode(dict(task="SP4-M2C E40", inputs_sha256=PINS, selected_chart_sha256=joint["full_chart_sha256"],
                      R_tests=r_tests, U0_test_on_selected=u0_test, joint_control=joint_test)).decode())


if __name__ == "__main__":
    main()
