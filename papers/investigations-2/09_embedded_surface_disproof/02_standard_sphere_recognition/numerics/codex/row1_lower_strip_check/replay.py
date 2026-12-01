"""Reconstruct the frozen signed lower strip using only the input charts."""

import argparse
from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
INPUTS = {
    "joint": "../row1_move17_signed/preparation.json",
    "stage1": "../row1_movie/stage_1.json",
    "stage2": "../row1_movie/stage_2.json",
    "belt": "../row1_belts/receipt.json",
    "request": "../../../../research-progress/handoffs/REQUEST_SSR_E03_LOWER_STRIP_20261130.md",
}
FOOT_DARTS = ((27, 1), (36, 2))
CUTS = (
    ((102, 1), (79, 2)), ((101, 1), (80, 0)), ((103, 0), (83, 2)),
    ((106, 1), (84, 0)), ((108, 1), (81, 2)), ((107, 1), (82, 0)),
    ((112, 1), (28, 1)),
)
CUT_COMPONENTS = (3, 3, 4, 4, 3, 3, 3)
JOINT_TWIST = 137  # Keep the 14 new mixed crossings in stations 123–136.


def rotate(dart, amount):
    return dart[0], (dart[1] + amount) % 4


def opposite(dart):
    return rotate(dart, 2)


def join(twins, first, second):
    twins[first], twins[second] = second, first


def walk(first, successor):
    orbit = [first]
    dart = successor(first)
    while dart != first:
        assert dart not in orbit
        orbit.append(dart)
        dart = successor(dart)
    return tuple(orbit)


def faces(twins):
    pending = set(twins)
    regions = {}
    while pending:
        first = min(pending)
        face = walk(first, lambda d: twins[rotate(d, 1)])
        pending.difference_update(face)
        regions.update({d: first for d in face})
    return regions


def assert_planar(twins):
    assert set(twins.values()) == twins.keys()
    assert all(twins[e] == d and e != d for d, e in twins.items())
    root = min(twins)
    reached = {root}
    pending = [root]
    while pending:
        dart = pending.pop()
        for adjacent in (twins[dart], rotate(dart, 1)):
            if adjacent not in reached:
                reached.add(adjacent)
                pending.append(adjacent)
    assert reached == twins.keys()
    assert len(set(faces(twins).values())) == len(twins) // 4 + 2


def read_pd(chart):
    edges = defaultdict(list)
    for label, row in zip(chart["crossing_labels"], chart["pd"], strict=True):
        for slot, edge in enumerate(row):
            edges[edge].append((label, slot))
    twins = {}
    for first, second in edges.values():
        join(twins, first, second)
    cycles = [tuple(map(tuple, cycle)) for cycle in chart["component_entries_by_live_slot"]]
    numbers = oriented_darts(twins, cycles)
    assert [sign(numbers, label) for label in chart["crossing_labels"]] == chart["crossing_signs"]
    return twins, cycles


def oriented_darts(twins, cycles):
    numbers = {}
    for slot, cycle in enumerate(cycles, 1):
        assert all(twins[opposite(d)] == e for d, e in zip(cycle, (*cycle[1:], cycle[0])))
        for dart in cycle:
            assert dart not in numbers and opposite(dart) not in numbers
            numbers[dart], numbers[opposite(dart)] = slot, -slot
    assert numbers.keys() == twins.keys()
    return numbers


def sign(arrows, label):
    return 1 if (arrows[label, 0] > 0) != (arrows[label, 1] > 0) else -1


def anchors_for_output(twins, arrows, feet):
    first_foot, _ = feet
    return (
        opposite(first_foot), twins[first_foot],
        *(min(d for d, a in arrows.items() if a == slot)
          for slot in range(2, max(arrows.values()) + 1)),
    )


