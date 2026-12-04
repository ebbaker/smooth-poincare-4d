"""Order-five longitude search on both actual signed station-four double twists.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Bounded 19 E02 / formal 03 R16 at 2bf2fe8f26d5 after the opposite unit.
Independent serving and effort telemetry unavailable.
"""

import argparse
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
import tempfile

from M2FC_B48_FRAMED_LONGITUDE_20261203 import AMBIENT_TAPE, build_word
from M2FC_R16_MATERIAL_20261203 import (
    DISK_WORD, FIRST_INSERTED, FIRST_INSERTED_ROW, SCIENCE, audit_candidate, marked_presentation,
)
from M2FC_R16_PAIRED_PERIPHERAL_20261203 import changed_movie
from M2FC_R16_SEARCH_20261203 import (
    BASE_SOLVER, BASE_SOLVER_SHA256, SECONDS_PER_SEED, TRANSITIONS_PER_SEED,
    check_station_caps, direct_input, limited_source, read_charts, tape_parts,
)
from m2c_b44_exterior import PlanarDiagram, Presentation, movie
from m2c_b46_orbits import freeze
from m2c_b47_band import elementary, pack
from m2c_e64_peripheral import diagram_and_tape, inverse_text, presentation, reduce_text
from m2c_e80_replay import IDENTITY, INDEX, PALETTE, digest, one_line, word_image

PRIORITY = [(1, 0, 4), (1, 4, 0), (1, 0, 2), (1, 2, 0)]
SIGNED_ROWS = {
    2: [[-1350, 1349, 1348, -1349], [-1351, 1350, 1349, -1350],
        [-1352, 1351, 1350, -1351], [-1353, 1352, 1351, -1352]],
    -2: [[-1350, -1348, 1349, 1348], [-1351, -1350, 1348, 1350],
         [-1352, -1351, 1350, 1351], [-1353, -1352, 1351, 1352]],
}


def seeds():
    ks = [r["k"] for r in freeze()["rows"] if r["h"] == 1]
    assert ks == [1, 2, 3, 4, 5, 12, 15, 16, 17, 30, 31, 32]
    schedule = PRIORITY + [seed for k in ks for seed in ((1, k, 0), (1, 0, k)) if seed not in PRIORITY]
    assert len(schedule) == len(set(schedule)) == 24
    return schedule


def build_double(charts, turn):
    """Read the signed insertions on the original geometry, then check literal marks."""
    assert turn in SIGNED_ROWS
    group, diagram = Presentation(range(31)), PlanarDiagram(range(31))
    sign = 1 if turn > 0 else -1
    unit = [("A", "B", sign), ("B", "A", sign)] if turn > 0 else [("B", "A", sign), ("A", "B", sign)]
    events = []
    for row in movie(charts):
        if row[:2] == ("crossings", "station 4"):
            assert row[2][:3] == [("B", "R", -1), ("A", "L", -1), ("B", "L", -1)]
            row = (*row[:2], row[2][:3] + unit * 2 + row[2][3:])
        for event, *args in elementary(row):
            getattr(group, event)(*args)
            getattr(diagram, event)(*args)
        events.append(row)
    group.finish()
    diagram.finish()
    marked = pack(group, events)
    check_station_caps(charts, marked)
    assert digest(marked) == digest(changed_movie([0, 0, 0, turn]))
    rows, slopes = marked["movie_relators"], marked["inverse_product_longitudes"]
    assert len(rows) == len(marked["generator_names"]) == 16285 and len(diagram.pd) == 16224
    assert rows[FIRST_INSERTED_ROW - 1:FIRST_INSERTED_ROW + 3] == SIGNED_ROWS[turn]
    assert list(map(len, slopes)) == [1494, 193]
    printed_rows, printed_slopes, root, refilling = presentation(marked["movie"], range(31))
    assert (rows, slopes, 32) == (printed_rows, printed_slopes, root) and root == marked["root_meridian"]
    pd, holes, root_edge, ambient, _ = diagram_and_tape(marked["movie"], range(31))
    assert pd == diagram.pd and holes == [8, 630] and root_edge == 3
    longitude, writhe = build_word(marked)
    assert writhe == -28 + 2 * turn and len(longitude) + writhe == 14537
    push_off = "".join(refilling[i] if i > 0 else inverse_text(refilling[-i]) for i in longitude)
    assert push_off == ambient and sha256(ambient.encode()).hexdigest() == AMBIENT_TAPE
    assert reduce_text(ambient) == "y"
    return marked, {"turn": turn, "marked_sha256": digest(marked), "PD_sha256": digest(pd),
                    "generators": len(rows), "filled_word_count": len(rows) + len(slopes),
                    "filled_sha256": digest(rows + slopes), "positive_meridian": root,
                    "inserted_rows": SIGNED_ROWS[turn], "slope_sha256": list(map(digest, slopes)),
                    "slope_lengths": list(map(len, slopes)), "blackboard_degree": writhe,
                    "framed_word_length": len(longitude), "framed_word_sha256": digest(longitude)}


