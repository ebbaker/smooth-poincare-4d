"""Replay the exact (1,4,0) seed on B43 restoration and B48 station one."""

from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path

from M2FC_B48_FRAMED_LONGITUDE_20261203 import check_turn
from M2FC_B48_LITERAL_20261203 import SCIENCE, STATION_PREFIX, indexed_values, old_export, reconstruct
from M2FC_R16_MATERIAL_20261203 import physical_prefix
from m2c_b44_exterior import Presentation, read_charts
from m2c_e80_replay import INDEX, digest, one_line, order, word_image
from m2c_e85_replay import expand
import m2c_e93_replay as e93


HERE = Path(__file__).resolve().parent
REQUEST = (HERE.parent / "19_partial_carving_and_presentations/research-progress/handoffs"
           / "REQUEST_19_R09_RESTORED_FIBER_20261203.md")
FORMAL_WITNESS = HERE / "M2FC_R16_OTHER_COLORS_20261203.json"
SEED = (1, 4, 0)
RESTORED_WORDS = [[36, 35], [523, 522], [1102, 1101], [1349, 1348]]
STATION_ONE_WORDS = [[37, 36], [525, 524], [1104, 1103], [1351, 1350]]


def midpage_words(marked, charts, turn):
    """Read the right and left rail labels at the actual four midpoint pages."""
    group = Presentation(range(31))
    targets = {f"station {i}": i for i in range(1, 5)}
    readings = []
    for kind, *data in marked["movie"]:
        if kind != "crossings":
            getattr(group, kind)(*data)
            continue
        name, crossings = data
        station = targets.get(name)
        if station is not None:
            band = charts["bands"][station - 1]
            prefix = physical_prefix(charts, band)
            assert prefix == STATION_PREFIX == crossings[:3]
            midpoint = 3
            rail_order = ["B", "A"]
            if turn and station == 1:
                assert crossings[3:5] == [["A", "B", 1], ["B", "A", 1]]
                midpoint = 4
                rail_order = ["A", "B"]
            for crossing in crossings[:midpoint]:
                group.crossing(*crossing)
            row = {"station": station, "edge_count": len(band["vertices_xy"]) - 1,
                   "preceding_events": crossings[:midpoint], "right_then_left": rail_order,
                   "word": [group.current[rail] for rail in rail_order]}
            row["midpage_time"] = str((2 * station + Fraction(3, 2 * row["edge_count"])) / 256)
            readings.append(row)
            crossings = crossings[midpoint:]
        for crossing in crossings:
            group.crossing(*crossing)
    group.finish()
    assert (group.relators, group.fillings, group.names, group.meridian) == (
        marked["movie_relators"], marked["inverse_product_longitudes"],
        marked["generator_names"], marked["root_meridian"])
    assert [row["word"] for row in readings] == (STATION_ONE_WORDS if turn else RESTORED_WORDS)
    return readings


def check_witness(report, marked, charts, turn):
    """Independently check the literal coefficients and zero-framed knot peripheral."""
    counts = report.get("counts")
    if counts is None:
        assert report["limit"] == "outer_time_limit"
        report["status"] = "frontier"
        return
    if "witness" not in report:
        report["status"] = "empty" if counts["limit"] == 0 else "frontier"
        assert counts["limit"] != 0 or counts["completed"] == counts["rows"]
        return
    assert counts["limit"] == 3 and counts["station_inputs"] == 232_000
    if turn:
        assert report["first_audit"]["tested"] == 8_000
    assignment = report["witness"]["assignment"]
    literal_witness, _ = check_turn(marked, assignment, turn)
    ranks = expand(assignment, marked)
    audit = e93.validation(marked, ranks)
    assert audit["valid"] and audit["detects_meridian"] and audit["image_size"] == 60
    assert tuple(ranks[g] for g in [32, 1, 2]) == SEED
    assert literal_witness["indexed_lift_sha256"] == audit["expanded_sha256"]
    assert audit["movie_relators_checked"] + 2 == 16_283 + 2 * turn
    values = indexed_values(marked, assignment)
    disks = midpage_words(marked, charts, turn)
    for disk in disks:
        image = word_image(disk["word"], values)
        disk.update(rank=INDEX[image], one_line=one_line(image), order=order(image))
    if turn:
        assert word_image([37, 36], values) == word_image([36, 35], values)
        assert word_image([38, 37], values) == word_image([36, 35], values)
    report.update(status="verified_witness", literal_readback=audit,
                  framed_peripheral=literal_witness, disks=disks)


def run():
    old, one, _ = e93.rebuild()
    old_marked, one_marked = old[1], one[1]
    independent_old = old_export()
    independent_one, _ = reconstruct(independent_old)
    assert independent_old["marked"] == old_marked and independent_one == one_marked
    old_tape = e93.projected_tape(old_marked)
    one_tape = e93.tape_input(old_marked, one_marked)
    assert one_tape.startswith(old_tape)
    e93.SEED = SEED
    original = e93.run_search(e93.RESTORED, e93.restored_search, old_tape, old_marked)
    changed = e93.run_search(e93.STATION_ONE, e93.signed_search, one_tape, one_marked)
    charts = read_charts()
    for report, marked, turn in ((original, old_marked, 0), (changed, one_marked, 1)):
        check_witness(report, marked, charts, turn)
    formal = json.loads(FORMAL_WITNESS.read_bytes())
    (candidate,) = (entry for entry in formal["attempts"] if tuple(entry["seed"]) == SEED)
    assert candidate["status"] == "verified_witness"
    return {
        "request_sha256": sha256(REQUEST.read_bytes()).hexdigest(),
        "e93_launcher_sha256": sha256((SCIENCE / "m2c_e93_replay.py").read_bytes()).hexdigest(),
        "seed": SEED,
        "limits": {"restoration_seconds": 90, "station_one_seconds": 180,
                   "states_per_layer_per_endpoint": 1_000_000},
        "B43_restoration": original,
        "B48_station_one": changed,
        "B49_formal_witness": {
            "source_sha256": sha256(FORMAL_WITNESS.read_bytes()).hexdigest(),
            "marked_sha256": formal["marked_sha256"],
            "assignment_sha256": digest(candidate["assignment"]),
        },
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
