#!/usr/bin/env python3
"""Check the separately frozen preparation receipts on the selected word."""

from fractions import Fraction
import json
from pathlib import Path

from replay import AFFINE, BASE, canonical, compare_chart, cycle, digest, read, reader, rename


HERE = Path(__file__).resolve().parent
SIGNED = HERE / "preparation.json"
PRODUCER_DIR = BASE / "row1_move17_preparation"
RAW = PRODUCER_DIR / "word.json"
OPERATIONS = PRODUCER_DIR / "operations.json"


def canonical_face(darts):
    return canonical(cycle(map(tuple, darts)))


def compare_affine(step, other, convention, when):
    is_inverse = when == "inverse"
    affine_step = dict(step, kind="mixed RII deletion") if step.get("literal_pure_II") else step
    local = AFFINE["material_pieces"](affine_step, convention, is_inverse)
    full_interval = (Fraction(0), Fraction(1))
    actual = {
        (start, source, end, target)
        for start, cases in local.items()
        for source, end, target in cases
        if len(cases) > 1 or source != full_interval or target != full_interval or start != end
    }
    expected = {
        (tuple(map(tuple, r["old_edge"])), tuple(Fraction(*q) for q in r["old_interval"]),
         tuple(map(tuple, r["new_edge"])), tuple(Fraction(*q) for q in r["new_interval"]))
        for r in other["affine_maps"][convention][when]
    }
    assert actual == expected, (step["raw_support"], convention, when, actual - expected, expected - actual)
    return len(actual)


def compare_foot(local, other):
    assert local["pure_edge"] == other["pure_edge_in_printed_direction"]
    assert local["joint_route_raw"] == other["raw_receiving_path"]
    assert local["joint_route_normalized"] == other["normalized_receiving_path"]


def compare_levels(ours, theirs):
    assert len(ours["steps"]) == len(theirs["steps"])
    sizes = []
    for i, (a, b) in enumerate(zip(ours["steps"], theirs["steps"], strict=True)):
        before, after = ours["levels"][i:i + 2]
        assert ours["operations"][i] == b["move"]
        assert a["raw_support"] == canonical_face(b["support_face_raw"])
        assert a["normalized_support"] == canonical_face(b["support_face_normalized"])
        assert a["region"] == b["support_region"]
        assert a.get("corner_signs", []) == [s for _, s in b["crossing_signs_before"]]
        assert before["rim_lengths"] == b["rim_before"]
        assert after.get("rim_lengths") == b["rim_after"]
        assert after["crossings"] == b["joint_crossings_after"]
        assert len(after["pure_projected_directed_twins"]["raw"]) == b["checked_projected_darts"]
        assert b["matched_projected_arrows"] == 2 and b["exact_signed_chart_and_material_inverse"]
        changed = [dict(old=x, new=y) for x, y in zip(before["marks"], after["marks"], strict=True) if x != y]
        assert changed == b["changed_material"]
        for name, foot in after["attaching_intervals"].items():
            peer = b["complete_feet_after"][name]
            assert foot == {k: peer[k] for k in foot}
            compare_foot(after["receiving_feet"][name], peer)
        if "inverse_birth" in a:
            inverse, peer = a["inverse_birth"], b["inverse_raw"]
            assert peer["kind"] == "birth"
            assert inverse["raw_face"] == canonical_face(peer["face"])
            assert inverse["ports_raw"] == peer["ports"]
            assert inverse["restored_labels"] == peer["labels"]
            assert [r[1] for r in inverse["raw_slot_rotations_relative_to_birth"]] == peer["slot_rotations"]
            assert list(map(Fraction, inverse["local_inverse_affine_cuts"])) == [Fraction(*q) for q in peer["cuts"]]
        else:
            assert a["raw_inverse_support"] == canonical_face(b["inverse_raw"]["face"])
        sizes.append(sum(compare_affine(a, b, chart, direct)
                         for chart in ("raw", "normalized") for direct in ("forward", "inverse")))
    return sizes


def compare_endpoint(signed, raw):
    end = signed["endpoint"]
    other = raw["endpoint"]
    assert end["stage_1_index"] == other["stage_1_index"] == 16
    assert end["crossings"] == other["joint_crossings"] == 109
    offsets = dict(end["raw_to_normalized_slot_rotations"])
    link = reader.diagram(end["normalized_chart"])
    compare_chart(link, other["endpoint_normalized"], {})
    compare_chart(link, other["endpoint_raw"], offsets)
    assert end["marks"] == other["marks"]
    assert end["signed_invariants"] == other["signed_invariants"]
    assert signed["literal_saved_move17"] and raw["literal_pure_II_completed"]

    target = signed["endpoint_stored_band_map"]
    peer = raw["signed_endpoint"]
    saved_to_joint = end["pure_projected_directed_twins"]["raw"]
    joint_lookup = {tuple(j): (s, a) for s, j, _, a in saved_to_joint}
    assert sorted(other["raw_to_pure"]) == sorted([j, s] for s, j, _, _ in saved_to_joint)
    expected = [
        (
            r["raw_joint_dart"], r["stage_1_index_16_dart"], r["stored_intermediate_dart"],
            r["joint_signed_arrow"], r["stored_signed_arrow"],
        )
        for r in peer["dart_correspondence"]
    ]
    actual = []
    for d, mapped, old_arrow, new_arrow in target["normalized_joint_to_stored"]:
        joint = rename(tuple(d), offsets, True)
        stage, arrow = joint_lookup[joint]
        assert arrow == old_arrow
        actual.append((list(joint), stage, mapped, old_arrow, new_arrow))
    assert len(actual) == peer["checked_darts"] == 40 and peer["checked_arrows"] == 2
    assert sorted(actual) == sorted(expected)
    for a, b in zip(target["band_slots"], peer["ordered_lower_feet"], strict=True):
        assert a["name"] == b["name"]
        assert [a["stored_band_slot"], a["stored_band_slot_mate"]] == b["stored_receiving_edge"]
        assert a["receiving_foot"]["pure_edge"] == b["stage_1_index_16_receiving_edge"]
        assert a["pure_interval"] == b["stored_closed_interval"]
        assert end["attaching_intervals"][a["name"]]["raw"] == b["complete_joint_foot"]


def main():
    signed, raw = read(SIGNED), read(RAW)
    assert signed["operations"] == read(OPERATIONS)
    assert signed["operation_list_sha256"] == digest(OPERATIONS)
    assert signed["inverse_on_all_saved_fields"] and signed["inverse_replays"] == len(signed["operations"])
    affine_sizes = compare_levels(signed, raw)
    compare_endpoint(signed, raw)
    inversion = signed["steps"][-1]["inverse_birth"]
    summary = dict(
        signed_receipt_sha256=digest(SIGNED), raw_receipt_sha256=digest(RAW), operation_list_sha256=digest(OPERATIONS),
        operations=len(affine_sizes), compared_affine_rows_by_step=affine_sizes,
        compared_both_chart_conventions_and_affine_directions=True,
        all_local_faces_signs_inverses_and_material_changes_match=True,
        checked_endpoint_joint_darts_per_convention=signed["endpoint"]["checked_darts"], checked_joint_arrows=4,
        checked_endpoint_named_points=21, checked_endpoint_complete_feet=2,
        checked_pure_darts_and_stored_correspondence=40, checked_pure_arrows=2,
        inverse_pure_II_face_raw=inversion["raw_face"], inverse_pure_II_raw_ports_over_then_under=inversion["ports_raw"],
        stored_lower_band_slots=[r["stored_band_slot"] for r in signed["endpoint_stored_band_map"]["band_slots"]],
    )
    print(json.dumps(summary, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