def perform_surgery(old, feet, cuts, twist):
    """Rails in an oriented chart with x increasing from foot 1 to foot 2."""
    twins = old.copy()
    first_foot, second_foot = feet
    # U0 is left and U1 right until the half-turn. Both printed feet flow
    # from dart to mate. The source cell uses first_foot, the target its mate.
    rail0_west, rail1_west = first_foot, old[first_foot]
    for station, (initial, terminal) in enumerate(cuts):
        low = 123 + 2 * station
        high = low + 1
        # Choose core east and spectator dart-to-mate north. Cyclic slots
        # from 0 are south (under), east (over), north (under), west (over).
        join(twins, initial, (low, 0))
        join(twins, (low, 2), (high, 0))
        join(twins, (high, 2), terminal)
        join(twins, rail0_west, (high, 3))
        join(twins, rail1_west, (low, 3))
        rail0_west, rail1_west = (high, 1), (low, 1)
    # Cyclic slots from 0 at literal twist are southwest, southeast,
    # northeast, northwest. The left rail passes above the right rail.
    join(twins, rail0_west, (twist, 3))
    join(twins, rail1_west, (twist, 0))
    join(twins, (twist, 1), old[second_foot])
    join(twins, (twist, 2), second_foot)
    return twins


def output_cycles(twins, anchors):
    return [walk(d, lambda e: twins[opposite(e)]) for d in anchors]


def forget(twins, survivors):
    result = {}
    for d in survivors:
        mate = twins[d]
        while mate not in survivors:
            mate = twins[opposite(mate)]
        result[d] = mate
    return result


def pullback(twins, correspondence):
    return {correspondence[d]: correspondence[e] for d, e in twins.items()}


def same_cycles(first, second):
    assert [set(row) for row in first] == [set(row) for row in second]


def compare_to_stored(twins, raw_cycles, literal, multipliers):
    # Spherogram normalizes the underpass so that its incoming dart is 0.
    induced = [
        cycle if multiplier == 1 else tuple(opposite(d) for d in reversed(cycle))
        for cycle, multiplier in zip(raw_cycles, multipliers, strict=True)
    ]
    arrows = oriented_darts(twins, induced)
    normalization = {
        d: rotate(d, 2 if arrows[d[0], 0] < 0 else 0) for d in twins
    }
    expected, expected_cycles = read_pd(literal)
    assert pullback(twins, normalization) == expected
    same_cycles([tuple(normalization[d] for d in cycle) for cycle in induced], expected_cycles)
    return {label: d[1] for (label, slot), d in normalization.items() if slot == 0}


def insert_belt(twins, twist, first_new, side, clockwise=False):
    """Insert a fixed oriented belt with either sign of projection tilt."""
    child = twins.copy()
    belt_labels = range(first_new, first_new + 4)
    low_left, low_right, high_left, high_right = belt_labels
    if side == "before":
        # U1 low, U0 high before the half-turn, looking toward foot 2.
        rails = [(twins[twist, slot], (twist, slot)) for slot in (0, 3)]
    else:
        # U0 low, U1 high after the half-turn.
        rails = [((twist, slot), twins[twist, slot]) for slot in (1, 2)]
    for (west, east), (left, right) in zip(rails, [(low_left, low_right), (high_left, high_right)]):
        # Under-belt crossing slots: N (under), W, S (under), E.
        # Over-belt crossing slots: W (under), S, E (under), N.
        # Negative tilt makes the under-belt crossing follow the overpass.
        if clockwise:
            join(child, west, (right, 0))
            join(child, (right, 2), (left, 1))
            join(child, (left, 3), east)
        else:
            join(child, west, (left, 1))
            join(child, (left, 3), (right, 0))
            join(child, (right, 2), east)
    join(child, (low_left, 2), (low_right, 1))
    join(child, (low_right, 3), (high_right, 1))
    join(child, (high_right, 3), (high_left, 0))
    join(child, (high_left, 2), (low_left, 0))
    return child, (low_left, 0), rails


