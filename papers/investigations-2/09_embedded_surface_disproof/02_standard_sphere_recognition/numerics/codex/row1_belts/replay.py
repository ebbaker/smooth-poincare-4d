"""Replay two marked saddle meridian disks on the saved row-1 ribbon movie."""

from collections import Counter
import hashlib
import importlib.util
from importlib.metadata import version
import json
from pathlib import Path
import sys

import snappy
from spherogram.links import simplify
from spherogram.links.links_base import Crossing, CrossingStrand


HERE = Path(__file__).resolve().parent
MOVIE = HERE.parent / "row1_movie"
JOINT = HERE.parent / "row1_75" / "replay.json"
spec = importlib.util.spec_from_file_location("row1_movie", MOVIE / "replay.py")
movie = importlib.util.module_from_spec(spec)
sys.dont_write_bytecode = True
spec.loader.exec_module(movie)


def dart(crossing, slot):
    return CrossingStrand(crossing, slot % 4)


def by_label(link):
    return {c.label: c for c in link.crossings}


def dart_label(d):
    return [d.crossing.label, d.strand_index]


def chart(link):
    return movie.diagram(link)


def insert_transverse_circle(link, twist_label, first_slot):
    """Insert the boundary of a transverse disk in the chosen band section.

    In oriented local coordinates the two black arcs extend east from the
    twist crossing. The lower arc is first in counterclockwise order. On
    each arc the disk boundary first passes under, then over. Along the red
    curve the right pair of crossings goes north, the left pair south.
    """
    child = movie.copy_with_splits(link)
    twist = by_label(child)[twist_label]
    first_new = max(by_label(child)) + 1
    labels = range(first_new, first_new + 4)
    low_under, low_over, high_under, high_over = [Crossing(i) for i in labels]
    old_starts = [component[0] for component in child.link_components]
    for slot, under, over in (
        (first_slot, low_under, low_over),
        ((first_slot + 1) % 4, high_under, high_over),
    ):
        end, end_slot = twist.adjacent[slot]
        twist[slot] = under[3]
        under[1] = over[2]
        over[0] = end[end_slot]
    low_under[2] = high_under[0]
    low_over[1] = high_over[3]
    high_over[1] = high_under[2]
    low_under[0] = low_over[3]
    child.crossings.extend([low_under, low_over, high_under, high_over])
    for crossing in child.crossings:
        crossing._clear()
    child._orient_crossings([
        (s.crossing, (s.strand_index + 2) % 4) for s in old_starts
    ] + [(low_over, 1)])
    child._build_components(old_starts + [dart(low_over, 3)])
    child._check_crossing_orientations()
    assert child.is_planar()
    assert len(child.link_components) == len(link.link_components) + 1
    old = child.sublink(list(range(len(link.link_components))))
    mapping, = movie.chart_maps(old, link)
    marks = movie.transport_report(old, mapping)
    assert marks["component_images_and_arrow_multipliers"] == [
        [i, 1] for i in range(len(link.link_components))
    ]
    return child, list(labels)


def obstruction_faces(link, pure_faces, added, expected):
    """Report the actual full face through each available old corner."""
    out = []
    for face in pure_faces:
        witness = next((f for f in link.faces()
                        if face[0] in [dart_label(d) for d in f]), None)
        if witness is not None:
            recorded = [dart_label(d) for d in witness]
            out.append({
                "pure_face": face, "full_face": recorded,
                "inserted_circle_crossings_on_face": [d for d in recorded if d[0] in added],
                "recorded_move": expected,
            })
    return out


def attempt_fixed_path(decorated, added, saved):
    # The red component is always the highest indexed component even if one
    # of the old black components later splits from the full projection.
    states = []
    live = list(range(len(decorated.link_components)))
    isolated = []
    for index, step in enumerate(saved["search"]["moves"], 1):
        move = step["move"]
        if move[0] == "RIII":
            possible = any(
                [dart_label(d) for d in face] == move[1]
                for face in simplify.possible_type_III_moves(decorated)
            )
        else:
            trial = movie.copy_with_splits(decorated)
            removed, _ = simplify.reidemeister_I_and_II(trial, by_label(trial)[move[1]])
            possible = sorted(c.label for c in removed) == move[2]
        if not possible:
            return {
                "accepted_moves": states,
                "first_blocked_step": index,
                "face_comparison": obstruction_faces(
                    decorated, step["supporting_faces"], added, move
                ),
                "current_decorated_diagram": chart(decorated),
            }
        decorated, live, isolated = movie.apply_move(decorated, move, live, isolated)
        assert decorated.is_planar()
        # Moving the old strands must reproduce the stored shadow after
        # forgetting the marked circle. Keep even the already isolated slots.
        black = decorated.sublink(list(range(len(live) - 1)))
        assert len(black.crossings) == len(step["diagram"]["pd"])
        include = set(step["diagram"]["crossing_labels"])
        assert set(by_label(black)) == include
        assert black.unlinked_unknot_components + len(isolated) == len(step["isolated_components"])
        check_black_against_saved(black, step["diagram"])
        states.append({"move": move, "diagram": chart(decorated)})
    return {"accepted_moves": states, "first_blocked_step": None}


def check_black_against_saved(black, saved):
    if not black.crossings:
        return
    expected = snappy.Link(saved["pd"])
    for c, label in zip(expected.crossings, saved["crossing_labels"]):
        c.label = label
    same = next((m for m in movie.chart_maps(black, expected)
                 if all(a.label == b.label for a, (b, _) in m.items())), None)
    assert same is not None
    assert movie.transport_report(black, same)["component_images_and_arrow_multipliers"] == [
        [i, 1] for i in range(len(black.link_components))
    ]


