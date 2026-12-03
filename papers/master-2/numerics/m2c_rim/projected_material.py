"""M2C-E38: exact marked replay of the selected projected height changes."""

from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
from itertools import pairwise
import json
from pathlib import Path
import subprocess
import sys

from outgoing_material import (
    INPUTS, OUTGOING, SOURCE, audit, check_station_geometry, checked_subdivisions,
    deletion_check, edge, interval,
)
from e111_joint_replay import check_chart, pin, remove, rotate, words_from
from e132_portal_replay import canonical_chart, shift, signs_of
from e148_pair_movie_replay import deletion
from three_dots import BASIS, read_chart, readings
from dotted_words import inverse, reduce_word


HERE = Path(__file__).resolve().parent
FAMILY_HASH = "4969fd191e35f480ef788ab5bad341bf3b26173b91862f7629e316bc83ab8d18"
JOINT_HASH = "fa53c73d1113ee9cb575241d10b4b0cb52f430b8c108d3700e82974297d5eefd"
DOT_HASH = "35c2c0e3a0d2238d978b42f91b40c97e42fa55def746e7029c3a1c93d27cd0dd"
SEWING = SOURCE.parent / "03_marked_disk_witnesses" / "numerics"
SEWING_HASH = "54e0189c9b7dba226657e6e1546a2de1007e80c28d54914857d3349c86a3d909"
MOVES_HASH = "6c7d4e876236092c27be752d637ed6a68cbf489615005cf6c8ab790d863afeaf"


def digest(record):
    return sha256(json.dumps(record, separators=(",", ":")).encode()).hexdigest()


def protected_edges(marked):
    protected = [row["raw_edge"] for row in marked["marked_material"].values()
                 if "raw_edge" in row]
    protected.extend(seam[join] for seam in marked["seams"].values()
                     for join in ("low_join", "high_join"))
    protected.extend(piece for rail in marked["old_rails"].values() for piece in rail)
    protected.append(marked["stationary_lower_foot"])
    return {frozenset(edge(piece)) for piece in protected}


def old_body_visits(words, marked):
    """Cut the original oriented trefoil and the physical zero-parallel."""
    foot = edge(marked["original_slide_foot"])
    parallel = edge(marked["auxiliary_parallel_cut"])
    slide = shift(words[3], foot[1])
    m_end = slide.index(rotate(foot[0], 2)) + 1
    copy_start = slide.index(parallel[1])
    copy_end = slide.index(rotate(parallel[0], 2)) + 1
    assert 0 < m_end < copy_start < copy_end < len(slide)
    return {"m": slide[:m_end], "parallel": slide[copy_start:copy_end]}


def stage_boxes(station, bodies, contacts, protected):
    """Read portal footprints from the four face-chord endpoints at each step."""
    departing = defaultdict(list)
    for face in station["projection_faces"]:
        boundary = {tuple(dart): i for i, dart in enumerate(face["boundary_slots"])}
        old_darts = {tuple(dart) for dart in face["face_darts"]}
        for step, lane, _, target, kind in face["chords"]:
            if kind == "high":
                slot = tuple(target)
                departing[step].append((lane, slot[0], boundary[slot], old_darts))

    walks = words_from(station["walks"])
    step = 0
    result = []
    footprints = defaultdict(list)
    for letter, gate in enumerate(station["gate_paths"], 1):
        for portal, dart in enumerate(gate["portal_darts"], 1):
            lanes, labels, boundary_indices, faces = zip(*sorted(departing[step]), strict=True)
            step += 1
            assert lanes == (0, 1, 2, 3)
            assert all(face == faces[0] and tuple(dart) in face for face in faces)
            indices = sorted(boundary_indices)
            assert indices == list(range(indices[0], indices[0] + 4))
            for lane, label in enumerate(labels):
                visit, = [d for d in walks[lane] if d[0] == label]
                assert visit[1] % 2 == 1
            for part, body in bodies.items():
                positions = {d[0]: i for i, d in enumerate(body)}
                if not set(labels) <= positions.keys():
                    continue
                indices = sorted(positions[c] for c in labels)
                visits = tuple(body[i] for i in indices)
                assert tuple(c for c, _ in visits) in (labels, labels[::-1])
                assert all(s % 2 == 0 for _, s in visits)
                edges, parameters = zip(*(contacts[d] for d in visits), strict=True)
                old_edge, = set(edges)
                assert 0 < parameters[0] < parameters[1] < parameters[2] < parameters[3] < 1
                footprints[old_edge].append((labels[0], parameters[0], parameters[-1]))
                if indices != list(range(indices[0], indices[0] + 4)):
                    continue
                if frozenset(old_edge) in protected:
                    continue
                result.append(dict(labels=labels, raw_body=part, E142_edge=old_edge,
                                   original_parameters=[(f.numerator, f.denominator)
                                                        for f in parameters],
                                   whisker_letter=letter, portal=portal, parent_face_dart=dart,
                                   directed_old_visits=visits))
        step += 2
    return sorted(result, key=lambda row: row["labels"]), footprints


