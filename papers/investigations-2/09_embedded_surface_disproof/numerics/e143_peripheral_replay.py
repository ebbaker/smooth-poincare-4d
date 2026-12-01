"""Independent signed trefoil-axis reconstruction and filled U1 replay."""

from collections import Counter
from hashlib import sha256
from itertools import permutations, product
from pathlib import Path
import json

from e111_joint_replay import check_chart, pin, words_from
from e132_portal_replay import canonical_chart, owner_linking


HERE = Path(__file__).resolve().parent
SOURCE_SHA256 = "a0abb3425b4fa77eac47984c4b8237ccca4784e2bec238562eb0fe39fa82055f"
E142_SHA256 = "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027"
ORDER = ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
AXIS = ((112, 1), (135, 0))
SOURCE_RAILS = (((51, 1), (144, 1)), ((143, 2), (70, 0)))
FACE = ((51, 1), (144, 0), (135, 0), (112, 0), (116, 1), (87, 1))
GATE_LABELS = (146, 147, 148, 149)
BASE = (17, 0)
OLD_MERIDIANS = (10, 16, 21)
IDENTITY = (1, 2, 3, 4)
CONTROL = {10: (2, 3, 4, 1), 16: (3, 4, 2, 1), 21: (2, 4, 1, 3)}


def insert(word, departure_visit, visits):
    seam = word.index(departure_visit) + 1
    return word[:seam] + tuple(visits) + word[seam:]


def wind(words, signs, winding):
    # Along the printed m axis x increases from the m approach to the lower
    # approach. The approach lies at y < 0. The oriented forward rail has
    # width displacement +epsilon and the return rail has -epsilon.
    axis, forward, returning = [], [], []
    new_signs = {}
    for footprint in (0, 1):
        # The derivative of the core's y coordinate has sign + then - for
        # either winding. The first footprint has z sign -winding.
        dy = 1 - 2 * footprint
        axis_over = winding * dy == 1
        first_label = GATE_LABELS[2 * footprint]
        # When y increases the +epsilon rail reaches y+epsilon=0 first.
        for offset, direction in enumerate((dy, -dy)):
            label = first_label + offset
            # Printed axes are x right, y up, z toward the overpasses.
            # Crossing sign is the sign of det(over tangent, under tangent).
            sign = dy * direction if axis_over else -dy * direction
            axis_slot = int(axis_over)
            rail_slot = 1 - axis_slot + 2 * (sign == 1)
            axis.append((label, axis_slot))
            (forward if direction == 1 else returning).append((label, rail_slot))
            new_signs[label] = sign

    returning.reverse()
    slide = insert(words[3], (112, 3), axis)
    slide = insert(slide, (51, 3), forward)
    slide = insert(slide, (143, 0), returning)
    changed = (*words[:3], slide, *words[4:])
    changed_signs = signs | new_signs
    _, faces = check_chart(changed, changed_signs)
    assert len(changed_signs) == 136 and len(faces) == 138
    assert new_signs[next(c for c, slot in forward if slot % 2 == 0)] == winding
    assert tuple(tuple(d for d in w if d[0] not in new_signs) for w in changed) == words
    assert owner_linking(changed, changed_signs) == owner_linking(words, signs)

    return changed, changed_signs, {
        "turn": winding,
        "axis_entries_in_printed_order": axis,
        "forward_rail_entries": forward,
        "return_rail_entries": returning,
        "new_signs_in_axis_order": [new_signs[c] for c in GATE_LABELS],
        "faces": len(faces),
    }


def free_reduce(word):
    result = []
    for letter in word:
        if result and result[-1] == -letter:
            result.pop()
        else:
            result.append(letter)
    return result


def inverse(word):
    return [-c for c in reversed(word)]


