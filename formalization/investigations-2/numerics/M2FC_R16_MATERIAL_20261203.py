"""Literal station-four movie and peripherals for the untied B43 placement.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Bounded formal 03 R16 / owner 19 R09 E01 on 2bf2fe8f26d5. Independent
serving and effort telemetry unavailable. See the owner return for geometry.
"""

import argparse
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from hashlib import sha256
import json
from pathlib import Path

from M2FC_B48_FRAMED_LONGITUDE_20261203 import AMBIENT_TAPE, build_word
from M2FC_B48_LITERAL_20261203 import (
    LEAD_RECEIPT, OLD_LIFT_FILE, SCIENCE, STATION_PREFIX, audit, old_export,
    read_assignment,
)
from M2FC_B49_STATION_FOUR_20261203 import DISK_WORDS, disk_markings
from m2c_b44_exterior import PlanarDiagram, Presentation, read_charts
from m2c_e64_peripheral import diagram_and_tape, inverse_text, presentation, reduce_text
from m2c_e80_replay import IDENTITY, INDEX, PALETTE, digest, one_line, order, word_image

STATION = 4
STATION_NAME = f"station {STATION}"
RAIL_A, RAIL_B = 1348, 1349
FIRST_INSERTED = 1350
FIRST_INSERTED_ROW = 1317
DISK_WORD = [RAIL_B, RAIL_A]
SIGNED_ROWS = {
    1: [[-1350, 1349, 1348, -1349], [-1351, 1350, 1349, -1350]],
    -1: [[-1350, -1348, 1349, 1348], [-1351, -1350, 1348, 1350]],
}


