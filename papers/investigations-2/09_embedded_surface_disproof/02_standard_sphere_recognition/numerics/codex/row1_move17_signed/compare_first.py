#!/usr/bin/env python3
"""Compare the frozen signed and raw results for the first move-17 triangle."""

from fractions import Fraction
import json
from pathlib import Path

from replay import BASE, canonical, compare_chart, cycle, digest, incident_sites, read, reader


FIRST = Path(__file__).with_name("first.json")
PEER = BASE / "row1_move17_marked/word.json"


def material(edge, peer):
    assert edge["subedge"] == peer["role"]
    assert [(r["mark"], Fraction(r["fraction_from_path_start"]), r.get("intersection_sign"))
            for r in edge["names"]] == [
               (r["mark"], Fraction(*r["t"]), r.get("intersection_sign")) for r in peer["sites"]
            ]
    assert [(r["foot"], list(map(Fraction, r["closed_interval_from_path_start"])))
            for r in edge["closed_interval_pieces"]] == [
               (r["foot"], [Fraction(*q) for q in r["closed_interval"]]) for r in peer["closed_feet"]
            ]


def support(local, other):
    own = local["bigon"]
    assert own["side_lengths"] == other["side_lengths"]
    assert (own["interior_count"], own["distinct_exterior_count"]) == tuple(
        len(other[key]) for key in ("interior", "whole_edge_collar"))
    for convention in ("raw", "normalized"):
        assert [side[0][convention] for side in own["side_subedges"]] == other["corners"][convention]
        for our_side, their_side, normalized_side in zip(
            own["side_subedges"], other["rim"][convention], other["rim"]["normalized"], strict=True
        ):
            for our_row, their_row, normal in zip(our_side, their_side, normalized_side, strict=True):
                assert [our_row[convention], our_row[f"mate_{convention}"]] == their_row["directed_edge"]
                material(dict(incident_sites(normal["directed_edge"], local), subedge="rim"),
                         dict(their_row, role="rim"))
        for region, field in (("interior", "interior_faces"), ("whole_edge_collar", "side_neighbor_faces")):
            assert own[f"{convention}_{field}"] == sorted(
                canonical(cycle(map(tuple, row[convention]["face"]))) for row in other[region]
            )
    for our_side, their_side, their_sums in zip(
        own["side_signed_visits"], other["rim_visits"], other["signed_visit_sums"], strict=True
    ):
        pure_m, spec_m, pure_u, spec_u = our_side["signed_counts"]
        assert [spec_m, pure_m, spec_u, pure_u] == their_sums
        for ours, theirs in zip(our_side["visits"], their_side, strict=True):
            assert [ours[k] for k in ("crossing", "sign", "pure", "spectator")] == [
                theirs[k] for k in ("crossing", "sign", "pure_component", "spectator_component")
            ]
            for convention in ("raw", "normalized"):
                assert ours[f"incoming_pure_dart_{convention}"] == theirs[convention]["incoming_pure_dart"]
            assert ours["higher_strand"] == ("pure" if theirs["spectator_relative_to_pure"] == "below" else "spectator")
    for region in ("interior", "whole_edge_collar"):
        short = {tuple(map(tuple, r["raw_face"])): r for r in own["short_faces"] if r["region"] == region}
        for row in other[region]:
            face = cycle(map(tuple, row["raw"]["face"]))
            if len(face) in (2, 3):
                checked = short.pop(face)
                for k in ("legal_mixed_III", "legal_mixed_II", "components"):
                    assert checked[k] == row[k]
        assert not short

    rim = {tuple(r["raw"]) for side in own["side_subedges"] for r in side}
    interior = {tuple(d) for face in own["raw_interior_faces"] for d in face} - rim
    edges = {tuple(d): (tuple(e), a) for d, e, a in local["joint_signed_darts"]["raw"]}
    arcs = []
    assert all(d[0] in {r[0] for r in rim} for d in interior)
    for d in sorted(interior):
        mate, a = edges[d]
        assert mate in interior and abs(a) >= 3
        if a < 0:
            arcs.append(dict(closed=False, component={3: "m", 4: "gamma_u"}[-a], path_in_printed_direction=[[d, mate]]))
    assert sorted(map(canonical, arcs), key=lambda r: r["path_in_printed_direction"]) == sorted(
        other["interior_spectator_arcs_raw"], key=lambda r: r["path_in_printed_direction"])
    return len(arcs)


def main():
    signed, raw = read(FIRST), read(PEER)
    ours, = signed["steps"]
    theirs = raw["operation"]
    assert signed["retained_lineage"] == raw["retained_lineage"]
    assert ours["region"] == theirs["region"]
    assert ours["corner_signs"] == theirs["crossing_signs_in_support_order"]
    assert signed["inverse_on_all_saved_fields"] and theirs["exact_inverse_on_both_joint_conventions_and_material"]
    for convention in ("raw", "normalized"):
        modal = f"{convention}_support"
        assert ours[modal] == canonical(cycle(map(tuple, theirs["support"][convention])))
        assert ours[f"{convention}_inverse_support"] == canonical(cycle(map(tuple, theirs["inverse_support"][convention])))
        mapping = ours[f"full_local_dart_map_{convention}"]
        assert mapping == theirs["forward_dart_map_nonidentity_rows"][convention]
        assert sorted([b, a] for a, b in mapping) == theirs["inverse_dart_map_nonidentity_rows"][convention]
        for i, branch in enumerate(theirs["strand_subedge_correspondences"]):
            height = ours["signed_heights"][i]
            assert (height["component"], height["signed_arrow"], height["height"]) == (
                branch["component"], branch["signed_component"], branch["height"])
            for when in ("before", "after"):
                for a, b in zip(ours[f"material_{when}"][i], branch[convention][when], strict=True):
                    assert [a["edge"][f"{end}_{convention}"] for end in ("dart", "mate")] == b["directed_edge"]
                    material(a, b)
    arc_counts = []
    for own, other in zip(signed["levels"], raw["levels"], strict=True):
        link = reader.diagram(own["normalized_chart"])
        compare_chart(link, other["endpoint_normalized"], {})
        compare_chart(link, other["endpoint_raw"], dict(own["raw_to_normalized_slot_rotations"]))
        assert own["checked_darts"] == other["joint_darts"] == 348
        assert own["stage_1_index"] == other["stage_index"] == 15
        assert own["checked_pure_darts"] == other["pure_projection"]["checked_darts"] == 48
        assert other["pure_projection"]["matched_both_arrows"]
        for convention in ("raw", "normalized"):
            assert own["pure_projected_directed_twins"][convention] == other["pure_projection"][
                f"projected_{convention}_directed_twins"]
        assert own["marks"] == other["marks"]
        assert own["signed_invariants"] == other["signed_invariants"]
        for name, foot in own["attaching_intervals"].items():
            adjacent = other["lower_attaching_intervals"][name]
            assert foot == {k: adjacent[k] for k in foot}
            assert own["receiving_feet"][name]["pure_edge"] == adjacent["pure_edge_in_printed_direction"]
        arc_counts.append(support(own, other["move17_support"]))
    print(json.dumps(dict(
        signed_receipt_sha256=digest(FIRST), raw_receipt_sha256=digest(PEER),
        checked_joint_darts_per_convention=348, checked_joint_arrows=4,
        checked_pure_darts_per_convention=48, checked_pure_arrows=2,
        checked_names=21, checked_closed_intervals=2, inverse_support_and_full_dart_map_match=True,
        local_ordered_subedges_and_incidence_match=True, whole_edge_collar_and_visits_match=True,
        interior_spectator_arc_counts=arc_counts,
    ), indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