def geometry(parent, family, words, marked):
    assert family["old_chart_sha256"] == parent["full_chart_sha256"]
    assert family["feet"] == marked["original_slide_foot"] == [[51, 1], [70, 0]]
    assert family["parallel_foot"] == marked["auxiliary_parallel_cut"] == [[143, 2], [144, 1]]
    contacts = {}
    for row in parent["edge_subdivisions"]:
        for _, t, (_, arriving) in row["segments"][:-1]:
            contacts[tuple(arriving)] = edge(row["old_edge"]), Fraction(*t)
    bodies = old_body_visits(words, marked)
    protected = protected_edges(marked)
    intervals = defaultdict(list)
    all_labels = set()
    earlier_footprints = {}
    footprint_gaps = []
    for name, station, frozen in zip(("U0", "R"), parent["stations"], family["stations"],
                                      strict=True):
        assert frozen["source"] == station["source_darts"]
        assert frozen["rail_sha256"] == digest(station["rails"])
        assert frozen["cap"] == station["cap_letter"]
        assert frozen["whisker"] == station["whisker"]
        boxes, footprints = stage_boxes(station, bodies, contacts, protected)
        assert json.loads(json.dumps(boxes)) == family[name]
        for row in boxes:
            assert all_labels.isdisjoint(row["labels"])
            all_labels.update(row["labels"])
            bounds = [Fraction(*p) for p in row["original_parameters"]]
            old_edge = row["E142_edge"]
            lo, hi = bounds[0], bounds[-1]
            intervals[old_edge].append((lo, hi))
            for earlier, a, b in earlier_footprints.get(old_edge, ()):
                gap = max(lo - b, a - hi)
                assert gap > 0, (row["labels"], earlier, old_edge)
                footprint_gaps.append(dict(second_box=row["labels"][0], first_box=earlier,
                                           edge=old_edge, gap=str(gap)))
        earlier_footprints = footprints
    assert all(b < c for ranges in intervals.values()
               for (_, b), (c, _) in pairwise(sorted(ranges)))
    return {name: len(family[name]) for name in ("R", "U0")}, footprint_gaps


def rotation(parent, joint, family):
    selected = joint["selected"]
    for name in ("R", "U0"):
        assert 1 <= len(selected[name]) <= 2
        assert all(box in family[name] for box in selected[name])
    labels = [c for boxes in selected.values() for box in boxes for c in box["labels"]]
    assert labels == joint["selected_labels"] and len(set(labels)) == len(labels)
    switched = set(labels)

    def transpose(dart):
        return rotate(dart, 1) if dart[0] in switched else dart

    chart = joint["full_chart"]
    words, signs = read_chart(chart)
    old_words, old_signs = read_chart(parent["full_chart"])
    assert words == tuple(tuple(map(transpose, word)) for word in old_words)
    assert signs == {c: -s if c in switched else s for c, s in old_signs.items()}
    mates, faces = check_chart(words, signs)
    old_mates, old_faces = check_chart(old_words, old_signs)
    assert mates == {transpose(a): transpose(b) for a, b in old_mates.items()}
    canonical_faces = {shift(face, min(face)) for face in faces}
    for face in old_faces:
        converted = tuple(map(transpose, face))
        assert shift(converted, min(converted)) in canonical_faces
    assert digest(chart) == joint["full_chart_sha256"]
    assert json.loads(json.dumps(canonical_chart(words, signs))) == chart
    signed_lanes = {}
    for boxes in selected.values():
        for box in boxes:
            lane_signs = [signs[c] for c in box["labels"]]
            assert lane_signs[0] == lane_signs[2] == -lane_signs[1] == -lane_signs[3]
            signed_lanes[box["labels"][0]] = lane_signs
    return mates, transpose, signed_lanes


def dotted_word(chart, parent, transpose):
    words, signs = read_chart(chart)
    group, cert, (knot, lower) = readings((words, signs), (0, 1, 2), tuple(BASIS))
    old = pin(HERE / "three_dots.json", DOT_HASH)["words"]
    m, l = tuple(old["M"]), tuple(old["L"])
    prefix = m[:32]
    assert knot["word"] == prefix + (1,) + inverse(prefix)
    assert lower["word"] == l

    def rail_word(rail):
        result = []
        for label, slot in map(transpose, map(tuple, rail)):
            if slot % 2 == 0 and label in group["over"]:
                image = cert["meridian_words"][group["over"][label]]
                result.extend(image if signs[label] == 1 else inverse(image))
        return reduce_word(result)

    rails = [tuple(map(rail_word, station["rails"])) for station in parent["stations"]]
    assert all(b == inverse(a) for a, b in rails)
    forward = reduce_word(rails[0][0] + rails[1][0])
    assert forward == tuple(parent["reduced_two_detour_word"])
    assert knot["word"] == reduce_word(m + forward + l + inverse(forward))
    return dict(relations=len(cert["relations"]), conjugator=prefix, K_from_70_0=knot["word"],
                lower_from_141_1=lower["word"], rails=rails, complete_forward=forward)