def physical_prefix(charts, band):
    """Solve the old edge-two projection and check its clearance on the splice."""
    denominator = charts["xy_denominator"]
    width = Fraction(2) ** charts["ribbon_halfwidth_power_of_two"]
    radius = Fraction(2) ** -12
    assert denominator == 32768 and width == Fraction(2) ** -64
    assert band["vertices_xy"][:3] == [[0, -2 * denominator], [0, -denominator],
                                       [-denominator // 2, -denominator]]
    stationary = {"L": (-Fraction(1, 16), -2), "R": (0, -2), 0: (-1, 0), 1: (1, 0)}
    stationary.update((row["station"] + 1, tuple(Fraction(x, denominator) for x in row["foot_xy"]))
                      for row in charts["bands"])
    z = Fraction(31, 64)
    # This log-odds bound implies 1/3 < H(z) < 2/3 on the entire splice.
    assert 0 < 1 / z - 1 / (1 - z) < Fraction(1, 2)
    assert all(not -Fraction(1, 3) - radius <= x <= -Fraction(1, 6) + radius
               for x, _ in stationary.values())
    events = []
    for rail, offset in (("A", -width), ("B", width)):
        for track, (x, y) in stationary.items():
            phase = 2 * (offset - x)
            if 0 < phase < 1:
                assert phase < Fraction(1, 3) and y < -1
                events.append((phase, [rail, track, -1]))
    assert [phase for phase, _ in sorted(events)] == [2 * width, Fraction(1, 8) - 2 * width,
                                                     Fraction(1, 8) + 2 * width]
    return [row for _, row in sorted(events)]


def reconstruct(exported, turn=1):
    """Read the turn support, replay the entire outside movie and track both holes."""
    assert turn in (0, *SIGNED_ROWS)
    old = exported["marked"]
    charts = read_charts()
    band = charts["bands"][STATION - 1]
    assert (band["station"], band["donor"], band["sign"]) == (4, 2, 1)
    assert band["time_ends_over_256"] == [8, 9] and band["foot_xy"] == [2052, 2048]
    assert len(band["vertices_xy"]) - 1 == 183
    disks = disk_markings(old, charts)
    assert disks[-1]["midpage_time"] == "977/31232" and disks[-1]["word"] == DISK_WORD
    source = old["movie"]
    (index,) = (i for i, row in enumerate(source) if row[:2] == ["crossings", STATION_NAME])
    kind, name, events = source[index]
    assert events[:3] == physical_prefix(charts, band) == STATION_PREFIX
    assert events[3:5] == [[0, "A", 1], [0, "B", 1]]

    # d xi/ds = 2*pi*turn*eta, and eta=+b on the high rail at each event.
    high_rails = ("A", "B") if turn > 0 else ("B", "A")
    additions = []
    if turn:
        high, low = high_rails
        additions = [[high, low, turn], [low, high, turn]]
    changed = [kind, name, events[:3] + additions + events[3:]]
    movie = source[:index] + [changed] + source[index + 1:]
    tracks = range(31)
    rows, fillings, root, refilling = presentation(movie, tracks)
    pd, hole_edges, root_edge, tape, _ = diagram_and_tape(movie, tracks)

    # Cross-check the signed reader with a second compilation of the same movie.
    group, diagram = Presentation(tracks), PlanarDiagram(tracks)
    first = None
    for event, *args in movie:
        if event == "crossings":
            for j, crossing in enumerate(args[1]):
                if args[0] == STATION_NAME and j == 3:
                    first = len(group.relators)
                    assert [group.current["B"], group.current["A"]] == DISK_WORD
                    assert len(group.names) + 1 == FIRST_INSERTED
                group.crossing(*crossing)
                diagram.crossing(*crossing)
        else:
            getattr(group, event)(*args)
            getattr(diagram, event)(*args)
    group.finish()
    diagram.finish()
    assert (rows, fillings, root) == (group.relators, group.fillings, group.meridian)
    assert (pd, hole_edges) == (diagram.pd, diagram.hole_edge_labels)
    assert root == old["root_meridian"] == 32
    assert list(map(len, fillings)) == [1494, 193]
    assert len(rows) == len(group.names) == len(refilling) == 16281 + len(additions)
    assert Counter(map(len, rows)) == {2: 61, 4: 16220 + len(additions)}
    assert len(pd) == 16220 + len(additions)
    assert first == FIRST_INSERTED_ROW - 1 and rows[:first] == old["movie_relators"][:first]
    assert rows[first - 3:first] == disks[-1]["preceding_signed_rows"]
    if turn:
        assert rows[first:first + 2] == SIGNED_ROWS[turn]
        a, b = (1350, 1351) if turn > 0 else (1351, 1350)
        old_hole_label = old["movie_relators"][first][2]
        assert rows[first + 2:first + 4] == [[-1352, a, old_hole_label, -a],
                                             [-1353, b, 1352, -b]]
        names = old["generator_names"]
        inserted = [f"crossing {high}/{low}" for high, low, _ in additions]
        assert group.names == names[:RAIL_B] + inserted + names[RAIL_B:]
        assert all(new != restored for new, restored in zip(fillings, old["inverse_product_longitudes"], strict=True))
    assert len(tape) == 1687 and sha256(tape.encode()).hexdigest() == AMBIENT_TAPE
    assert reduce_text(tape) == "y"

    marked = {"initial_holes": [1, 2], "root_meridian": root, "generator_names": group.names,
              "movie_relators": rows, "inverse_product_longitudes": fillings, "movie": movie}
    if not turn:
        assert marked == old and pd == exported["PD"]
    longitude, writhe = build_word(marked)
    assert writhe == -28 + 2 * turn
    assert len(longitude) + writhe == 14533 + len(additions)
    pushoff_tape = "".join(refilling[i] if i > 0 else inverse_text(refilling[-i]) for i in longitude)
    assert pushoff_tape == tape
    geometry = {
        "station": STATION,
        "midpage_time": disks[-1]["midpage_time"],
        "disk_word": DISK_WORD,
        "PD_sha256": digest(pd),
        "PD_hole_edges_xy": hole_edges,
        "PD_root_edge": root_edge,
        "movie_arity": dict(sorted(Counter(map(len, rows)).items())),
        "first_changed_rows_1_based": list(range(first + 1, first + 1 + len(additions))),
        "first_changed_rows": rows[first:first + len(additions)],
        "next_rows": rows[first + len(additions):first + len(additions) + 2],
        "hole_word_lengths": list(map(len, fillings)),
        "hole_word_sha256": list(map(digest, fillings)),
        "blackboard_length": len(longitude) + writhe,
        "blackboard_meridional_degree": writhe,
        "framed_word_length": len(longitude),
        "framed_word_sha256": digest(longitude),
        "native_framed_longitude_after_meridional_refilling": reduce_text(tape),
        "longitude_refilling_tape_sha256": AMBIENT_TAPE,
    }
    return marked, geometry, longitude, pd


@lru_cache(maxsize=1)
def _restored_export():
    return old_export()


@lru_cache(maxsize=3)
def _readback(turn):
    return reconstruct(_restored_export(), turn)


def marked_presentation(turn=1):
    """Return the marked presentation on the selected signed station-four tape."""
    return _readback(turn)[0]


def framed_word(turn=1):
    """Return the signed, upward-root-based zero-framed longitude word."""
    return _readback(turn)[2]


def audit_candidate(marked, colors):
    """Read a compact assignment through every literal row, then both peripherals."""
    report, lift = audit(marked, colors)
    values = dict(enumerate((PALETTE[index] for index in lift), 1))
    longitude, _ = build_word(marked)
    meridian = marked["root_meridian"]
    axis = word_image(DISK_WORD, values)
    longitude_value = word_image(longitude, values)
    report.update(axis=one_line(axis), axis_index=INDEX[axis], axis_order=order(axis),
                  axis_inverse_index=INDEX[word_image([-RAIL_A, -RAIL_B], values)],
                  positive_local_knot_meridian_ranks=[INDEX[values[RAIL_A]],
                                                       INDEX[word_image([-RAIL_B], values)]],
                  knot_longitude=one_line(longitude_value), knot_longitude_index=INDEX[longitude_value],
                  knot_longitude_order=order(longitude_value),
                  knot_peripherals_commute=(word_image([meridian] + longitude, values)
                                            == word_image(longitude + [meridian], values)))
    report["disks"] = []
    for word in DISK_WORDS:
        image = word_image(word, values)
        report["disks"].append({"word": word, "rank": INDEX[image], "value": one_line(image),
                                "order": order(image)})
    if not report["failed_movie_relators_1_based"] and report["inverse_product_longitudes"] == [0, 0]:
        assert report["knot_peripherals_commute"]
    rows = marked["movie_relators"]
    if rows[FIRST_INSERTED_ROW - 1:FIRST_INSERTED_ROW + 1] == SIGNED_ROWS[1]:
        previous = lift[FIRST_INSERTED - 1]
        values[FIRST_INSERTED] = PALETTE[(previous + 1) % len(PALETTE)]
        mutation_failures = [i for i, word in enumerate(rows, 1) if word_image(word, values) != IDENTITY]
        assert FIRST_INSERTED_ROW in mutation_failures
        report["mutated_generator"] = {
            "name": FIRST_INSERTED,
            "palette_before": previous,
            "palette_after": INDEX[values[FIRST_INSERTED]],
            "ordered_lift_sha256": digest([INDEX[g] for g in values.values()]),
            "added_movie_failures": sorted(set(mutation_failures) - set(report["failed_movie_relators_1_based"])),
            "hole_slope_values_after_mutation": [INDEX[word_image(word, values)]
                                                for word in marked["inverse_product_longitudes"]],
        }
    return report, lift


def saved_assignments():
    raw = (SCIENCE / "m2c_b46_two_lifts.json").read_bytes()
    assert sha256(raw).hexdigest() == OLD_LIFT_FILE
    previous = json.loads(raw)
    return [previous["assignment"], previous["independent_lift"]["assignment"], read_assignment(LEAD_RECEIPT)]


def read_candidate(path):
    data = json.loads(Path(path).read_text())
    if isinstance(data, dict):
        for key in ("search", "attempts"):
            if key in data:
                (row,) = (row for row in data[key] if "assignment" in row)
                return row["assignment"]
    return read_assignment(path)


def run(candidates):
    slices = {k: _readback(k) for k in (0, 1, -1)}
    restored, positive, negative = (slices[k][0] for k in (0, 1, -1))
    controls = []
    for i, colors in enumerate(saved_assignments() + candidates):
        reports = [audit_candidate(marked, colors)[0] for marked in (restored, positive, negative)]
        before, after, signed_error = reports
        if i < 3:
            assert not before["failed_movie_relators_1_based"] and before["inverse_product_longitudes"] == [0, 0]
            assert before["positive_meridian_order"] == 3 and before["image_order"] == 60
            assert before["axis_order"] == (5 if i < 2 else 3)
            assert all(report["failed_movie_relators_1_based"] or any(report["inverse_product_longitudes"])
                       for report in (after, signed_error))
        controls.append({"assignment_sha256": digest(colors), "restoration": before,
                         "positive_test": after, "negative_signed_control": signed_error})
    entries = {str(turn): {"marked_sha256": digest(marked), **geometry}
               for turn, (marked, geometry, _, _) in slices.items()}
    return {"slices": entries, "old_compact_lifts": controls[:3], "supplied_candidates": controls[3:]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--candidate", type=Path, action="append", default=[],
                        help="JSON compact assignment or search receipt with one assignment")
    parser.add_argument("--verify", type=Path, help="compare this replay with its saved receipt")
    parser.add_argument("--export", action="store_true", help="include marked movie, PD and framed word")
    args = parser.parse_args()
    report = run([read_candidate(path) for path in args.candidate])
    if args.verify and digest(report) != digest(json.loads(args.verify.read_text())):
        parser.exit(1, "Fresh material readback differs from the saved receipt.\n")
    if args.export:
        marked, _, word, pd = _readback(1)
        report.update(marked=marked, PD=pd, framed_word=word)
    print(json.dumps(report, indent=None if args.export else 2))


if __name__ == "__main__":
    main()
