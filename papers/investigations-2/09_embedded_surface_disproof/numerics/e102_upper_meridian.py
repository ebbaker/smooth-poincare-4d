"""Replay the signed #75 E102 group splitting and upper-meridian phase."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
from runpy import run_path

BRANCH = Path(__file__).resolve().parents[1]
SOURCE = BRANCH / "02_standard_sphere_recognition/numerics/codex"
CHART = SOURCE / "row1_lower_strip/receipt.json"
MOVES = SOURCE / "row1_move3_search/search.py"
DIGEST = "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"
MOVE_DIGEST = "271706d4a23455759b84ee9d0766addd78b32debf25deb28245e8f1803e07249"


def chart_data():
    assert sha256(CHART.read_bytes()).hexdigest() == DIGEST
    document = json.loads(CHART.read_bytes())
    raw = document["chart_in_raw_slots_and_inherited_printed_arrows"]
    names = document["ordered_components"]
    cycles = dict(zip(names, raw["component_entries_by_live_slot"], strict=True))
    signs = dict(zip(raw["crossing_labels"], raw["crossing_signs"], strict=True))
    owners = {tuple(dart): name for name, cycle in cycles.items() for dart in cycle}
    assert len(signs) == 128 and len(owners) == 256
    assert all(sign == (1 if ((j, 0) in owners) != ((j, 1) in owners) else -1)
               for j, sign in signs.items())
    return raw, names, cycles, signs


def retain_cycles(cycles, names):
    counts = Counter(j for name in names for j, _ in cycles[name])
    return {name: [(j, slot) for j, slot in cycles[name] if counts[j] == 2]
            for name in names}


def relations(cycles, signs):
    incoming, over, owners = {}, {}, {}
    for name, cycle in cycles.items():
        current = next(j for j, slot in reversed(cycle) if slot % 2 == 0)
        for j, slot in cycle:
            if slot % 2:
                over[j] = current
            else:
                incoming[j], owners[j] = current, name
                current = j
    assert incoming.keys() == over.keys() == owners.keys()
    return {j: (incoming[j], over[j], signs[j]) for j in sorted(incoming)}, owners


def multiply(*words):
    """Normal form of a product in <A,D> * <B,C> with commuting factors."""
    result = []
    for word in words:
        for factor, i, j in word:
            if result and result[-1][0] == factor:
                _, left_i, left_j = result.pop()
                i, j = i + left_i, j + left_j
            if i or j:
                result.append((factor, i, j))
    return tuple(result)


def inverse(word):
    return tuple((factor, -i, -j) for factor, i, j in reversed(word))


def propagate(presentation):
    arcs = {97: ((0, 1, 0),), 140: ((0, 0, 1),),
            72: ((1, 1, 0),), 61: ((1, 0, 1),)}
    propagation = []
    while len(arcs) < len(presentation):
        known_before = len(arcs)
        for outgoing, (incoming, over, sign) in presentation.items():
            if over not in arcs or (outgoing in arcs) == (incoming in arcs):
                continue
            before, after = (incoming, outgoing) if incoming in arcs else (outgoing, incoming)
            conjugator = inverse(arcs[over]) if (sign == 1) == (after == outgoing) else arcs[over]
            arcs[after] = multiply(conjugator, arcs[before], inverse(conjugator))
            propagation.append((outgoing, after))
        assert len(arcs) > known_before
    for outgoing, (incoming, over, sign) in presentation.items():
        conjugator = inverse(arcs[over]) if sign == 1 else arcs[over]
        assert arcs[outgoing] == multiply(conjugator, arcs[incoming], inverse(conjugator))
    return propagation, dict(sorted(arcs.items()))


def hopf_reduction(raw, names):
    assert sha256(MOVES.read_bytes()).hexdigest() == MOVE_DIGEST
    moves = run_path(str(MOVES))
    twins, arrows = moves["initial"](raw)
    rim = names.index("U2") + 1
    upper = names.index("gamma_u") + 1
    retained = {rim, upper}
    kept = {dart for dart in twins
            if {abs(arrows[dart & ~3]), abs(arrows[(dart & ~3) + 1])} <= retained}
    reduced = {}
    for dart in kept:
        end = twins[dart]
        while end not in kept:
            end = twins[end ^ 2]
        reduced[dart] = end
    arrows = {dart: arrows[dart] for dart in reduced}
    faces = (((41, 1), (61, 0)), ((43, 1), (62, 0)),
             ((42, 0), (72, 1)), ((44, 1), (121, 0)))
    for pair in faces:
        face = tuple(4 * j + slot for j, slot in pair)
        assert face in moves["walk_faces"](reduced)
        assert (face[0] - face[1]) % 2 == 1
        assert sum(moves["crossing_sign"](arrows, d & ~3) for d in face) == 0
        reduced, arrows = moves["delete_two"](reduced, arrows, face)
        assert all(reduced[end] == dart and arrows[end] == -arrows[dart]
                   for dart, end in reduced.items())
    assert sorted(dart // 4 for dart in reduced if dart % 4 == 0) == [71, 122]
    assert all(moves["crossing_sign"](arrows, dart) == -1 for dart in reduced if dart % 4 == 0)
    assert all({abs(arrows[dart]), abs(arrows[dart ^ 1])} == retained for dart in reduced)
    return faces, [(divmod(dart, 4), divmod(other, 4)) for dart, other in sorted(reduced.items())]


def phase(cycles, signs):
    names = ("U1", "U2")
    passes = {j: name for name in names for j, slot in cycles[name] if slot % 2}
    upper = cycles["gamma_u"]
    anchor = next(index for index, (_, slot) in enumerate(upper) if slot % 2 == 0)
    assert upper[anchor][0] == 39
    assert next(j for j, slot in cycles["U2"] if slot % 2 == 0) == 2
    level = 0
    trace, sums = [], Counter()
    for j, slot in upper[anchor + 1:] + upper[:anchor + 1]:
        if slot % 2 or j not in passes:
            continue
        name = passes[j]
        trace.append((j, name, signs[j], level))
        if name == "U1":
            level += signs[j]
        else:
            sums[-level] += signs[j]
    assert level == 0 and len(trace) == 13
    assert {j: value for j, value in sums.items() if value} == {0: -1}
    return trace, dict(sorted(sums.items()))


def main():
    raw, names, cycles, signs = chart_data()
    quartet = retain_cycles(cycles, ("U1", "U2", "gamma_u", "gamma_l"))
    presentation, owners = relations(quartet, signs)
    assert len(presentation) == 22
    assert [owners[j] for j in (97, 140, 72, 61)] == ["U1", "gamma_l", "U2", "gamma_u"]
    assert presentation[140] == (140, 97, 1)
    assert presentation[141] == (97, 140, 1)
    assert presentation[129] == (122, 141, -1)
    assert presentation[67] == (129, 97, 1)
    assert presentation[41] == (62, 72, -1)
    assert presentation[61] == (41, 72, 1)
    assert presentation[71] == (42, 122, -1)
    assert presentation[72] == (71, 67, 1)
    assert presentation[42] == (72, 62, -1)
    propagation, arcs = propagate(presentation)

    assert quartet["gamma_l"] == [(140, 0), (141, 1)]
    assert signs[140] == signs[141] == 1
    faces, final_darts = hopf_reduction(raw, names)
    trace, sums = phase(cycles, signs)
    print(json.dumps({
        "input_sha256": DIGEST,
        "rotation_helper_sha256": MOVE_DIGEST,
        "cycle_entries": quartet,
        "relation_rows_incoming_over_sign": presentation,
        "seed_arcs_A_D_B_C": [97, 140, 72, 61],
        "eliminations_relation_defined_arc": propagation,
        "normal_forms_factor_first_second": arcs,
        "all_relations_valid_in_target": True,
        "rim_upper_type_II_faces": faces,
        "rim_upper_final_edge_involution": final_darts,
        "upper_word_trace_crossing_component_sign_level": trace,
        "upper_lift_linking_with_R0": sums,
    }, indent=2))


if __name__ == "__main__":
    main()