def local_circle(link, twist_label, first_slot, saved, black_arrows):
    twist = by_label(link)[twist_label]
    slots = [dart(twist, first_slot), dart(twist, first_slot + 1)]
    assert len({s.oriented().crossing for s in slots}) == 2
    incident = [s.crossing.strand_components[s.strand_index] for s in slots]
    assert sorted(incident) == [0, 1]
    decorated, added = insert_transverse_circle(link, twist_label, first_slot)
    red = len(decorated.link_components) - 1
    linking = decorated.linking_matrix()[red]
    assert sorted(v for v in linking if v) == [-1, 1]
    circle_entries = decorated.link_components[red]
    assert len(circle_entries) == 4 and {c.label for c, _ in circle_entries} == set(added)
    mixed = [(c.strand_components[(s + 1) % 4], s % 2) for c, s in circle_entries]
    assert sorted(mixed) == [(0, 0), (0, 1), (1, 0), (1, 1)]
    return {
        "twist_crossing_label": twist_label,
        "disk_section_darts_and_far_ends": [
            [dart_label(s), dart_label(s.opposite())] for s in slots
        ],
        "intersections_by_output_component": dict(Counter(incident)),
        "oriented_disk_intersections_by_printed_output_component": linking[:-1],
        "oriented_disk_intersections_by_induced_output_component": [
            crossing * multiplier for crossing, multiplier in zip(linking[:-1], black_arrows)
        ],
        "red_component_entries": [dart_label(s) for s in circle_entries],
        "projection_of_disk_boundary": chart(decorated),
        "local_circle_framing": 0,
        "marked_trace": attempt_fixed_path(decorated, added, saved),
    }


def near_state(receipt):
    record = receipt["joint_near_state"]
    endpoint = record["endpoint"]
    link = snappy.Link(endpoint["pd"])
    for c, label in zip(link.crossings, endpoint["crossing_labels"]):
        c.label = label
    assert [c.sign for c in link.crossings] == endpoint["crossing_signs"]
    assert len(link.link_components) == 2 and link.linking_number() == 1.0
    assert receipt["lift_framing"] == 3
    by = by_label(link)
    dart_on_blocked_edge = dart(by[3], 2)
    crossings = []
    d = dart_on_blocked_edge.opposite()
    while d.crossing.label != 0:
        assert d.crossing.strand_components[d.strand_index] == 0
        assert d.crossing.strand_components[(d.strand_index+1)%4] == 1
        crossings.append([*dart_label(d), "over" if d.strand_index % 2 else "under"])
        d = dart(d.crossing, d.strand_index+2).opposite()
    assert dart_label(d) == [0, 0]
    assert crossings == record["intervening_mixed_crossings"]
    return {
        "boundary_linking_number": link.linking_number(),
        "boundary_core_framing": receipt["lift_framing"],
        "core_self_crossings": [
            [c.label, c.sign] for c in link.crossings if set(c.strand_components) == {1}
        ],
        "blocked_triangle": record["blocked_pure_triangle"],
        "mixed_crossings_on_its_seed_edge": crossings,
        "number_of_marked_core_darts_at_saddle_levels": None,
    }


def main():
    evidence = [MOVIE / f"stage_{i}.json" for i in (1, 2)] + [JOINT]
    stage1, stage2, joint = [json.loads(path.read_bytes()) for path in evidence]
    inputs, _, _, outputs = movie.certified_inputs()
    assert stage1["input"]["certificate_sha256"] == inputs["certificate_sha256"]
    assert stage2["input"]["certificate_sha256"] == inputs["certificate_sha256"]
    assert [json.loads(json.dumps(chart(l))) for l in outputs] == [
        stage1["start"], stage2["start"]
    ]

    # Use the side of each half-twist away from the first saved triangle
    # at that twist. Its section is supported on adjacent band sides.
    upper = local_circle(outputs[0], 17, 1, stage1, [-1, -1])
    lower = local_circle(outputs[1], 10, 1, stage2, [1, 1, 1])
    side1, = stage1["search"]["endpoint_maps"]
    assert side1["component_images_and_arrow_multipliers"] == [[0, 1], [1, -1]]
    assert stage1["search"]["induced_arrows_in_stored_intermediate"] == [-1, 1]
    assert stage1["search"]["induced_arrows_in_stage_2_start"] == [1, 1, 1]
    assert stage2["search"]["moves"][-1]["isolated_components"] == [1, 2, 0]
    print(json.dumps({
        "baseline": "3d3099cedac41a04c7dbf37a92a7baf257703224",
        "software": {"snappy": version("snappy"), "spherogram": version("spherogram")},
        "input_hashes": {path.name: hashlib.sha256(path.read_bytes()).hexdigest() for path in evidence},
        "certificate_sha256": inputs["certificate_sha256"],
        "cap_slots": [
            {
                "slot": slot,
                "stage_2_step_becomes_crossing_free": next(
                    i for i, m in enumerate(stage2["search"]["moves"], 1)
                    if slot in m["isolated_components"]
                ),
                "intermediate_ancestor": stage2["input"]["bands"][1]["witness"]
                ["output_component_sources_and_arrow_multipliers"][slot][0],
            }
            for slot in range(3)
        ],
        "upper_saddle": upper,
        "lower_saddle": lower,
        "marked_core_outer_collar": near_state(joint),
    }, indent=2))


if __name__ == "__main__":
    main()
