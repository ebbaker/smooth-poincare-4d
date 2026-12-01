"""Independently compute Laurent linking in the fixed postband dot chart."""

from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
INPUTS = {
    "row1_lower_strip/receipt.json":
        "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    "row1_lower_strip_check/replay.py":
        "022eb1195daa23295e161bc8f183821045bf2a5abf60d857b26e971b9a030708",
    "row1_lower_access/receipt.json":
        "954aaf5ba6ce449c87529e71fb04abc00787ed5a5dcd0503ca75a6e3807a8220",
}


def cut_faces(lower, twins, cycles, signs):
    marks = {mark["name"]: mark for mark in lower["material"]}
    order = {"U1": (2, 3), "m": (5, 6)}
    result = {}
    for name, indices in order.items():
        first, second = [marks[f"disk-{i}"] for i in indices]
        assert all(mark["output_component"] == name for mark in (first, second))
        assert [mark["inherited_disk_intersection_sign"] for mark in (first, second)] == [-1, 1]
        for mark in (first, second):
            a, b = map(tuple, mark["edge"])
            assert twins[a] == b and b in cycles[name]
            assert 0 < mark["fraction_from_first_dart"][0] < mark["fraction_from_first_dart"][1]
        result[name] = {"negative_face_arc": indices, "positive_face_arc": tuple(reversed(indices))}

    # If D_j separates B_(j-1) from B_j, the fixed m lift runs in B_-1 and B_0.
    dot_chambers = (-1, 0)
    trefoil_chambers = (-1, 0)
    allowed_translations = sorted({c - d for c in trefoil_chambers for d in dot_chambers})
    offsets = [j - min(signs) for j in allowed_translations
               if set(n + j - min(signs) for n in signs) <= set(allowed_translations)]
    offset, = offsets
    translated = {n + offset: value for n, value in signs.items()}
    return {
        "oriented_face_arcs": result, "allowed_deck_translations": allowed_translations,
        "unique_offset_to_align_m_lift_with_marked_cut": offset,
        "selected_opposite_faces": {"deck_translate_of_U1": 1, "linking": translated[1]},
        "complementary_opposite_faces": {"deck_translate_of_U1": -1, "linking": translated[-1]},
    }


def main():
    for name, expected in INPUTS.items():
        assert sha256((BASE / name).read_bytes()).hexdigest() == expected, name
    lower = json.loads((BASE / "row1_lower_strip/receipt.json").read_bytes())
    access = json.loads((BASE / "row1_lower_access/receipt.json").read_bytes())["postband"]
    raw = lower["chart_in_raw_slots_and_inherited_printed_arrows"]
    read_pd = runpy.run_path(str(BASE / "row1_lower_strip_check/replay.py"))["read_pd"]
    twins, raw_cycles = read_pd(raw)
    assert len(raw["crossing_labels"]) == 128
    cycles = dict(zip(lower["ordered_components"], raw_cycles, strict=True))
    labels = {name: {dart[0] for dart in cycle} for name, cycle in cycles.items()}
    assert all(len(cycles[name]) == len(labels[name]) for name in ("U1", "U2"))
    assert labels["U1"].isdisjoint(labels["U2"])

    visits_by_label = defaultdict(list)
    for name in ("U1", "U2"):
        for entry in cycles[name]:
            visits_by_label[entry[0]].append((entry, name))
    signs = dict(zip(raw["crossing_labels"], raw["crossing_signs"], strict=True))
    base_level = 0
    level = base_level
    coefficients = Counter()
    crossing_sums = Counter()
    word = []
    for entry in cycles["m"]:
        label, slot = entry
        if label not in visits_by_label:
            continue
        (other_entry, other_name), = visits_by_label[label]
        assert other_entry[1] % 2 != slot % 2
        exponent = signs[label]
        crossing_sums[other_name] += exponent
        if slot % 2:
            continue
        generator = "a" if other_name == "U1" else "b"
        step = dict(trefoil_entry=entry, dot_entry=other_entry, generator=generator,
                    sign=exponent, level_before=level)
        if generator == "b":
            level += exponent
        else:
            coefficients[level] += exponent
        word.append(dict(step, level_after=level))
    assert level == base_level and len(word) == 30
    assert dict(crossing_sums) == {"U1": 0, "U2": 0}
    support = {n: c for n, c in sorted(coefficients.items()) if c}
    assert support == {-1: -1, 1: 1}
    span = max(support) - min(support)
    assert span == 2
    assert access["unsigned_counts_for_this_extension"] == [2, 2, 2, 1, 0]
    return {
        "packet": "SSR-E03co independent", "checkout": "31ec30b9b93e",
        "date": "2026-11-30 America/New_York", "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex", "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable", "input_sha256": INPUTS,
        "raw_printed_orientation": True, "crossings": len(raw["crossing_labels"]),
        "projected_dot_visits": {name: len(cycles[name]) for name in ("U1", "U2")},
        "mutual_dot_projection_crossings": 0, "dot_self_projection_crossings": [0, 0],
        "base_before_m_entry": cycles["m"][0], "b_exponent": level,
        "generators": {"a": "positive meridian of U1", "b": "positive meridian of U2"},
        "ordered_underpasses": word, "nonzero_coefficients": support, "support_span": span,
        "twice_linking_with_trefoil": crossing_sums,
        "marked_cut": cut_faces(lower, twins, cycles, support),
        "disk_count_order": access["component_order"],
        "starting_disk_counts": access["unsigned_counts_for_this_extension"],
        "framed_curves": lower["framed_attaching_curves"], "handle_counts": lower["handle_counts"],
        "closing_4_handle": lower["closing_4_handle"],
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
