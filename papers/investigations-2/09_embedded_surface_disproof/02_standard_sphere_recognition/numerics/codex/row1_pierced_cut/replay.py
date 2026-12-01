"""Replay the two component linkings of the fixed pierced-bigon boundary."""

from hashlib import sha256
import json
from pathlib import Path


BASE = Path(__file__).resolve().parents[1]
INPUTS = {
    "row1_move4_face_replay/receipt.json": "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    "row1_cap2_upper_disk/receipt.json": "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    "row1_lower_strip/receipt.json": "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    "../../../research-progress/handoffs/REQUEST_SSR_E03_PIERCED_20261201.md": "b86b17e782399444782188bce49d3200f755833db889e7f48475ac18ff662bd1",
}


def interval(cycle, start, end, direction=1):
    index = cycle.index(start)
    stop = (direction * (cycle.index(end) - index)) % len(cycle)
    return [cycle[(index + direction * offset) % len(cycle)] for offset in range(1, stop)]


def contacts(first, second, signs, direction=1):
    return [(a[0], "over" if a[1] % 2 else "under", direction * signs[a[0]])
            for a in first for b in second if a[0] == b[0] and a[1] % 2 != b[1] % 2]


def linking(rows):
    over, under = (sum(sign for _, height, sign in rows if height == key)
                   for key in ("over", "under"))
    assert over == under
    return over


def inverse(word):
    return [(letter, -exponent) for letter, exponent in reversed(word)]


def reduction(word):
    stack = []
    for letter, exponent in word:
        if stack and stack[-1] == (letter, -exponent):
            stack.pop()
        else:
            stack.append((letter, exponent))
    return stack


