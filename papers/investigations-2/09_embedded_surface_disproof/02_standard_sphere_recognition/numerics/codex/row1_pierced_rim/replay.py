"""Reconstruct the pushed loop with the cap rim retained, and verify its S5 certificate."""
import hashlib
import json
from pathlib import Path


BASE = Path(__file__).resolve().parent.parent
SOURCES = {
    "row1_move4_face_replay": "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    "row1_cap2_upper_disk": "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    "row1_lower_strip": "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    "row1_dot_curtain_check": "9dbb1f4247b31be43a3b7dd7a5ee3c81689528a5c9a33eb08c417a53300362bf",
}
# One-line permutations on {0,...,4}; the keys are undercrossings at
# which a Wirtinger generator begins. These are witnesses, not relators.
IMAGES = {
    0: (2, 0, 1, 4, 3), 2: (4, 3, 0, 1, 2), 3: (4, 3, 0, 1, 2),
    10: (3, 4, 1, 0, 2), 12: (4, 2, 3, 1, 0), 16: (1, 4, 3, 2, 0),
    20: (2, 3, 0, 4, 1), 21: (4, 3, 1, 2, 0), 22: (1, 0, 3, 4, 2),
    34: (2, 4, 3, 0, 1), 45: (4, 0, 3, 2, 1), 46: (4, 0, 3, 2, 1),
    47: (1, 0, 3, 4, 2), 48: (3, 0, 4, 1, 2),
}
IDENTITY = tuple(range(5))


def inverse(word):
    return [(label, -power) for label, power in reversed(word)]


def reduce_word(word):
    result = []
    for label, power in word:
        if result and result[-1] == (label, -power):
            result.pop()
        else:
            result.append((label, power))
    return result


def evaluate(word):
    result = IDENTITY
    for label, power in word:
        factor = IMAGES[label]
        if power == -1:
            factor = tuple(factor.index(i) for i in IDENTITY)
        result = tuple(result[i] for i in factor)
    return result


def cycle_type(permutation):
    remaining = set(IDENTITY)
    sizes = []
    while remaining:
        current = min(remaining)
        size = 0
        while current in remaining:
            remaining.remove(current)
            current = permutation[current]
            size += 1
        sizes.append(size)
    return sorted(sizes)