def order_five_gate(source):
    source = limited_source(source)
    marker = "        auto e=table.at(i,s.root,q,s.x,s.y);\n"
    counter = "    std::uint64_t prefix_transitions=0;"
    footer = '                 <<" leaves "<<leaves'
    assert all(source.count(piece) == 1 for piece in (marker, counter, footer))
    assert source.count("State &next,Color &initial) const {") == 1
    source = source.replace("State &next,Color &initial) const {", "State &next,Color &initial) {")
    source = source.replace(counter, counter + "\n    std::uint64_t gate_attempts=0, gate_order_five=0;")
    gate = """        if(i==3) {
            ++gate_attempts;
            Color disk=product[inverse[q]][s.root];
            Color square=product[disk][disk];
            Color fourth=product[square][square];
            if(disk==0 || product[fourth][disk]!=0) return false;
            ++gate_order_five;
        }
"""
    source = source.replace(marker, gate + marker)
    return source.replace(footer, '                 <<" gate_attempts "<<gate_attempts'
                          '<<" gate_order_five "<<gate_order_five\n' + footer)


def literal_witness(marked, colors, turn):
    report, lift = audit_candidate(marked, colors)
    assert not report["failed_movie_relators_1_based"] and report["inverse_product_longitudes"] == [0, 0]
    assert report["positive_meridian_order"] == 3 and report["knot_peripherals_commute"]
    assert report["image_order"] == 60 and report["axis_order"] == 5
    images = dict(enumerate((PALETTE[i] for i in lift), 1))
    a, b = 1348, 1349
    w, w_inverse = DISK_WORD, [-a, -b]
    before, after = (w, w_inverse) if turn > 0 else (w_inverse, w)
    outgoing = (1352, 1353) if turn > 0 else (1353, 1352)
    for old, new in zip((a, b), outgoing, strict=True):
        assert images[new] == word_image(before * 2 + [old] + after * 2, images)
    report["incoming_page_rails"] = [INDEX[images[g]] for g in (a, b)]
    report["outgoing_page_rails"] = [INDEX[images[g]] for g in outgoing]
    mu = word_image(after * 2, images)
    assert mu != IDENTITY and word_image(before * 2 + after * 2, images) == IDENTITY
    report["drilling_meridian_rank"] = INDEX[mu]
    report["drilling_meridian_one_line"] = one_line(mu)
    previous = lift[FIRST_INSERTED - 1]
    changed = (previous + 1) % len(PALETTE)
    images[FIRST_INSERTED] = PALETTE[changed]
    failures = [i for i, word in enumerate(marked["movie_relators"], 1) if word_image(word, images) != IDENTITY]
    assert FIRST_INSERTED_ROW in failures
    report["mutated_generator"] = {
        "name": FIRST_INSERTED, "before": previous, "after": changed, "failed_rows": failures,
        "hole_ranks": [INDEX[word_image(word, images)] for word in marked["inverse_product_longitudes"]],
        "ordered_lift_sha256": digest([INDEX[color] for color in images.values()]),
    }
    return report


def run_seed(binary, lines, seed, marked, turn):
    tape = b"".join(lines[:60] + [(" ".join(map(str, seed)) + "\n").encode()] + lines[61:])
    result = {"seed": seed, "tape_sha256": sha256(tape).hexdigest()}
    try:
        raw = subprocess.check_output([binary, "1"], input=tape, timeout=SECONDS_PER_SEED + 5)
    except subprocess.TimeoutExpired as error:
        transcript = [line.decode().rstrip("\n") for line in (error.stdout or b"").splitlines(keepends=True)
                      if line.endswith(b"\n")]
        return result | {"status": "watchdog_interrupted", "transcript": transcript}
    output = raw.decode().splitlines()
    (footer,) = (line.split() for line in output if line.startswith("seed "))
    assert tuple(map(int, footer[1:4])) == seed
    counts = dict(zip(footer[4::2], map(int, footer[5::2]), strict=True))
    assert counts["transitions"] <= TRANSITIONS_PER_SEED
    result.update(counts=counts, transcript=output)
    if counts["witness"]:
        (colors,) = (list(map(int, line.split()[1:])) for line in output if line.startswith("witness "))
        literal = literal_witness(marked, colors, turn)
        assert tuple(literal["seed"]) == seed
        return result | {"status": "verified_witness", "assignment": colors,
                         "assignment_sha256": digest(colors), "literal": literal}
    if counts["time_limit"] or counts["limit"]:
        assert any(line.startswith("frontier_stage ") for line in output)
        return result | {"status": "time_limit" if counts["time_limit"] else "transition_limit"}
    assert counts["rows"] == 60 * counts["prefixes"]
    assert counts["gate_attempts"] == 20 * counts["eligible"]
    assert counts["gate_order_five"] == 6 * counts["eligible"]
    return result | {"status": "complete_no_witness"}


