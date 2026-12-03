"""E28 joint saddle Wirtinger presentation and exact S4 witness search."""

from collections import Counter, defaultdict, deque
from hashlib import sha256
from itertools import permutations, product
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
ESD = HERE.parents[2] / "investigations-2" / "09_embedded_surface_disproof"
RAW = ESD / "02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json"
PINS = {
    RAW: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    ESD / "numerics/e139_survivor_replay.json": "a0abb3425b4fa77eac47984c4b8237ccca4784e2bec238562eb0fe39fa82055f",
    ESD / "numerics/e142_trefoil_gate.json": "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027",
    ESD / "numerics/e146_positive_spectators.json": "7dd5068b0aef69c027767067a7d963d32a05513ed9bc24fe83076bb0ef6ffd0e",
    HERE / "exact_band.json": "8a1701c59370eafb9a15e9c3dbafd1a808c344c4548dd504aaf85ccf96049590",
}
RETAINED = (0, 2, 3, 5)  # U0, R, m, lower
MARKS = {"m": (3, (51, 3)), "l": (5, (140, 0)), "gate": (3, (112, 3)),
         "a": (0, (29, 0)), "q": (2, (4, 0)), "K10": (3, (10, 0))}
POINTS = (1, 2, 3, 4)
PERMS = tuple(permutations(POINTS))
INDEX = {permutation: i for i, permutation in enumerate(PERMS)}
MULTIPLY = tuple(tuple(INDEX[tuple(p[j - 1] for j in q)] for q in PERMS) for p in PERMS)
INVERSES = tuple(row.index(0) for row in MULTIPLY)


def input_json(path):
    data = path.read_bytes()
    assert sha256(data).hexdigest() == PINS[path], path
    return json.loads(data)


def inverse(word):
    return tuple(-letter for letter in reversed(word))


def reduce_word(word):
    result = []
    for letter in word:
        if result and result[-1] == -letter:
            result.pop()
        else:
            result.append(letter)
    return tuple(result)


def substitute(word, images):
    return reduce_word(x for letter in word
                       for x in (images[letter] if letter > 0 else inverse(images[-letter])))


def read(chart, keep):
    words = tuple(tuple(map(tuple, word)) for word in chart["component_entries_by_live_slot"])
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    observed = defaultdict(list)
    for component, word in enumerate(words):
        for dart in word:
            observed[dart[0]].append((component, dart[1]))
    assert set(observed) == set(signs)
    for label, visits in observed.items():
        assert sorted(slot % 2 for _, slot in visits) == [0, 1]
        incoming = {slot for _, slot in visits}
        assert signs[label] == (1 if (0 in incoming) != (1 in incoming) else -1)

    rows = {label for label, visits in observed.items() if all(c in keep for c, _ in visits)}
    owners, before, after, overs, unders = {}, {}, {}, {}, {}
    for component in keep:
        word = words[component]
        retained_unders = [label for label, slot in word if slot % 2 == 0 and label in rows]
        arc = retained_unders[-1] if retained_unders else 900 + component
        owners[arc] = component
        for label, slot in word:
            before[component, (label, slot)] = arc
            if slot % 2:
                overs[label] = arc
            elif label in rows:
                unders[label] = arc
                arc = label
                owners[arc] = component
            after[component, (label, slot)] = arc
    relators = {label: (-signs[label] * overs[label], unders[label], signs[label] * overs[label], -label)
                for label in sorted(rows)}
    u1_word = words[1]
    start = u1_word.index((17, 0)) + 1
    visits = [(label, signs[label] * overs[label])
              for label, slot in u1_word[start:] + u1_word[:start]
              if slot % 2 == 0 and label in overs]
    return {
        "relators": relators, "owners": owners, "before": before, "after": after,
        "observed": observed, "U1_visits": visits, "U1_word": tuple(letter for _, letter in visits),
        "marks": {name: after[mark] for name, mark in MARKS.items() if mark in after},
    }