def run():
    receipts = {}
    for name, digest in SOURCES.items():
        raw = (BASE / name / "receipt.json").read_bytes()
        assert hashlib.sha256(raw).hexdigest() == digest
        receipts[name] = json.loads(raw)
    chart = receipts["row1_move4_face_replay"]["spherogram_endpoint"]
    old, rim, trefoil, _ = [list(map(tuple, c)) for c in chart["component_entries_by_live_slot"]]
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    cycles = [rim, trefoil]
    under = {j for cycle in cycles for j, k in cycle if k % 2 == 0}
    over = {j for cycle in cycles for j, k in cycle if k % 2}
    breaks = under & over
    arcs = {}
    for cycle in cycles:
        start = next(i for i, (j, k) in enumerate(cycle) if j in breaks and k % 2 == 0)
        for visit in cycle[start:] + cycle[:start]:
            j, k = visit
            if j in breaks and k % 2 == 0:
                generator = j
            arcs[visit] = generator
    over_arc = {j: arcs[j, k] for j, k in arcs if k % 2}
    relations = []
    for cycle in cycles:
        for i, (j, k) in enumerate(cycle):
            if j in breaks and k % 2 == 0:
                incoming, crossing, sign = arcs[cycle[i-1]], over_arc[j], signs[j]
                relations.append((incoming, crossing, j, sign))
                assert evaluate([(crossing, -sign), (incoming, 1), (crossing, sign)]) == IMAGES[j]
    assert set(IMAGES) == breaks

    def path(cycle, start, stop, direction):
        index = cycle.index(start)
        rows = []
        for step in range(1, len(cycle) + 1):
            visit = cycle[(index + step * direction) % len(cycle)]
            if visit == stop:
                return rows
            j, k = visit
            if j in over_arc and k % 2 == 0:
                rows.append((j, k, over_arc[j], direction * signs[j]))
        raise ValueError("missing terminal visit")

    material = path(old, (6, 0), (13, 0), 1)
    collar = path(rim, (4, 0), (11, 1), -1)
    stem_x = path(rim, (11, 1), (46, 1), -1)
    stem_y = path(rim, (11, 1), (3, 3), 1)
    assert not stem_x
    assert [r[0] for r in material] == [11, 18, 17]
    assert [r[0] for r in collar] == [20, 0, 2]
    assert [r[0] for r in stem_y] == [2, 0]
    disk = receipts["row1_cap2_upper_disk"]["full"]["witnesses"][0]
    local = []
    for puncture, visit in [(5, (46, 0)), (6, (3, 0))]:
        hit = disk["punctures"][puncture-1]
        assert tuple(hit["edge"][1]) == visit and hit["parameter"] == [1, 2]
        local.append(arcs[trefoil[trefoil.index(visit)-1]])
    w = [row[2:] for row in material + collar]
    x = [(local[0], 1)]
    stem = [row[2:] for row in stem_y]
    y = stem + [(local[1], 1)] + inverse(stem)
    q = [(20, 1), (22, 1)]
    z = inverse(q) + [(48, 1)] + q
    assert y == inverse(q) + [(12, 1)] + q
    assert (22, 20, 46, -1) in relations
    substituted = []
    for letter in w:
        substituted.extend([(20, 1), (22, -1), (20, -1)] if letter == (46, -1) else [letter])
    assert reduce_word(substituted + y) == reduce_word(z)
    pushed = w + y + y + inverse(x) + inverse(y) + x
    three_meridians = z + y + inverse(x) + inverse(y) + x
    assert evaluate(pushed) == evaluate(three_meridians)
    assert cycle_type(evaluate(pushed)) == [1, 4]
    assert cycle_type(evaluate(x)) == [2, 3]

    strip = receipts["row1_lower_strip"]
    retained = receipts["row1_dot_curtain_check"]
    inherited = strip["retained_lineage"]["inherited"]
    assert strip["with_belt_crossing_count"] == 128
    assert len(retained["postband"]["marks"]) == len(strip["material"]) == 21
    assert [b["half_twists"] for b in inherited["band_data"]] == [1, 1]
    assert len(inherited["interstage_moves"]) == 17
    assert [c["crossing_free_at_saved_move"] for c in strip["cap_slots"]] == [9, 5, 8]
    assert strip["framed_attaching_curves"] == [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
    assert strip["handle_counts"] == [1, 3, 3, 0, 1] and strip["closing_4_handle"]
    assert retained["same_disk_count_and_printed_sum_U0_U1_m_gamma_u_gamma_l"] == [
        [2, 0], [2, 0], [2, 0], [1, -1], [0, 0]]
    return {
        "task": "SSR-E03cw", "baseline": "6945e9e9c890", "source_sha256": SOURCES,
        "relations_in_over_out_sign": relations, "underpasses_crossing_slot_generator_power": {
            "alpha": material, "b": collar, "X_stem": stem_x, "Y_stem": stem_y},
        "X_and_Y_local_generators": local, "W": w, "X": x, "Y": y,
        "images_on_zero_to_four": IMAGES, "long_return_image": evaluate(pushed),
        "long_return_cycle_type": cycle_type(evaluate(pushed)), "meridian_image": evaluate(x),
        "meridian_cycle_type": cycle_type(evaluate(x)), "single_turn_conjugate": z,
        "three_factor_signs": [1, -1, 1],
        "identity_inventory": {"marks": retained["postband"]["marks"], "seams": retained["postband"]["seams"],
                               "handles": retained["retained_handles"], "cap_slots": strip["cap_slots"],
                               "bands": inherited["bands"], "interstage_moves": inherited["interstage_moves"]},
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