def visit(binary, marked, lines, turn, schedule):
    attempts = []
    for seed in schedule:
        attempt = run_seed(binary, lines, seed, marked, turn)
        attempts.append(attempt)
        print(turn, seed, attempt["status"], attempt.get("assignment_sha256", ""), file=sys.stderr, flush=True)
        if attempt["status"] == "verified_witness":
            print(turn, "verified compact colors:", *attempt["assignment"], file=sys.stderr, flush=True)
            break
    return {"attempts": attempts, "unvisited_seeds": schedule[len(attempts):]}


def search():
    charts = read_charts()
    schedule = seeds()
    sources = {turn: build_double(charts, turn) for turn in (2, -2)}
    old = marked_presentation(0)
    base_stations, base_late = tape_parts(direct_input(charts, old))
    tapes = {}
    for turn, (marked, metadata) in sources.items():
        tape = direct_input(charts, marked)
        stations, late = tape_parts(tape)
        assert [i for i, (a, b) in enumerate(zip(stations, base_stations, strict=True), 1) if a != b] == [4]
        assert late == base_late and len(late) == 34
        tapes[turn] = tape.splitlines(keepends=True)
        assert tapes[turn][60] == b"1 0 2\n"
        metadata["compiled_tape_sha256"] = sha256(tape).hexdigest()
    source = BASE_SOLVER.read_bytes()
    assert sha256(source).hexdigest() == BASE_SOLVER_SHA256
    bounded = order_five_gate(source.decode())
    with tempfile.TemporaryDirectory() as work:
        src, binary = Path(work) / "order_five.cpp", Path(work) / "order_five"
        src.write_text(bounded)
        subprocess.run(["c++", "-std=c++17", "-O3", "-Wall", "-Wextra", "-Werror", src, "-o", binary], check=True)
        with ThreadPoolExecutor(max_workers=2) as pool:
            jobs = {turn: pool.submit(visit, binary, marked, tapes[turn], turn, schedule)
                    for turn, (marked, _) in sources.items()}
            outcomes = {turn: job.result() for turn, job in jobs.items()}
    e93 = json.loads((SCIENCE / "m2c_e93_replay.json").read_text())
    order_two = e93["restoration"]["witness"]["assignment"]
    check, _ = audit_candidate(old, order_two)
    assert check["axis_order"] == 2 and not check["failed_movie_relators_1_based"]
    for turn, (marked, metadata) in sources.items():
        outcomes[turn].update(metadata)
        control, _ = audit_candidate(marked, order_two)
        assert control["axis_order"] == 2 and control["image_order"] == 60
        assert not control["failed_movie_relators_1_based"] and control["inverse_product_longitudes"] == [0, 0]
        outcomes[turn]["rejected_order_two_filled_control"] = control
        last = outcomes[turn]["attempts"][-1]
        if last["status"] == "verified_witness":
            colors = last["assignment"]
            controls = [(0, old), (-turn, sources[-turn][0])]
            last["signed_same_compact_controls"] = {str(n): audit_candidate(markings, colors)[0]
                                                      for n, markings in controls}
    return {"seed_order": schedule, "bounds": {"seconds": SECONDS_PER_SEED, "transitions": TRANSITIONS_PER_SEED},
            "solver_sha256": sha256(bounded.encode()).hexdigest(), "order_two_assignment_sha256": digest(order_two),
            "outcomes": outcomes}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--verify", type=Path, help="compare with a filed receipt")
    args = parser.parse_args()
    receipt = search()
    if args.verify and digest(receipt) != digest(json.loads(args.verify.read_text())):
        parser.exit(1, "Fresh search differs from the order-five receipt.\n")
    print(json.dumps(receipt, indent=2))


if __name__ == "__main__":
    main()