def evaluate(word, colors):
    result = 0
    for letter in word:
        value = colors[abs(letter)]
        result = MULTIPLY[result][value if letter > 0 else INVERSES[value]]
    return result


def cycle_type(value):
    permutation = PERMS[value]
    unseen = set(POINTS)
    cycle_lengths = []
    while unseen:
        point = min(unseen)
        length = 0
        while point in unseen:
            unseen.remove(point)
            length += 1
            point = permutation[point - 1]
        cycle_lengths.append(length)
    return tuple(sorted(cycle_lengths, reverse=True))


CLASSES = {kind: tuple(i for i in range(len(PERMS)) if cycle_type(i) == kind)
           for kind in ((2, 2), (4,), (3, 1), (2, 1, 1), (1, 1, 1, 1))}


def lifted_band(band_source, marks):
    images = {1: (), 2: (marks.get("a"),) if "a" in marks else (),
              3: (marks.get("q"),) if "q" in marks else ()}
    lifted = [(substitute(factor["whisker"], images), substitute((factor["meridian"],), images))
              for factor in band_source["optimal"]["factors"]]
    product_word = reduce_word(x for whisker, meridian in lifted for x in whisker + meridian + inverse(whisker))
    assert product_word == substitute(band_source["adjusted_basing"], images)
    forward = product_word + (marks["gate"],)
    reverse = inverse(forward)
    relation = reverse + (marks["m"],) + forward + (-marks["l"],)
    return {"factors": lifted, "band_before_gate": product_word, "forward": forward, "reverse": reverse,
            "saddle_relator": relation}


def outgoing_dart(presentation, var):
    owner = presentation["owners"][var]
    return owner, next((var, slot) for c, slot in presentation["observed"][var] if c == owner and slot % 2 == 0)


def fill_colors(source, target, colors):
    output = {}
    for var, owner in source["owners"].items():
        if owner not in target["owners"].values():
            output[var] = 0
        else:
            output[var] = colors[target["after"][outgoing_dart(source, var)]]
    assert all(evaluate(word, output) == 0 for word in source["relators"].values())
    return output


def calibrate(raw, positive, positive_rim, old_receipt, old_copy):
    marks = raw["marks"]
    gate, foot_m, foot_l = marks["gate"], marks["m"], marks["l"]
    base_saddle = (-gate, foot_m, gate, -foot_l)
    copy_back = {value: int(key) for key, value in old_copy.items()}
    comparison = {c: (copy_back.get(c, c),) for c in positive["owners"]}
    comparison.update({146: (foot_l,), 147: (foot_m,), 148: (foot_l, gate, -foot_l), 149: (gate,)})
    assert set(comparison) == set(positive["owners"])
    for label, relator in positive["relators"].items():
        reduced = substitute(relator, comparison)
        if label not in (146, 147, 148, 149):
            assert reduced == raw["relators"][copy_back.get(label, label)]
    assert tuple(substitute(positive["relators"][c], comparison) for c in (146, 147, 148, 149)) == (
        base_saddle, (gate, foot_l, -gate, -foot_m), (), ())
    assert substitute(positive["U1_word"], comparison) == reduce_word(raw["U1_word"])

    old_colors = {int(label): INDEX[tuple(p)] for label, p in old_receipt["meridian_images"].items()}
    assert {int(label): tuple(row) for label, row in old_receipt["relators"].items()} == positive_rim["relators"]
    full_colors = fill_colors(positive, positive_rim, old_colors)
    forward_copy = {int(key): value for key, value in old_copy.items()}
    raw_colors = {label: full_colors[forward_copy.get(label, label)] for label in raw["owners"]}
    assert all(evaluate(relator, raw_colors) == 0 for relator in raw["relators"].values())
    assert evaluate(base_saddle, raw_colors) == 0
    assert evaluate(raw["U1_word"], raw_colors) == 0 and PERMS[raw_colors[marks["K10"]]] == (2, 1, 4, 3)
    return {"positive_to_raw_words": comparison, "raw_parent_saddle_relator": base_saddle,
            "verified_E146_raw_images": {label: PERMS[value] for label, value in raw_colors.items()},
            "positive_parent_U1": PERMS[0], "positive_parent_K10": PERMS[raw_colors[marks["K10"]]]}


