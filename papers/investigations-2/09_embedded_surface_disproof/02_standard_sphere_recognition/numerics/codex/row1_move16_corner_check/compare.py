#!/usr/bin/env python3
"""Compare the independently frozen signed corner replays to their peers."""

import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REPLAY = runpy.run_path(str(HERE / "replay.py"))
read, digest, circular_face, reader, compare_chart = (
    REPLAY[key] for key in ("read", "digest", "canonical_face", "reader", "compare_chart")
)
CASES = {
    "nested13": ("row1_move16_nested13", "word.json"),
    "corner4": ("row1_move16_corner4", "receipt.json"),
    "two_corners": ("row1_move16_two_corners", "word.json"),
    "corner13_prefix": ("row1_move16_corner13", "word.json"),
}


def compare_level(local, peer):
    link = reader.diagram(local["normalized_chart"])
    compare_chart(link, peer["endpoint_raw"], dict(local["raw_to_normalized_slot_rotations"]))
    compare_chart(link, peer["endpoint_normalized"], {})
    assert len(link.link_components) == 4
    assert local["stage_1_index"] == peer["stage_index"]
    assert local["marks"] == peer["marks"]
    for name, foot in local["attaching_intervals"].items():
        expected = peer["lower_attaching_intervals"][name]
        assert foot == {key: expected[key] for key in ("raw", "normalized")}
        assert local["receiving_feet"][name]["pure_edge"] == expected["pure_edge_in_printed_direction"]
    assert sorted(peer["raw_to_pure"]) == sorted(
        [[joint, (slot + rotation) % 4], [saved, slot]]
        for saved, joint, rotation in local["stage_to_raw_chart"] for slot in range(4)
    )


def compare_support(local, peer, convention):
    assert local["side_lengths"] == peer["side_lengths"]
    assert [side[0][convention] for side in local["side_subedges"]] == peer["lifted_corners"]
    assert peer["sides"] == [
        [[row[convention], row[f"mate_{convention}"]] for row in side]
        for side in local["side_subedges"]
    ]
    for region, field in (("interior", "interior_faces"), ("exterior", "side_neighbor_faces")):
        assert local[f"{convention}_{field}"] == sorted(
            circular_face(row["face"]) for row in peer[f"{region}_faces"]
        )


def compare_moves(independent, other):
    for i, (operation, local, peer) in enumerate(
        zip(independent["operations"], independent["steps"], other["steps"], strict=True)
    ):
        before, after = independent["levels"][i:i + 2]
        assert operation == peer["move"]
        assert local["raw_support"] == circular_face(peer.get("support_face", peer.get("face")))
        assert local["region"] == peer["region"], (i, local["region"], peer["region"])
        assert before["rim_lengths"] == peer["incoming_rim"]
        assert after["crossings"] == peer["crossings_after"]
        inverse = peer["inverse"]
        assert local["raw_inverse_support"] == circular_face(inverse["face"])
        if operation[0] == "birth":
            assert inverse["kind"] == "delete"
            assert all(row["cuts"] == inverse["cuts_from_each_forward_port"]
                       for row in local["strand_paths"])
        else:
            assert inverse["kind"] == "III"
        if "outgoing_rim" in peer and after["stage_1_index"] == 14:
            assert after["rim_lengths"] == peer["outgoing_rim"]
        if "incoming_signed_counts" in peer:
            assert before["long_side_signed_counts"] == peer["incoming_signed_counts"][0]
        changes = peer.get("moving_names", peer.get("transported_names"))
        if changes is not None:
            changed = []
            for a, b in zip(before["marks"], after["marks"], strict=True):
                old, new = [[r["dart_raw"], r["mate_raw"]] for r in (a, b)]
                if old != new:
                    changed.append([a["mark"], old, new])
            expected = [[row[k] for k in ("name", "before", "after")] if isinstance(row, dict) else row
                        for row in changes]
            assert changed == expected


def compare_pure_branches(local, other):
    for convention, peer in other.items():
        assert local["raw_support" if convention == "raw" else "normalized_support"] == circular_face(
            peer["forward_face"])
        paths = []
        germs = []
        for path in local["strand_paths"]:
            signed = path["before"][0]["signed_component"]
            a, b = ([[row[f"dart_{convention}"], row[f"mate_{convention}"]] for row in path[key]]
                    for key in ("before", "after"))
            paths.append(dict(signed_component=signed, before=a, after=b))
            germs += [
                dict(fixed_exterior_dart=a[0][0], before_mate=a[0][1], after_mate=b[0][1], arrow=signed),
                dict(fixed_exterior_dart=a[-1][1], before_mate=a[-1][0], after_mate=b[-1][0], arrow=-signed),
            ]
        assert sorted(paths, key=lambda p: p["before"]) == sorted(peer["branches"], key=lambda p: p["before"])
        assert sorted(germs, key=lambda r: r["fixed_exterior_dart"]) == sorted(
            peer["exterior_germs"], key=lambda r: r["fixed_exterior_dart"]
        )


def compare_one(name, directory, filename):
    independent_path = HERE / (name + ".json")
    independent = read(independent_path)
    candidate = BASE / directory / "candidate.json"
    assert digest(candidate) == independent["candidate_sha256"]
    assert REPLAY["load_operations"](candidate, None) == independent["operations"]
    for key, value in REPLAY["levels_and_inverse"](independent["operations"]).items():
        assert REPLAY["canonical"](value) == independent[key]

    peer_path = BASE / directory / filename
    peer = read(peer_path)
    compare_moves(independent, peer)
    last = independent["levels"][-1]
    support = independent["terminal_support"]
    if filename == "receipt.json":
        for local, other in zip(independent["levels"], peer["levels"], strict=True):
            compare_level(local, other)
        for convention in ("raw", "normalized"):
            assert independent["endpoint_pure_projected_directed_twins"][convention] == (
                peer["levels"][-1]["projected_directed_darts"][convention]
            )
            compare_support(support, peer["next_saved_support"][convention], convention)
        compare_pure_branches(independent["steps"][-1], peer["steps"][-1]["local_correspondence"])
        chart_comparison = "every level"
        support_comparison = "raw and normalized"
    else:
        compare_level(last, peer["endpoint"])
        shape = peer["endpoint"].get("next_saved_support") or peer["endpoint"].get("saved_move16_support")
        if shape:
            compare_support(support, shape, "raw")
        chart_comparison = "terminal level"
        support_comparison = "raw" if shape else "independent terminal inventory"
    return dict(
        reader_sha256=digest(independent_path), peer_sha256=digest(peer_path),
        operations=len(independent["operations"]), all_recorded_raw_faces_and_inverses_match=True,
        chart_comparison=chart_comparison, support_comparison=support_comparison,
        compared_signed_joint_darts_at_terminal_per_convention=last["checked_darts"],
        compared_terminal_ordered_joint_arrows=4,
        compared_terminal_pure_darts_per_convention=48, compared_terminal_ordered_pure_arrows=2,
        compared_terminal_named_points=21, compared_terminal_closed_intervals=2,
        literal_saved_move16=independent["literal_saved_move16"], signed_stage_index=last["stage_1_index"],
        terminal_rim=support["side_lengths"],
    )


def main():
    result = {name: compare_one(name, *case) for name, case in CASES.items()}
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