def main():
    source, disk_source, endpoint_source, _ = (BASE / source for source in INPUTS)
    for name, digest in INPUTS.items():
        assert sha256((BASE / name).read_bytes()).hexdigest() == digest, name

    chart = json.loads(source.read_bytes())["spherogram_endpoint"]
    disk_record = json.loads(disk_source.read_bytes())["full"]
    disk = disk_record["witnesses"][0]
    endpoint = json.loads(endpoint_source.read_bytes())
    dot, rim, trefoil, _ = [list(map(tuple, cycle))
                           for cycle in chart["component_entries_by_live_slot"]]
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    heights = {tuple(dart): value for dart, value in disk["heights"]}
    marks = {row["name"]: row for row in endpoint["material"]}
    punctures = {}
    for number, component, local, sign in (
        (2, "I0", "U1", -1), (3, "I0", "U1", 1),
        (5, "m", "m", -1), (6, "m", "m", 1),
    ):
        hit = disk["punctures"][number - 1]
        edge = tuple(map(tuple, hit["edge"]))
        assert (hit["component"], hit["sign"], hit["parameter"]) == (component, sign, [1, 2])
        assert tuple(heights[dart] for dart in edge) == (1, -1)
        mark = marks[f"disk-{number}"]
        assert (mark["output_component"], mark["inherited_disk_intersection_sign"]) == (local, sign)
        punctures[number] = edge

    def material(cycle, start, end):
        return interval(cycle, punctures[start][0], punctures[end][1])

    alpha = material(dot, 2, 3)
    plus = material(trefoil, 6, 5)
    minus = material(trefoil, 5, 6)
    assert len(plus) + len(minus) == len(trefoil)
    assert set(plus).isdisjoint(minus)

    # Forward connectors give the opposite-face calculation. The two alpha
    # visits at spoke 11 are in opposite directions and under the same collar.
    forward = interval(rim, (4, 0), (11, 1))
    positive_collar = interval(rim, (46, 1), (3, 3))
    forward_terms = (
        contacts(alpha, plus, signs) + contacts(forward, plus, signs)
        + contacts(alpha, positive_collar, signs) + contacts(forward, positive_collar, signs)
    )
    assert forward_terms == [(5, "over", 1), (17, "under", 1), (45, "over", 1),
                             (11, "under", -1), (0, "over", -1)]
    forward_terms.append((11, "under", 1))
    positive_link = linking(forward_terms)

    # In the uncut complement the reverse collar and the two dot spokes have
    # the indicated signed contacts with m. Other visits disappear on deletion.
    reverse = interval(rim, (4, 0), (11, 1), -1)
    reverse_terms = contacts(alpha, trefoil, signs) + contacts(reverse, trefoil, signs, -1)
    assert reverse_terms == [(18, "under", -1), (5, "over", 1), (17, "under", 1),
                             (8, "over", -1), (20, "under", -1), (3, "over", -1),
                             (22, "over", 1), (2, "under", 1), (12, "over", 1),
                             (48, "over", 1), (34, "over", -1), (47, "over", -1)]
    total_old = linking(reverse_terms)
    negative_link = total_old - positive_link

    # A positive meridian about m at either D^- endpoint is a positive
    # meridian of the negative-side arc, whose orientation is 5 -> 6.
    track = [("Y", 1), ("Y", 1), ("X", -1), ("Y", -1), ("X", 1)]
    exponents = {name: sum(exponent for letter, exponent in track if letter == name)
                 for name in ("X", "Y")}
    pushed = (positive_link, negative_link + sum(exponents.values()))
    assert (positive_link, negative_link, total_old, pushed) == (1, -1, 0, (1, 0))
    assert (len(marks), endpoint["with_belt_crossing_count"], endpoint["handle_counts"]) == (
        21, 128, [1, 3, 3, 0, 1])

    # Read the two extra rim undercrossings in the unreduced exterior and
    # check the sign of the relation that brings WY to the cut-side meridian.
    assert (11, 0) in alpha and (17, 0) in alpha and (17, 3) in plus
    assert 17 not in disk_record["interior_crossings"] and all(label != 17 for label, _ in rim)
    assert (11, 1) in interval(rim, (20, 0), (2, 0))
    assert (0, 1) in interval(rim, (20, 0), (2, 0))
    assert (18, 1) in interval(trefoil, (46, 0), (47, 0))
    assert (20, 3) in interval(trefoil, (12, 0), (3, 0))
    assert (2, 1) in interval(trefoil, (22, 0), (46, 0))
    assert (46, 1) in interval(rim, (20, 0), (2, 0))
    assert signs[46] == signs[11] == signs[0] == -1 and signs[17] == 1

    # The relation at 46 is E = B X B^-1. The word for WY equals the
    # positive meridian F at 17 based via alpha's approach B^-1 E^-1.
    W = [("B", -1), ("E", -1), ("F", 1), ("A", -1), ("B", 1), ("X", 1)]
    Y = [("X", -1), ("B", -1), ("A", 1), ("B", 1), ("X", 1)]
    approach = W[:2]
    e_word = [("B", 1), ("X", 1), ("B", -1)]

    def apply_46(word):
        expanded = []
        for letter, exponent in word:
            if letter == "E":
                expanded.extend(e_word if exponent == 1 else inverse(e_word))
            else:
                expanded.append((letter, exponent))
        return reduction(expanded)

    assert apply_46(W + Y) == apply_46(approach + [("F", 1)] + inverse(approach))
    assert apply_46(approach) == [("X", -1), ("B", -1)]
    return {
        "task": "SSR-E03cu",
        "baseline": "6945e9e9c890",
        "input_sha256": INPUTS,
        "postband_punctures": {number: marks[f"disk-{number}"] for number in punctures},
        "negative_dot_material_2_to_3": alpha,
        "positive_trefoil_material_6_to_5": plus,
        "negative_trefoil_material_5_to_6": minus,
        "forward_terms_with_positive_closure": forward_terms,
        "reverse_terms_with_whole_trefoil": reverse_terms,
        "opposite_face_linking_connectors_forward_and_reverse": positive_link,
        "reverse_linking_before_push_positive_negative_full": (positive_link, negative_link, total_old),
        "push_time_order": track,
        "push_exponents": exponents,
        "pushed_linking_positive_negative": pushed,
        "three_hit_allocations_positive_plus_minus_negative_plus_minus": [(2, 1, 0, 0), (1, 0, 1, 1)],
        "reverse_word_in_rim_and_trefoil_group": W,
        "single_Y_turn": Y,
        "approach_to_crossing_17": approach,
        "single_Y_boundary_as_based_positive_meridian": apply_46(W + Y),
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