def make_table(word, domains, forced_last=None, definition=None):
    variables = tuple(sorted(set(map(abs, word))))
    if forced_last is None:
        rows = product(*(domains[var] for var in variables))
        options = (row for row in rows if evaluate(word, dict(zip(variables, row, strict=True))) == 0)
    else:
        remaining = [var for var in variables if var != forced_last]
        def assigned_rows():
            for values in product(*(domains[var] for var in remaining)):
                colors = dict(zip(remaining, values, strict=True))
                value = evaluate(definition, colors)
                if value in domains[forced_last]:
                    colors[forced_last] = value
                    yield tuple(colors[var] for var in variables)
        options = assigned_rows()
    return variables, tuple(tuple(1 << value for value in row) for row in options)


def values(mask):
    while mask:
        low = mask & -mask
        yield low.bit_length() - 1
        mask ^= low


def propagate(tables, adjacent, masks, initial):
    waiting = deque(initial)
    queued = set(initial)
    while waiting:
        index = waiting.popleft()
        queued.remove(index)
        variables, rows = tables[index]
        current = tuple(masks[var] for var in variables)
        allows = [0] * len(variables)
        for row in rows:
            if all(bit & allowed for bit, allowed in zip(row, current)):
                for j, bit in enumerate(row):
                    allows[j] |= bit
        if not allows[0]:
            return False
        for var, allowed in zip(variables, allows):
            if masks[var] != allowed:
                masks[var] = allowed
                for neighbor in adjacent[var]:
                    if neighbor != index and neighbor not in queued:
                        waiting.append(neighbor)
                        queued.add(neighbor)
    return True


def assignments(tables, adjacent, masks, initial):
    if not propagate(tables, adjacent, masks, initial):
        return
    unresolved = [var for var, mask in masks.items() if mask.bit_count() > 1]
    if not unresolved:
        yield {var: mask.bit_length() - 1 for var, mask in masks.items()}
        return
    var = min(unresolved, key=lambda v: (masks[v].bit_count(), -len(adjacent[v]), v))
    for value in values(masks[var]):
        child = masks | {var: 1 << value}
        yield from assignments(tables, adjacent, child, adjacent[var])


def search(raw, lifted):
    marks = raw["marks"]
    relation = lifted["saddle_relator"]
    cases = []
    for m_type, a_type, q_type in product(CLASSES, repeat=3):
        kind = {0: a_type, 2: q_type, 3: m_type, 5: m_type}
        domains = {var: CLASSES[kind[owner]] for var, owner in sorted(raw["owners"].items())}
        # Every simultaneous conjugacy orbit has a representative with this fixed m-foot image.
        domains[marks["m"]] = (min(domains[marks["m"]]),)
        raw_tables = [make_table(word, domains) for word in raw["relators"].values()]
        saddle_table = make_table(relation, domains, marks["l"], relation[:-1])
        tables = raw_tables + [saddle_table]
        adjacent = defaultdict(list)
        for index, (variables, _) in enumerate(tables):
            for var in variables:
                adjacent[var].append(index)
        masks = {var: sum(1 << value for value in domain) for var, domain in domains.items()}
        case = {"types_m_U0_R": (m_type, a_type, q_type), "quotient_colorings_seen": 0,
                "equal_marked_images": 0, "completed": True}
        cases.append(case)
        for coloring in assignments(tables, adjacent, masks, range(len(tables))):
            assert all(evaluate(word, coloring) == 0 for word in raw["relators"].values())
            assert evaluate(relation, coloring) == 0
            case["quotient_colorings_seen"] += 1
            loop, meridian = evaluate(raw["U1_word"], coloring), coloring[marks["K10"]]
            case["equal_marked_images"] += loop == meridian
            if cycle_type(loop) != cycle_type(meridian):
                case["completed"] = False
                return cases, coloring
    return cases, None