def belt_intersections(arrows, first_new):
    signs = [(abs(arrows[vertex, slot]), sign(arrows, vertex))
             for vertex, slot in zip(range(first_new, first_new + 4), (1, 0, 1, 0))]
    totals = Counter()
    for component, crossing in signs:
        totals[component] += crossing
    assert all(total in (-2, 2) for total in totals.values())
    return [totals[slot] // 2 for slot in (1, 2)]


def check_material(endpoint, twins, post, post_arrows):
    groups = {
        name: tuple(row["directed_joint_edge"][0])
        for name, foot in endpoint["attaching_intervals"].items()
        for row in foot["raw"]
    }
    bounds = {
        name: tuple(Fraction(*v) for v in foot["raw"][0]["closed_joint_interval"])
        for name, foot in endpoint["attaching_intervals"].items()
    }
    result = []
    names = ("U0", "U1", "U2", "m", "gamma_u")
    for point in endpoint["marks"]:
        name = point["mark"]
        dart, mate = tuple(point["dart_raw"]), tuple(point["mate_raw"])
        q = Fraction(*point["fraction_from_dart_to_mate"])
        assert twins[dart] == mate
        assert {dart, mate} not in [{u, v} for u, v in CUTS]
        row = {"name": name, "original_directed_edge": (dart, mate), "fraction": str(q)}
        if name in groups:
            lo, hi = bounds[name]
            assert dart == groups[name] and lo < q < hi
            row.update(postband="foot center in inverse-surgery record", closed_interval=(str(lo), str(hi)))
        elif (foot := next((f for f, d in groups.items() if d in (dart, mate)), None)) is not None:
            assert name == "Lminus" and groups[foot] == dart and q == bounds[foot][1]
            row.update(postband=names[abs(post_arrows[mate]) - 1],
                       marked_join_near=mate, new_edge=(mate, post[mate]),
                       surviving_tail_parameter_from_mate="1")
        else:
            assert post[dart] == mate
            row.update(postband=names[abs(post_arrows[dart]) - 1], new_edge=(dart, mate), new_fraction=str(q))
        if "intersection_sign" in point:
            row["input_disk_puncture_sign"] = point["intersection_sign"]
        result.append(row)
    assert len(result) == len({row["name"] for row in result}) == 21
    return result


def compare_producer(post, raw_anchors, result, producer_path):
    data = producer_path.read_bytes()
    producer = json.loads(data)
    expected, expected_cycles = read_pd(producer["chart_in_raw_slots_and_inherited_printed_arrows"])
    expected_arrows = oriented_darts(expected, expected_cycles)
    chart, anchor, _ = insert_belt(post, JOINT_TWIST, 138, "before", clockwise=True)
    assert_planar(chart)
    cycles = output_cycles(chart, (*raw_anchors, anchor))
    arrows = oriented_darts(chart, cycles)
    assert belt_intersections(arrows, 138) == [-1, 1]
    # The producer counts side positions looking from the twist toward
    # foot 1. Its lower/upper names interchange in the foot-2 view.
    naming = {138: 140, 139: 141, 140: 138, 141: 139}
    map_darts = {}
    for label, slot in chart:
        target = naming.get(label, label)
        shift = 0 if arrows[label, 0] == expected_arrows[target, 0] else 2
        map_darts[label, slot] = target, (slot + shift) % 4
    assert len(set(map_darts.values())) == 512
    assert pullback(chart, map_darts) == expected
    assert all(arrows[d] == expected_arrows[e] for d, e in map_darts.items())
    assert [row["raw_printed_signs"] for row in producer["fourteen_actual_rail_crossings"]] == (
        [list(row) for row in result["mixed_signs_in_spectator_dart_to_mate_order_U1_U0"]]
    )
    cast = {r["component"]: r["inherited_punctures_in_raw_I0_direction"] for r in producer["cap_slots"]}
    assert all([p for p, _ in row] == cast[c]
               for c, row in result["complementary_old_arc_punctures_in_raw_order"].items())
    assert producer["signed_forgetful"]["cap_arrow_multipliers"] == [-1] * 3
    assert producer["signed_forgetful"]["belt_arrow_multiplier"] == 1
    assert producer["belt"]["framing"] == 0
    assert producer["belt"]["disk_intersections_in_seed_induced_cap_arrows"] == [1, -1, 0]
    assert producer["belt"]["archived_post_twist_edges"] == [[[10, 1], [0, 1]], [[10, 2], [2, 0]]]
    assert producer["inverse_on_named_sites"] == len(result["materials"]) == 21
    expected_material = {row["name"]: row for row in producer["material"]}
    expected_feet = {f"foot-{i}": row for i, row in enumerate(producer["feet"], 1)}
    for row in result["materials"]:
        name = row["name"]
        expected_row = expected_material[name]
        if name in expected_feet:
            foot = expected_feet[name]
            assert tuple(map(tuple, foot["input_edge"])) == row["original_directed_edge"]
            lo, hi = map(Fraction, row["closed_interval"])
            assert tuple(Fraction(*v) for v in foot["input_closed_interval"]) == (lo, hi)
            assert Fraction(*expected_row["seam_fraction"]) == (Fraction(row["fraction"]) - lo) / (hi - lo)
        elif name == "Lminus":
            assert expected_row["seam"] == "foot-2" and expected_row["seam_fraction"] == [1, 1]
            assert tuple(map(tuple, expected_row["edge_from_old_germ"])) == row["new_edge"]
            assert expected_row["output_component"] == row["postband"]
        else:
            assert tuple(map(tuple, expected_row["edge"])) == row["new_edge"]
            assert Fraction(*expected_row["fraction_from_first_dart"]) == Fraction(row["new_fraction"])
            assert expected_row["output_component"] == row["postband"]
            assert expected_row.get("inherited_disk_intersection_sign") == row.get("input_disk_puncture_sign")
    return {
        "producer_receipt_sha256": sha256(data).hexdigest(),
        "checked_oriented_pre_twist_darts": len(map_darts),
        "checked_material_names": len(expected_material),
        "projected_ellipse": "clockwise, via negative tilt",
        "producer_new_belt_crossing_offsets_by_independent_label": {
            label: map_darts[label, 0] for label in sorted(naming)
        },
    }


def main(producer_path):
    files = {k: (HERE / p).read_bytes() for k, p in INPUTS.items()}
    joint, stage1, stage2, belt = (json.loads(files[k]) for k in ("joint", "stage1", "stage2", "belt"))
    endpoint = joint["endpoint"]
    rows = endpoint["joint_signed_darts"]["raw"]
    original = {tuple(d): tuple(e) for d, e, _ in rows}
    old_arrows = {tuple(d): a for d, _, a in rows}
    assert len(original) == 436
    assert_planar(original)
    assert tuple(old_arrows[d] for d in FOOT_DARTS) == (-1, -1)
    raw_anchors = anchors_for_output(original, old_arrows, FOOT_DARTS)
    assert [old_arrows[d] for d in raw_anchors] == [1, 1, 2, 3, 4]
    region = faces(original)
    route_cells = [region[FOOT_DARTS[0]]]
    for (dart, mate), component in zip(CUTS, CUT_COMPONENTS, strict=True):
        assert original[dart] == mate and abs(old_arrows[dart]) == component
        assert region[dart] == route_cells[-1]
        route_cells.append(region[mate])
    assert len(set(route_cells)) == 8
    assert route_cells[-1] == region[original[FOOT_DARTS[1]]]

    band = stage1["input"]["bands"][1]
    assert band["spec"] == "0a05_0_1" and band["half_twists"] == 1 and band["slots"] == [[1, 1], [2, 2]]
    pure_original, stored_pure_cycles = read_pd(stage1["input"]["stored_intermediate"])
    correspondence = {tuple(d): tuple(e) for d, e in joint["endpoint_stored_band_map"]["raw_joint_to_stored"]}
    assert len(correspondence) == 40
    assert pullback(forget(original, correspondence), correspondence) == pure_original
    pure_arrows = oriented_darts(pure_original, stored_pure_cycles)
    assert [set(old_arrows[d] // pure_arrows[e] for d, e in correspondence.items() if abs(pure_arrows[e]) == n)
            for n in (1, 2)] == [{1}, {-1}]
    assert stage1["search"]["induced_arrows_in_stored_intermediate"] == [-1, 1]
    assert stage1["search"]["induced_arrows_in_stage_2_start"] == [1, 1, 1]
    pure_feet = tuple(map(tuple, band["slots"]))
    pure_twist = 10
    pure_post = perform_surgery(pure_original, pure_feet, (), pure_twist)
    assert_planar(pure_post)
    pure_post_anchors = (
        opposite(pure_feet[0]), pure_original[pure_feet[0]], opposite(stored_pure_cycles[1][0]),
    )
    pure_post_cycles = output_cycles(pure_post, pure_post_anchors)
    rotations = compare_to_stored(pure_post, pure_post_cycles, stage2["start"], [-1, -1, -1])
    assert rotations[10] == 0
    assert stage2["search"]["moves"][4]["isolated_components"] == [1]
    assert stage2["search"]["moves"][7]["isolated_components"] == [1, 2]
    assert stage2["search"]["moves"][8]["isolated_components"] == [1, 2, 0]

    post = perform_surgery(original, FOOT_DARTS, CUTS, JOINT_TWIST)
    assert_planar(post)
    post_cycles = output_cycles(post, raw_anchors)
    post_arrows = oriented_darts(post, post_cycles)
    assert all((post_arrows[d] > 0) == (a > 0) for d, a in old_arrows.items())
    assert all(sign(post_arrows, c) == sign(old_arrows, c) for c, s in old_arrows if s == 0)
    assert sign(post_arrows, JOINT_TWIST) == -1
    # Inverse surgery erases both rails and their artificial visits, then
    # restores each interval and each uninterrupted spectator subedge.
    cut_pairs = (*CUTS, *((f, original[f]) for f in FOOT_DARTS))
    changed_old = {d for pair in cut_pairs for d in pair}
    assert {d for d in original if original[d] != post[d]} == changed_old
    reconstructed = {d: post[d] for d in original.keys() - changed_old}
    for first, second in cut_pairs:
        join(reconstructed, first, second)
    assert reconstructed == original
    surgery_map = correspondence | {(JOINT_TWIST, s): (pure_twist, s) for s in range(4)}
    assert pullback(forget(post, surgery_map), surgery_map) == pure_post
    same_cycles([tuple(surgery_map[d] for d in c if d in surgery_map)
                 for c in post_cycles[:3]], pure_post_cycles)
    mix = [
        (sign(post_arrows, 123 + 2 * i), sign(post_arrows, 124 + 2 * i))
        for i in range(7)
    ]
    assert mix == [(-1, 1) if old_arrows[d] < 0 else (1, -1) for d, _ in CUTS]
    materials = check_material(endpoint, original, post, post_arrows)
    punctures = {row["name"]: row["postband"] for row in materials if row["name"].startswith("disk-")}
    assert tuple(punctures.values()) == ("U0", "U1", "U1", "U0", "m", "m", "gamma_u")
    by_outgoing_dart = {}
    for row in materials:
        if "input_disk_puncture_sign" in row:
            d, e = row["original_directed_edge"]
            by_outgoing_dart[d if post_arrows[d] < 0 else e] = (
                row["name"], row["input_disk_puncture_sign"]
            )
    arc0 = [by_outgoing_dart[opposite(d)] for d in post_cycles[0] if opposite(d) in by_outgoing_dart]
    arc1 = [by_outgoing_dart[opposite(d)] for d in post_cycles[1] if opposite(d) in by_outgoing_dart]
    assert arc0 == [("disk-4", 1), ("disk-1", -1)]
    assert arc1 == [("disk-2", -1), ("disk-3", 1)]

    sections = {}
    for side in ("before", "after"):
        first_pure_belt = 11
        pure_decorated, pure_belt_anchor, pure_rails = insert_belt(pure_post, pure_twist, first_pure_belt, side)
        assert_planar(pure_decorated)
        pure_decorated_cycles = output_cycles(pure_decorated, (*pure_post_anchors, pure_belt_anchor))
        pure_decorated_arrows = oriented_darts(pure_decorated, pure_decorated_cycles)
        assert belt_intersections(pure_decorated_arrows, first_pure_belt) == [-1, 1]
        pure_unchanged = {d: d for d in pure_post}
        assert forget(pure_decorated, pure_unchanged) == pure_post
        if side == "after":
            archive = belt["lower_saddle"]
            archived_rails = [((10, 1), (0, 1)), ((10, 2), (2, 0))]
            assert [(rotate(d, rotations[d[0]]), rotate(e, rotations[e[0]])) for d, e in pure_rails] == archived_rails
            assert compare_to_stored(pure_decorated, pure_decorated_cycles,
                                     archive["projection_of_disk_boundary"], [-1, -1, -1, 1])
            assert archive["oriented_disk_intersections_by_induced_output_component"] == [1, -1, 0]
            assert archive["local_circle_framing"] == 0

        first_joint_belt = 138
        decorated, belt_anchor, rails = insert_belt(post, JOINT_TWIST, first_joint_belt, side)
        assert_planar(decorated)
        decorated_cycles = output_cycles(decorated, (*raw_anchors, belt_anchor))
        decorated_arrows = oriented_darts(decorated, decorated_cycles)
        assert belt_intersections(decorated_arrows, first_joint_belt) == [-1, 1]
        belt_map = surgery_map | {(j, s): (p, s)
                                  for j, p in zip(range(138, 142), range(11, 15))
                                  for s in range(4)}
        assert pullback(forget(decorated, belt_map), belt_map) == pure_decorated
        same_cycles([tuple(belt_map[d] for d in cycle if d in belt_map)
                     for cycle in (*decorated_cycles[:3], decorated_cycles[-1])], pure_decorated_cycles)
        sections[side] = {
            "rail_edges_low_high_looking_toward_foot2": rails,
            "pure_rail_edges_before_stage2_normalization": pure_rails,
            "raw_intersection_signs_U0_U1_U2_m_gamma_u": [-1, 1, 0, 0, 0],
            "cap_induced_intersection_signs_U0_U1_U2_m_gamma_u": [1, -1, 0, 0, 0],
            "zero_disk_framing": 0,
            "decorated_crossings": len(decorated) // 4,
        }

    result = {
        "task": "SSR-E03cd",
        "input_sha256": {k: sha256(data).hexdigest() for k, data in files.items()},
        "request_baseline": "8b71c689c1c9",
        "cut_edges_in_foot1_to_foot2_order": CUTS,
        "route_cells_named_by_minimum_dart": route_cells,
        "spectator_raw_dart_arrows": [old_arrows[d] for d, _ in CUTS],
        "mixed_signs_in_spectator_dart_to_mate_order_U1_U0": mix,
        "raw_chart_crossings": len(original) // 4,
        "surgery_crossings": len(post) // 4,
        "literal_twist_sign_both_arrow_conventions": -1,
        "checked_joint_to_literal_surgery_darts": len(surgery_map),
        "checked_joint_to_pure_decorated_darts_at_each_station": len(belt_map),
        "inverse_surgery_restored_raw_input_darts": len(reconstructed),
        "pure_stage2_old_crossing_rotations": rotations,
        "caps_in_closure_order": ["U1", "U2", "U0"],
        "postband_raw_to_cap_induced_arrow_multipliers": [-1, -1, -1],
        "oriented_raw_output_entry_cycles": dict(zip(("U0", "U1", "U2", "m", "gamma_u"), post_cycles)),
        "raw_rail_direction_and_foot_endpoints": {
            "U0": ["foot-1 lower", "foot-2 upper"], "U1": ["foot-2 lower", "foot-1 upper"],
        },
        "complementary_old_arc_punctures_in_raw_order": {"U0": arc0, "U1": arc1},
        "materials": materials,
        "belt_sections": sections,
        "scope": "signed projection and belt isotopy in the strip tube; no carried spanning disk incidence checked",
    }
    if producer_path is not None:
        result = compare_producer(post, raw_anchors, result, producer_path)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compare-producer", type=Path, metavar="RECEIPT")
    main(parser.parse_args().compare_producer)