def read_filled(words, signs):
    knot = words[3]
    multiplicities = Counter(c for c, _ in knot)
    self_crossings = {c for c, count in multiplicities.items() if count == 2}
    assert self_crossings == set(OLD_MERIDIANS + GATE_LABELS)
    underpasses = [c for c, slot in knot if slot % 2 == 0 and c in self_crossings]
    incoming = dict(zip(underpasses, underpasses[-1:] + underpasses[:-1], strict=True))
    current = underpasses[-1]
    over = {}
    for c, slot in knot:
        if slot % 2:
            over[c] = current
        elif c in self_crossings:
            current = c
    relations = {
        c: [-signs[c] * over[c], incoming[c], signs[c] * over[c]]
        for c in sorted(self_crossings)
    }

    dot = words[1]
    start = dot.index(BASE) + 1
    visits = [[c, over[c], signs[c]] for c, slot in dot[start:] + dot[:start]
              if slot % 2 == 0 and c in over]
    assert len(visits) == 21 and sum(s for _, _, s in visits) == 1
    longitude = [o * sign for _, o, sign in visits]
    return relations, visits, longitude


def substitute(word, replacements):
    expanded = []
    for c in word:
        image = replacements.get(abs(c), [abs(c)])
        expanded.extend(image if c > 0 else inverse(image))
    return free_reduce(expanded)


def eliminate(relations, winding):
    if winding == 1:
        replacements = {146: relations[146]}
        for c in (147, 148, 149):
            replacements[c] = substitute(relations[c], replacements)
        assert replacements[147] == [10] and replacements[149] == [16]
    else:
        # The 148 and 149 equations give x148 = x10 by substitution.
        replacements = {146: relations[146], 148: substitute(relations[148], {149: relations[149]})}
        for c in (147, 149):
            replacements[c] = substitute(relations[c], replacements)
        assert replacements[148] == [10] and replacements[147] == [16]

    assert all(substitute(relations[c], replacements) == replacements[c] for c in GATE_LABELS)
    retained = {c: substitute(relations[c], replacements) for c in OLD_MERIDIANS}
    assert retained == {10: [-21, 16, 21], 16: [-10, 21, 10], 21: [-16, 10, 16]}
    return replacements, retained


def permutation_value(word, coloring):
    value = IDENTITY
    for c in word:
        p = coloring[abs(c)]
        if c < 0:
            p = tuple(p.index(i) + 1 for i in IDENTITY)
        value = tuple(value[i - 1] for i in p)
    return value


def cycle_type(p):
    unused = set(IDENTITY)
    sizes = []
    while unused:
        next_value = min(unused)
        count = 0
        while next_value in unused:
            unused.remove(next_value)
            next_value = p[next_value - 1]
            count += 1
        sizes.append(count)
    return tuple(sorted(sizes))


def color_assay(relations, replacements, retained, longitude):
    four_cycles = [p for p in permutations(IDENTITY) if cycle_type(p) == (4,)]
    counts = Counter()
    control = None
    for colors in product(four_cycles, repeat=len(OLD_MERIDIANS)):
        initial = dict(zip(OLD_MERIDIANS, colors, strict=True))
        if any(initial[c] != permutation_value(rhs, initial) for c, rhs in retained.items()):
            continue
        coloring = initial | {c: permutation_value(rhs, initial) for c, rhs in replacements.items()}
        assert all(coloring[c] == permutation_value(rhs, coloring) for c, rhs in relations.items())
        assert all(cycle_type(coloring[c]) == (4,) for c in coloring)
        image = permutation_value(longitude, coloring)
        counts[cycle_type(image)] += 1
        if initial == CONTROL:
            control = {"meridians": coloring, "longitude": image, "cycle_type": cycle_type(image)}
    assert control is not None
    return control, [[kind, count] for kind, count in sorted(counts.items())]