def main():
    raw_chart = input_json(RAW)["chart_in_raw_slots_and_inherited_printed_arrows"]
    positive_chart = next(t["full_chart"] for t in input_json(ESD / "numerics/e142_trefoil_gate.json")["turns"]
                          if t["core_turn"] == 1)
    old = input_json(ESD / "numerics/e146_positive_spectators.json")["positive_with_R"]
    copy_map = input_json(ESD / "numerics/e139_survivor_replay.json")["full_lower_copy_map"]
    band = input_json(HERE / "exact_band.json")
    raw = read(raw_chart, RETAINED)
    assert raw["marks"] == {"m": 87, "l": 138, "gate": 120, "a": 57, "q": 4, "K10": 10}
    assert len(raw["relators"]) == 62
    lifted = lifted_band(band, raw["marks"])
    assert lifted["band_before_gate"] == (4, 57, -4, -4)
    calibration = calibrate(raw, read(positive_chart, (0, 2, 3)), read(positive_chart, (2, 3)), old, copy_map)

    projections = {}
    for label, kept in (("U0", (0, 3, 5)), ("R", (2, 3, 5))):
        row = read(raw_chart, kept)
        projected = lifted_band(band, row["marks"])
        projections[label] = {"marks": row["marks"], "U1_word": reduce_word(row["U1_word"]), **projected}
    assert projections["U0"]["marks"] == {"m": 87, "l": 138, "gate": 16, "a": 57, "K10": 10}
    assert projections["U0"]["forward"] == (57, 16)
    assert projections["R"]["marks"] == {"m": 114, "l": 905, "gate": 120, "q": 86, "K10": 10}
    assert projections["R"]["forward"] == (-86, 120)

    cases, coloring = search(raw, lifted)
    report = {"task": "SP4-M2C E28", "pins": {p.name: value for p, value in PINS.items()},
              "raw_relators": raw["relators"], "raw_generator_components": raw["owners"],
              "raw_marks": raw["marks"], "U1_visits": raw["U1_visits"],
              "U1_word": reduce_word(raw["U1_word"]), "control": calibration,
              "trial": lifted, "single_spectator_projections": projections, "searched_cases": cases,
              "type_cases": len(cases),
              "quotient_colorings_seen": sum(case["quotient_colorings_seen"] for case in cases),
              "equal_marked_images": sum(case["equal_marked_images"] for case in cases),
              "exhausted": coloring is None}
    if coloring is not None:
        full = read(raw_chart, range(6))
        full_colors = fill_colors(full, raw, coloring)
        loop, meridian = evaluate(raw["U1_word"], coloring), coloring[raw["marks"]["K10"]]
        assert evaluate(full["U1_word"], full_colors) == loop
        assert cycle_type(loop) != cycle_type(meridian) == cycle_type(coloring[raw["marks"]["m"]])
        report["witness"] = {
            "raw_colors": {label: PERMS[value] for label, value in sorted(coloring.items())},
            "full_128_colors": {label: PERMS[value] for label, value in sorted(full_colors.items())},
            "raw_relator_products": {label: PERMS[evaluate(word, coloring)] for label, word in raw["relators"].items()},
            "full_128_relator_products": {label: PERMS[evaluate(word, full_colors)]
                                          for label, word in full["relators"].items()},
            "U1": PERMS[loop], "U1_type": cycle_type(loop), "K10": PERMS[meridian],
            "K10_type": cycle_type(meridian), "a": PERMS[coloring[raw["marks"]["a"]]],
            "q": PERMS[coloring[raw["marks"]["q"]]],
            "forward_image": PERMS[evaluate(lifted["forward"], coloring)],
            "m_foot": PERMS[coloring[raw["marks"]["m"]]], "lower_foot": PERMS[coloring[raw["marks"]["l"]]],
            "saddle_product": PERMS[evaluate(lifted["saddle_relator"], coloring)],
        }
    print(json.dumps(report, separators=(",", ":")))


if __name__ == "__main__":
    main()
