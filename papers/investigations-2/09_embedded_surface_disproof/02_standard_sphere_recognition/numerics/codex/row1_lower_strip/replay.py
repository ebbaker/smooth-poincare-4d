"""SSR-E03cb. Realize one all-over lower strip and its marked inverse."""

from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_LOWER_STRIP_20261130.md"
SLOTS = "row1_move17_band_slots/receipt.json"
SLOT_DRIVER = "row1_move17_band_slots/replay.py"
TERMINAL = "row1_move17_signed/preparation.json"
STAGE_2 = "row1_movie/stage_2.json"
BELTS = "row1_belts/receipt.json"
GLUING = "row1_75/replay.json"
INPUTS = {
    REQUEST: "45063c59df6beccc7a245c09b623d73635c95db08ab3ff79ce67e86bb847bab8",
    SLOTS: "a689dd6532f41ec1478f85703e5b3518a2386e36e120649aacf8f3bd076407d7",
    SLOT_DRIVER: "6c089641b4e973071a07b0bb2b30829aa96a7141ff8d7ad30665836971e861f6",
    TERMINAL: "17b5f983938251d520562b7cd650d11d680c071ab9719abf8ca4680479e9c13b",
    STAGE_2: "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    BELTS: "f7c9cdc5cb995ed2b5d0a55bdcd2058ddd04ad8cd783e67262c9ca775217e953",
    GLUING: "4e9849a543c4a65f5da17f00dfadbaf7aa2159919206e3d44c2247cf5bd9faa3",
}
for name, expected in INPUTS.items():
    assert sha256((BASE / name).read_bytes()).hexdigest() == expected, name

INCOMING = runpy.run_path(str(BASE / SLOT_DRIVER))
PREP = INCOMING["PREP"]
M, raw = INCOMING["M"], INCOMING["raw"]
pack, show, rat = M["pack"], M["show"], M["rational"]
COMPONENTS = ("U0", "U1", "U2", "m", "gamma_u", "gamma_l")
ZERO, ONE = Fraction(0), Fraction(1)


def read(name):
    return json.loads((BASE / name).read_bytes())


def join(twins, first, second):
    assert first != second
    twins[first], twins[second] = second, first


def strand(twins, exit_dart, stop):
    """Trace a directed path in the projection, through each opposite slot."""
    route = []
    while True:
        entry = twins[exit_dart]
        route.append((exit_dart, entry))
        if stop(entry):
            return route
        exit_dart = entry ^ 2
        assert exit_dart != route[0][0], "a path lost its terminating port"


def oriented_cycles(twins, exits):
    arrows, cycles = {}, []
    for component, start in enumerate(exits, 1):
        path = strand(twins, start, lambda entry: entry ^ 2 == start)
        for tail, head in path:
            assert tail not in arrows and head not in arrows
            arrows[tail], arrows[head] = -component, component
            assert twins[tail] == head and tail ^ 2 != tail
        cycle = tuple(head for _, head in path)
        cycles.append(M["cycle"](cycle))
    assert twins.keys() == arrows.keys()
    assert all(arrows[d] == -arrows[d ^ 2] for d in twins)
    return arrows, cycles