def compare_e142(charts, linkings, writhes):
    paired = pin(HERE / "e142_trefoil_gate.json", E142_SHA256)
    assert paired["source_sha256"] == SOURCE_SHA256
    assert tuple(paired["ordered_components"]) == ORDER
    assert words_from((paired["oriented_axis"], paired["forward_rail"], paired["return_rail"])) == (
        AXIS, *SOURCE_RAILS
    )
    by_turn = {e["core_turn"]: e for e in paired["turns"]}
    matches = {}
    for chart in charts:
        turn = chart["turn"]
        other = by_turn[turn]
        assert other["coordinate_angle_turn"] == -turn
        assert other["faces"] == chart["faces"]
        assert other["linking"] == linkings and other["self_writhe"] == writhes
        assert chart["new_signs_in_axis_order"] == other["gate_crossing_signs"]
        for own, their in (("axis_entries_in_printed_order", "axis_visits"),
                           ("forward_rail_entries", "forward_rail_visits"),
                           ("return_rail_entries", "return_rail_visits")):
            assert tuple(chart[own]) == tuple(map(tuple, other[their]))
        encoded = json.dumps(chart["full_chart"], separators=(",", ":")).encode()
        assert json.loads(encoded) == other["full_chart"]
        digest = sha256(encoded).hexdigest()
        assert digest == other["full_chart_sha256"]
        matches[turn] = digest
    return {"receipt_sha256": E142_SHA256, "rotation_map": "identity",
            "matching_full_chart_sha256_by_turn": matches}


def main():
    source = pin(HERE / "e139_survivor_replay.json", SOURCE_SHA256)["full_slide"]
    words = words_from(source["component_entries_by_live_slot"])
    signs = dict(zip(source["crossing_labels"], source["crossing_signs"], strict=True))
    mates, faces = check_chart(words, signs)
    assert canonical_chart(words, signs)["pd"] == source["pd"]
    assert all(mates[a] == b for a, b in (AXIS, *SOURCE_RAILS))
    assert FACE in faces and AXIS[1] in FACE and AXIS[0] not in FACE
    linkings, writhes = owner_linking(words, signs)
    assert linkings[3][:3] == [0, 1, 0] and writhes[3] == 3

    # Freeze both charts geometrically before reading either peripheral word.
    examples = [wind(words, signs, winding) for winding in (1, -1)]
    charts = []
    for changed, new_signs, record in examples:
        winding = record["turn"]
        chart = canonical_chart(changed, new_signs)
        relations, visits, word = read_filled(changed, new_signs)
        replacements, retained = eliminate(relations, winding)
        reduced = free_reduce(word)
        substituted = substitute(reduced, replacements)
        assert reduced == ([146, -21, 10] if winding == 1 else [149, -21, 10])
        if winding == 1:
            assert substituted == retained[21] + [-21, 10]
            assert free_reduce([21, -21, 10]) == [10]
        control, counts = color_assay(relations, replacements, retained, word)
        assert control["cycle_type"] == ((4,) if winding == 1 else (1, 1, 2))
        charts.append(record | {
            "full_chart": chart,
            "filled_self_crossing_relations_rhs": relations,
            "U1_underpasses_label_arc_sign": visits,
            "literal_U1_word": word,
            "reduced_U1_word": reduced,
            "eliminated_labels": replacements,
            "retained_relations_rhs": retained,
            "substituted_U1_word": substituted,
            "exact_U1_meridian": 10 if winding == 1 else None,
            "E139_coloring_extension": control,
            "four_cycle_U1_image_type_counts": counts,
        })
    print(json.dumps({
        "source_sha256": SOURCE_SHA256,
        "input_commit": "131bcb3f06e1",
        "component_order": ORDER,
        "axis_in_printed_direction": AXIS,
        "source_rail_edges": SOURCE_RAILS,
        "source_approach_face": FACE,
        "U1_high_base_just_after": BASE,
        "linkings": linkings,
        "writhes": writhes,
        "examples": charts,
        "E142_comparison": compare_e142(charts, linkings, writhes),
    }, separators=(",", ":")))


if __name__ == "__main__":
    main()