def deletion_controls(chart, parent, old_chart, stages, joint):
    single_axis = {}
    for index, (name, keep) in enumerate((
            ("R", (1, 2, 3, 4, 5)), ("U0", (0, 1, 3, 4, 5)))):
        station = parent["stations"][index]
        detached_labels = {c for rail in station["rails"] for c, _ in rail}
        retained_switches = {c for box in joint["selected"][name] for c in box["labels"]}
        assert retained_switches.isdisjoint(detached_labels)
        base, _ = deletion(parent["full_chart"], keep)
        projected, child_signs = deletion(chart, keep)
        retracted = remove(projected, detached_labels)
        base_retracted = remove(base, detached_labels)
        expected = tuple(tuple(rotate(d, 1) if d[0] in retained_switches else d for d in w)
                         for w in base_retracted)
        assert retracted == expected, name
        signs = signs_of(retracted)
        assert signs == {c: s for c, s in child_signs.items() if c not in detached_labels}
        check_chart(retracted, signs)
        single_axis[name] = dict(
            projected_crossings=len(child_signs), after_retracting_deleted_axis=len(signs),
            remaining_switches=sorted(retained_switches))
    assert deletion(chart, (0, 1, 2)) == deletion(parent["full_chart"], (0, 1, 2))
    both = deletion_check(chart, old_chart, stages, parent["deleted_pair_control"])
    return dict(single_axis=single_axis, both_axes=both)


def sewing():
    paths = pin(SEWING / "E02_moves" / "paths.json", MOVES_HASH)
    producer = SEWING / "E02_producer"
    receipt = pin(producer / "receipt.json", SEWING_HASH)
    process = subprocess.run([sys.executable, "-B", str(producer / "replay.py")],
                             check=True, capture_output=True, text=True)
    moves = subprocess.run([sys.executable, "-B", str(SEWING / "E02_moves" / "replay.py")],
                           check=True, capture_output=True, text=True)
    counts = {name: len(leg["steps"]) for name, leg in paths["legs"].items()}
    assert sorted(counts.values()) == [37, 41, 42, 62]
    return dict(physical_dual="-m", framing=3, terminal_map_replay=process.stdout.strip(),
                path_move_counts=counts, marked_move_replay=moves.stdout.splitlines(),
                terminal_maps=sorted(receipt["maps"]))


def main():
    parent = pin(HERE / "outgoing_chart.json", OUTGOING)
    family = pin(HERE / "projected_lift_freeze.json", FAMILY_HASH)
    joint = pin(HERE / "projected_joint_freeze.json", JOINT_HASH)
    assert joint["E31_file_sha256"] == family["E31_file_sha256"] == OUTGOING
    assert joint["family_file_sha256"] == FAMILY_HASH
    marked = pin(SOURCE / "e144_marked_gate.json", INPUTS["e144_marked_gate"])
    e142 = pin(SOURCE / "e142_trefoil_gate.json", INPUTS["e142_trefoil_gate"])
    positive, = [row["full_chart"] for row in e142["turns"] if row["core_turn"] == 1]
    old_words, old_signs = read_chart(positive)
    old_mates, _ = check_chart(old_words, old_signs)
    parent_words, parent_signs = read_chart(parent["full_chart"])
    parent_mates, _ = check_chart(parent_words, parent_signs)
    cuts = checked_subdivisions(parent, old_mates, old_signs, parent_mates)
    stages = check_station_geometry(parent, old_words, old_signs, parent_words,
                                    parent_signs, cuts)
    box_counts, footprint_gaps = geometry(parent, family, parent_words, marked)
    mates, transpose, lane_signs = rotation(parent, joint, family)
    chart = joint["full_chart"]
    result = audit(chart, cuts)
    original = audit(parent["full_chart"], cuts)
    assert result["material"] == original["material"]
    assert result["inverse"] == original["inverse"]
    assert result["linking"] == parent["linking"]
    assert result["self_writhes"] == parent["self_writhe"]
    assert result["crossings"] == 2164 and result["faces"] == 2166
    for dart in (parent["start_U1_just_after"], parent["positive_K_meridian_just_after"]):
        outgoing = rotate(tuple(dart), 2)
        assert mates[outgoing] == parent_mates[outgoing]
    assert parent["framed_attachings"] == {"slide": 3, "gamma_u": 0, "gamma_l": 0}
    controls = deletion_controls(chart, parent, positive, stages, joint)
    print(json.dumps(dict(task="M2C-E38", parent_receipt_sha256=OUTGOING,
                          family_receipt_sha256=FAMILY_HASH, joint_receipt_sha256=JOINT_HASH,
                          joint_chart_sha256=joint["full_chart_sha256"], admissible_boxes=box_counts,
                          separated_first_and_second_footprints=footprint_gaps,
                          chosen_boxes=joint["selected"], signs_in_lane_order_0_to_3=lane_signs,
                          station_geometry=stages, exact_dotted_word=dotted_word(chart, parent, transpose),
                          deletion_stages=controls, signed_sewing=sewing(),
                          framed_attachings=parent["framed_attachings"], **result),
                     separators=(",", ":")))


if __name__ == "__main__":
    main()