def diagram(twins, arrows, cycles):
    labels = sorted(d // 4 for d in twins if d % 4 == 0)
    edges = {}
    for cycle in cycles:
        for d in cycle:
            assert d not in edges and twins[d] not in edges
            edges[d] = edges[twins[d]] = len(edges) // 2
    return {
        "crossing_labels": labels,
        "pd": [[edges[4 * c + s] for s in range(4)] for c in labels],
        "crossing_signs": [M["sign"](arrows, c) for c in labels],
        "component_entries_by_live_slot": [list(map(show, cycle)) for cycle in cycles],
        "isolated_unknots": 0,
    }


def disk_faces(twins):
    pending = {min(twins)}
    seen = set()
    while pending:
        dart = pending.pop()
        seen.add(dart)
        pending.update({twins[dart], M["rotate"](dart, 1)} - seen)
    assert seen == twins.keys(), "projection graph disconnected"
    faces = list(raw.walk_faces(twins))
    assert len(faces) == len(twins) // 4 + 2, "nonplanar rotation system"
    return len(faces)


def rail_surgery(old, route, ports, twist):
    """Install the two actual rails, numbered by the output cap they close."""
    changed = old.copy()
    # A departure dart reads its source face on the left. In its direction the
    # right rail (U1) crosses the spectator first and the left rail (U0) second.
    cut_rows, rail_crossings = [], {0: [], 1: []}
    for j, (d, e) in enumerate(route):
        assert old[d] == e
        first, second = twist - 8 * (len(route) - j), twist - 8 * (len(route) - j) + 4
        for x, y in [(d, first), (first ^ 2, second), (second ^ 2, e)]:
            join(changed, x, y)
        rail_crossings[0].append(second)
        rail_crossings[1].append(first)
        cut_rows.append((first, second))
    # Crossing slots 3→1 follow the over rail from foot 1 to foot 2.
    # Crossing slots 0→2 follow the under rail in the same geometric direction.
    rail_ports = [(ports[0][0], ports[1][1]), (ports[0][1], ports[1][0])]
    twist_entries = [twist + 3, twist]
    for (from_foot, to_foot), crossings, entry in zip(
        rail_ports, rail_crossings.values(), twist_entries, strict=True
    ):
        left_ports = [from_foot, *(c + 1 for c in crossings), entry ^ 2]
        right_ports = [*(c + 3 for c in crossings), entry, to_foot]
        for x, y in zip(left_ports, right_ports, strict=True):
            join(changed, x, y)
    return changed, rail_ports, cut_rows


def with_belt(surgered, twist, before):
    """Install the local four-crossing transverse ellipse in either station."""
    twins = surgered.copy()
    base = twist + 4
    lower_under, lower_over, upper_under, upper_over = range(base, base + 16, 4)
    station_slots = (3, 0) if before else (1, 2)
    stations = []
    for slot, under, over in zip(
        station_slots, (lower_under, upper_under), (lower_over, upper_over), strict=True
    ):
        section = twist + slot
        far = twins[section]
        stations.append((section, far))
        for x, y in [(section, under + 3), (under + 1, over + 2), (over, far)]:
            join(twins, x, y)
    for x, y in [
        (lower_under + 2, upper_under), (lower_over + 1, upper_over + 3),
        (upper_over + 1, upper_under + 2), (lower_under, lower_over + 3),
    ]:
        join(twins, x, y)
    # Post-twist convention has the archived red entry at lower_over.3.
    # Rotation in the transverse product reverses the projected ellipse at the
    # other station, so there the opposite red germ is the positive entry.
    return twins, lower_over + (3 if before else 1), stations


def signed_map(twins, arrows, target, retained_to_target, multipliers):
    """Forget excursions at omitted crossings, checking every retained dart."""
    expected_twins, expected_arrows = target
    assert len(set(retained_to_target.values())) == len(retained_to_target) == len(expected_twins)
    assert set(retained_to_target.values()) == set(expected_twins)
    keep = retained_to_target.__contains__
    rows = []
    for d, e in sorted(retained_to_target.items()):
        path = strand(twins, d, keep)
        far = path[-1][1]
        assert retained_to_target[far] == expected_twins[e], (show(d), show(e), show(far))
        assert all(arrows[a] == arrows[d] == -arrows[b] for a, b in path)
        component = abs(arrows[d])
        target_component = 4 if component == 6 else component
        direction = 1 if arrows[d] > 0 else -1
        assert target_component * direction * multipliers[component] == expected_arrows[e]
        assert e % 2 == d % 2 and retained_to_target[d ^ 2] == e ^ 2
        rows.append({"from": show(d), "to": show(e), "arrow": arrows[d],
                     "target_arrow": expected_arrows[e], "erased_visits": len(path) - 1})
    for base in sorted(d for d in retained_to_target if d % 4 == 0):
        shift = retained_to_target[base] % 4
        assert all(retained_to_target[base + j] == M["rotate"](retained_to_target[base], j) for j in range(4))
        assert shift in (0, 2)
        factor = multipliers[abs(arrows[base])] * multipliers[abs(arrows[base + 1])]
        assert M["sign"](arrows, base // 4) * factor == M["sign"](expected_arrows, retained_to_target[base] // 4)
    return rows


def material(old, points, bounds, child, feet, arrows, endpoint):
    """Transport surviving material and record the attached seams for inverse surgery."""
    foot_by_dart = {d: (i, lo, hi) for i, (d, (lo, hi)) in enumerate(zip(feet, bounds, strict=True))}
    images, inverse = [], {}
    seams = [
        {
            "foot": PREP["foot_names"][i],
            "input_edge": list(map(show, (d, old[d]))),
            "input_closed_interval": list(map(rat, (lo, hi))),
            "attached_foot_seam_coordinate": "affine 0 to 1 in the shown edge direction",
            "junctions": [
                {"edge_from_old_germ": list(map(show, (k, child[k]))),
                 "fraction": [1, 2], "output_component": COMPONENTS[abs(arrows[k]) - 1]}
                for k in (d, old[d])
            ],
        }
        for i, (d, (lo, hi)) in enumerate(zip(feet, bounds, strict=True))
    ]
    for name, (dart, coord) in zip(PREP["names"], points, strict=True):
        if dart not in foot_by_dart:
            assert old[dart] == child[dart]
            images.append({"name": name, "edge": list(map(show, (dart, old[dart]))),
                           "fraction_from_first_dart": rat(coord),
                           "output_component": COMPONENTS[abs(arrows[dart]) - 1]})
            inverse[name] = (dart, coord)
            continue
        index, low, high = foot_by_dart[dart]
        if low <= coord <= high:
            seam_fraction = (coord - low) / (high - low)
            target = {"name": name, "seam": PREP["foot_names"][index], "seam_fraction": rat(seam_fraction)}
            if seam_fraction in (ZERO, ONE):
                target.update(seams[index]["junctions"][int(seam_fraction)])
            images.append(target)
            inverse[name] = (dart, low + seam_fraction * (high - low))
            continue
        # In a composite edge, the first half from its old germ is the
        # surviving stub. The complementary half is the new rail piece.
        at_low = coord < low
        germ = dart if at_low else old[dart]
        stub_length = low if at_low else 1 - high
        fraction = (coord if at_low else 1 - coord) / (2 * stub_length)
        images.append({"name": name, "edge": list(map(show, (germ, child[germ]))),
                       "fraction_from_first_dart": rat(fraction),
                       "output_component": COMPONENTS[abs(arrows[germ]) - 1]})
        inverse[name] = (dart, 2 * stub_length * fraction if at_low else 1 - 2 * stub_length * fraction)
    assert tuple(inverse[name] for name in PREP["names"]) == points
    images_by_name = {row["name"]: row for row in images}
    for mark in endpoint["marks"]:
        name = mark["mark"]
        d, t = inverse[name]
        assert show(d) == mark["dart_raw"] and rat(t) == mark["fraction_from_dart_to_mate"]
        if "intersection_sign" in mark:
            images_by_name[name]["inherited_disk_intersection_sign"] = mark["intersection_sign"]
    for x, y in (("Pminus", "disk-5"), ("Rminus", "disk-2")):
        assert inverse[x] == inverse[y]
        assert images_by_name[x]["edge"] == images_by_name[y]["edge"]
        assert images_by_name[x]["fraction_from_first_dart"] == images_by_name[y]["fraction_from_first_dart"]
    assert images_by_name["Lminus"]["seam_fraction"] == [1, 1]
    for i, seam in enumerate(seams):
        name = seam["foot"]
        recorded, = endpoint["attaching_intervals"][name]["raw"]
        receiving = endpoint["receiving_feet"][name]
        assert recorded["directed_joint_edge"] == seam["input_edge"]
        assert recorded["closed_joint_interval"] == seam["input_closed_interval"]
        lo, hi = bounds[i]
        pure_lo, pure_hi = (Fraction(*t) for t in recorded["closed_pure_interval"])
        scale = (pure_hi - pure_lo) / (hi - lo)
        shift = pure_lo - scale * lo
        assert scale * points[PREP["foot_ids"][i]][1] + shift == Fraction(*receiving["center_in_pure"])
        seam["pure_attachment"] = {
            "edge": receiving["pure_edge"], "closed_interval": recorded["closed_pure_interval"],
            "joint_to_pure_on_foot_affine_scale_and_shift": [rat(scale), rat(shift)],
        }
    return images, seams


def punctures(original, points, feet):
    twins, arrows = original
    by_edge = defaultdict(list)
    for name, (d, t) in zip(PREP["names"], points, strict=True):
        if name.startswith("disk-"):
            by_edge[d if arrows[d] < 0 else twins[d]].append((t if arrows[d] < 0 else 1 - t, name))
    results = []
    for start, end in [feet, feet[::-1]]:
        route = strand(twins, start, lambda e: e == twins[end])
        results.append([name for d, _ in route for _, name in sorted(by_edge[d])])
    assert results == [["disk-2", "disk-3"], ["disk-4", "disk-1"]]
    return results


def invariants(arrows):
    self_writhe = Counter()
    mixed_double = Counter()
    for d in sorted(d for d in arrows if d % 4 == 0):
        first, second = sorted(abs(arrows[e]) for e in (d, d + 1))
        s = M["sign"](arrows, d // 4)
        if first == second:
            self_writhe[first] += s
        else:
            mixed_double[first, second] += s
    assert all(x % 2 == 0 for x in mixed_double.values())
    return ([self_writhe[i] for i in range(1, 7)],
            [[mixed_double[min(i, j), max(i, j)] // 2 for j in range(1, 7)] for i in range(1, 7)])


def replay():
    state, projection, saved = INCOMING["reconstruct"]()
    original, points, bounds = state
    old, old_arrows = original
    slots = read(SLOTS)
    assert slots["raw_to_saved_pure_darts"] == projection
    band, pure_face, _, to_stored = INCOMING["pure_band"](saved)
    assert band["spec"] == "0a05_0_1" and slots["stored_dual_face_walk"] == [10, 9, 6]
    assert list(map(show, pure_face)) == slots["saved_pure_band_face"]
    feet = tuple(points[i][0] for i in PREP["foot_ids"])
    assert tuple(map(show, feet)) == ([27, 1], [36, 2])
    foot_arrows = tuple(old_arrows[d] for d in feet)
    assert foot_arrows == (-1, -1)
    ports = [(d, old[d]) for d in feet]
    route = [tuple(map(pack, row["directed_edge_raw"])) for row in slots["graph"]["witness"]]
    assert len(route) == 7 and slots["graph"]["number_of_shortest_directed_subedge_sequences"] == 1
    cells = [
        tuple(map(pack, row["from_face_raw"])) for row in slots["graph"]["witness"]
    ] + [tuple(map(pack, slots["graph"]["target_joint_face_raw"]))]
    old_faces = set(raw.walk_faces(old))
    assert len(set(cells)) == 8 and all(cell in old_faces for cell in cells)
    assert feet[0] in cells[0] and old[feet[1]] in cells[-1]
    protected = {d for d, _ in points} | {old[d] for d, _ in points}
    for i, (d, e) in enumerate(route):
        assert d in cells[i] and e in cells[i + 1] and not {d, e} & protected
        assert old[d] == e and abs(old_arrows[d]) in (3, 4)

    twist = max(old) + 1 + 8 * len(route)
    assert twist % 4 == 0
    surgery, rail_ports, cuts = rail_surgery(old, route, ports, twist)
    trial, belt_exit, pre_station = with_belt(surgery, twist, before=True)
    post, archived_belt_exit, post_station = with_belt(surgery, twist, before=False)
    assert [a % 4 for a, _ in pre_station] == [3, 0]
    assert [a % 4 for a, _ in post_station] == [1, 2]
    assert disk_faces(surgery) == 126 and disk_faces(trial) == disk_faces(post) == 130

    # Keep all old intermediate and spectator arrows on their old material.
    # Foot 2→foot 1 along the old return gives U0, the other old arc gives U1.
    extra_exits = [min(d for d in old_arrows if old_arrows[d] == -i) for i in (2, 3, 4)]
    starts = [ports[0][0], ports[1][0], *extra_exits]
    bare_arrows, bare_cycles = oriented_cycles(surgery, starts)
    trial_arrows, trial_cycles = oriented_cycles(trial, starts + [belt_exit])
    post_arrows, post_cycles = oriented_cycles(post, starts + [archived_belt_exit])
    for d, a in old_arrows.items():
        actual = trial_arrows[d]
        assert (a > 0) == (actual > 0)
        assert abs(actual) in ({1, 2} if abs(a) == 1 else {abs(a) + 1})
        assert bare_arrows[d] == post_arrows[d] == actual
    assert all(M["sign"](old_arrows, d // 4) == M["sign"](trial_arrows, d // 4)
               for d in old if d % 4 == 0)
    assert M["sign"](trial_arrows, twist // 4) == -1

    crossings = []
    for (d, e), (first, second) in zip(route, cuts, strict=True):
        labels = [first // 4, second // 4]
        raw_signs = [M["sign"](trial_arrows, c) for c in labels]
        assert raw_signs == ([-1, 1] if old_arrows[d] < 0 else [1, -1])
        assert [trial_arrows[c + 3] for c in (first, second)] == [-2, 1]
        crossings.append({
            "from_to_raw": list(map(show, (d, e))),
            "spectator": M["COMPONENTS"][abs(old_arrows[d]) - 1],
            "along_edge_fractions": [[1, 3], [2, 3]],
            "rail_order": ["U1", "U0"], "over_crossing_labels": labels,
            "raw_printed_signs": raw_signs, "seed_induced_signs": [-s for s in raw_signs],
        })
    rails = {}
    for slot, (start, finish) in enumerate(rail_ports):
        path = strand(trial, start, lambda e: e in {d for row in ports for d in row})
        assert path[-1][1] == finish and len(path) == 11
        assert {abs(trial_arrows[d]) for d, _ in path} == {slot + 1}
        rails[COMPONENTS[slot]] = [list(map(show, edge)) for edge in path]

    archived = read(STAGE_2)
    belt_archive = read(BELTS)["lower_saddle"]
    bare_archive = M["parse"](archived["start"])
    belt_target = M["parse"](belt_archive["projection_of_disk_boundary"])
    pure_map = {pack(source): to_stored[pack(target)] for source, target in projection}
    assert [[show(d), show(e)] for d, e in sorted(pure_map.items())] == read(TERMINAL)[
        "endpoint_stored_band_map"]["raw_joint_to_stored"]
    rotations = band["witness"]["old_crossing_rotations"]
    pure_map = {d: M["rotate"](e, rotations[e // 4]) for d, e in pure_map.items()}
    pure_map.update({twist + s: 40 + s for s in range(4)})
    induced_multipliers = {1: -1, 2: -1, 3: -1, 6: 1}
    bare_map = signed_map(surgery, bare_arrows, bare_archive, pure_map, induced_multipliers)
    # The archived belt chart normalizes the four new under-entry slots.
    belt_rotations = (2, 0, 2, 2)
    decorated_map = pure_map | {
        twist + 4 + 4 * i + s: M["rotate"](44 + 4 * i + s, shift)
        for i, shift in enumerate(belt_rotations) for s in range(4)
    }
    post_map = signed_map(post, post_arrows, belt_target, decorated_map, induced_multipliers)
    pre_without_belt = signed_map(trial, trial_arrows, bare_archive, pure_map, induced_multipliers)
    assert len(bare_map) == len(pre_without_belt) == 44 and len(post_map) == 60
    assert [show(pure_map[d]) for d, _ in post_station] == [[10, 1], [10, 2]]

    writhe, linking = invariants(trial_arrows)
    assert invariants(post_arrows) == (writhe, linking)
    assert writhe[3:] == [3, 0, 0]
    assert linking[-1] == [-1, 1, 0, 0, 0, 0]
    assert [-x for x in linking[-1][:3]] == belt_archive["oriented_disk_intersections_by_induced_output_component"]
    assert belt_archive["local_circle_framing"] == 0

    retained = set(old)
    inverse = {d: e for d, e in trial.items() if d in retained and e in retained}
    for d, e in [*ports, *route]:
        join(inverse, d, e)
    assert inverse == old
    predecessor = {i: (1 if i < 3 else i - 1) for i in range(1, 6)}
    assert all((1 if trial_arrows[d] > 0 else -1) * predecessor[abs(trial_arrows[d])] == old_arrows[d]
               for d in old)
    terminal = read(TERMINAL)
    images, seams = material(old, points, bounds, trial, feet, trial_arrows, terminal["endpoint"])
    puncture_lists = punctures(original, points, feet)
    archived_caps = read(BELTS)["cap_slots"]
    for idx, cap in enumerate(archived_caps):
        assert cap["slot"] == idx
        i = cap["stage_2_step_becomes_crossing_free"] - 1
        assert idx in archived["search"]["moves"][i]["isolated_components"]
        assert all(idx not in prior["isolated_components"] for prior in archived["search"]["moves"][:i])
    cap_rows = [
        {"component": COMPONENTS[i], "archive_cap_slot": row["slot"],
         "crossing_free_at_saved_move": row["stage_2_step_becomes_crossing_free"],
         "inherited_punctures_in_raw_I0_direction": puncture_lists[1 - i] if i < 2 else []}
        for i, row in enumerate(archived_caps)
    ]
    lineage = terminal["retained_lineage"]
    gluing = read(GLUING)
    assert lineage["closing_4_handle"] == 1 and gluing["lift_framing"] == 3
    assert terminal["handle_framings"] == [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
    normalized_slots, (normalized_twins, normalized_arrows) = M["normalized"]((trial, trial_arrows))
    normalized_cycles = [M["cycle"](tuple(normalized_slots[d] for d in cycle)) for cycle in trial_cycles]
    return {
        "task": "SSR-E03cb", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": "8b71c689c1c9", "source_sha256": sha256(Path(__file__).read_bytes()).hexdigest(),
        "input_sha256": INPUTS | PREP["INPUTS"] | INCOMING["INPUTS"],
        "incoming_crossing_count": len(old) // 4, "surgered_crossing_count": len(surgery) // 4,
        "with_belt_crossing_count": len(trial) // 4, "ordered_components": COMPONENTS,
        "chart_in_raw_slots_and_inherited_printed_arrows": diagram(trial, trial_arrows, trial_cycles),
        "chart_in_normalized_slots_and_inherited_printed_arrows": diagram(
            normalized_twins, normalized_arrows, normalized_cycles
        ),
        "eight_face_disks": [list(map(show, f)) for f in cells], "fourteen_actual_rail_crossings": crossings,
        "rails_from_foot1_to_foot2_including_belt_crossings": rails,
        "twist": {"label": twist // 4, "half_twists": 1, "oriented_crossing_sign": -1,
                  "over_rail": "U0", "under_rail": "U1", "cell_in_route": 8},
        "belt": {"framing": 0, "pre_twist_edges_out_from_twist_with_belt_erased":
                 [list(map(show, e)) for e in pre_station],
                 "post_twist_edges_out_from_twist_with_belt_erased": [list(map(show, e)) for e in post_station],
                 "archived_post_twist_edges": belt_archive["disk_section_darts_and_far_ends"],
                 "projected_orientation_at_pre_station": "clockwise",
                 "projected_orientation_at_post_station": "counterclockwise",
                 "disk_intersections_in_inherited_printed_arrows": linking[-1][:-1],
                 "disk_intersections_in_seed_induced_cap_arrows": [-x for x in linking[-1][:3]],
                 "framed_transport": "transverse ellipse and parallel section through the rotating product",
                 "untwisted_only_comparison": "opposite sides of the literal twist"},
        "signed_forgetful": {"cap_arrow_multipliers": [-1, -1, -1], "belt_arrow_multiplier": 1,
                             "bare": bare_map, "pre_twist_undecorated_projection": pre_without_belt,
                             "post_twist_decorated_projection": post_map},
        "inverse_on_input_edges": len(inverse) // 2, "inverse_on_input_darts": len(inverse),
        "inverse_on_named_sites": len(images), "material": images, "feet": seams,
        "cap_slots": cap_rows, "raw_printed_self_writhes": writhe, "raw_printed_linking_matrix": linking,
        "framed_attaching_curves": terminal["handle_framings"],
        "signed_gluing": {
            "friend": "K13n3162 #75", "source": GLUING,
            **{key: gluing[key] for key in (
                "cusp_order", "seed_meridian", "seed_longitude", "core_meridian", "core_longitude",
                "friend_meridian_in_y", "friend_longitude_in_y", "seed_sphere_fill",
                "friend_sphere_fill", "common_zero_surgery_fill"
            )},
        },
        "retained_lineage": lineage, "closing_4_handle": True, "handle_counts": [1, 3, 3, 0, 1],
        "first_unverified_relative_comparison": "Common placement against the actual carried disk D",
    }


if __name__ == "__main__":
    print(json.dumps(replay(), indent=2, sort_keys=True))
