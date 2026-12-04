"""Bounded physical positive unit twist at station four, task 19 / M2F-C-E02.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Frozen request at 2bf2fe8f26d5 plus the B48/E85-E88 working returns.
Serving variant and realized effort are unavailable.
"""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import subprocess
import tempfile

import numpy as np

from M2FC_B48_LITERAL_20261203 import (
    LEAD_RECEIPT,
    SCIENCE,
    audit,
    old_export,
    read_assignment,
)
from m2c_b44_exterior import PlanarDiagram, Presentation, movie, read_charts
from m2c_b45_replay import INVERSE, PRODUCT
from m2c_b47_band import elementary, pack
from m2c_b48_twist import direct_input
from m2c_e80_replay import INDEX, PALETTE, digest, one_line, order, word_image

BASE_SOLVER = SCIENCE / "m2c_b45_seed_rows.cpp"
BASE_SOLVER_SHA256 = "3e7d915483167c799446a947921cf889b8d38539558d15a99d4e5edd32ac94be"
SEEDS = [(1, 2, 0), (1, 0, 2)]
SECONDS_PER_SEED = 180
TRANSITIONS_PER_SEED = 5_000_000
STATION_PREFIX = [("B", "R", -1), ("A", "L", -1), ("B", "L", -1)]
SPLICE = [("A", "B", 1), ("B", "A", 1)]
DISK_WORD = [1349, 1348]
SPLICE_ROWS = [[-1350, 1349, 1348, -1349], [-1351, 1350, 1349, -1350]]


def build(charts, turn=1):
    """Replay the B43 charts, inserting the fourth strip's two crossings."""
    group, diagram = Presentation(range(31)), PlanarDiagram(range(31))
    events = []
    for row in movie(charts):
        if row[:2] == ("crossings", "station 4"):
            assert row[2][:3] == STATION_PREFIX
            splice = SPLICE if turn == 1 else [("B", "A", -1), ("A", "B", -1)]
            if turn:
                row = (*row[:2], row[2][:3] + splice + row[2][3:])
        for kind, *args in elementary(row):
            getattr(group, kind)(*args)
            getattr(diagram, kind)(*args)
        events.append(row)
    group.finish()
    diagram.finish()
    return pack(group, events), diagram.pd


def check_station_caps(charts, marked):
    events = marked["movie"]
    assert events[0] == ("cup", "L", "R") and events[146] == ("cap", "L", "R")
    bands = charts["bands"]
    assert [row["donor"] for row in bands] == [1] * 3 + [2] * 26
    for station, band in enumerate(bands, 1):
        rename, cup, run, cap, retain = events[5 * station - 4:5 * station + 1]
        assert rename == ("rename", "R", "A") and cup == ("cup", "R", "B")
        assert run[:2] == ("crossings", f"station {station}")
        incoming, outgoing = ("B", "A") if band["sign"] == 1 else ("A", "B")
        assert cap == ("cap", station + 1, incoming) and retain == ("rename", outgoing, station + 1)
    fourth = bands[3]
    assert fourth["sign"] == 1 and fourth["foot_xy"] == [2052, 2048]
    assert len(fourth["vertices_xy"]) - 1 == 183


def tape_parts(tape):
    lines = iter(tape.splitlines()[63:])
    stations = []
    for _ in range(29):
        ops = [tuple(map(int, next(lines).split())) for _ in range(int(next(lines)))]
        stations.append((ops, tuple(map(int, next(lines).split()))))
    late = [tuple(map(int, next(lines).split())) for _ in range(int(next(lines)))]
    assert next(lines, None) is None
    return stations, late


def check_changed_station(marked, circuit, seed):
    """Read all admissible local inputs through the actual 646-event station."""
    def conj(by, color):
        return PRODUCT[PRODUCT[by, color], INVERSE[by]]

    h, x, y = seed
    orbit = lambda color: sorted(set(conj(np.arange(60), color)))
    p, q, a, b = np.asarray(list(product(orbit(h), orbit(h), orbit(x), orbit(y)))).T
    colors = {"L": INVERSE[h], "R": q, "A": p, "B": INVERSE[q], 0: a, 1: b}
    factors = np.zeros((31, len(p)), dtype=np.uint8)
    _, _, crossings = marked["movie"][5 * 4 - 2]
    assert len(crossings) == 646 and crossings[:5] == STATION_PREFIX + SPLICE
    for at, (high, low, sign) in enumerate(crossings):
        if at == 3:
            rail_a, rail_b = colors["A"], colors["B"]
            disk = PRODUCT[rail_b, rail_a]
            assert np.array_equal(disk, conj(h, PRODUCT[INVERSE[q], p]))
        if at == 5:
            assert np.array_equal(colors["A"], conj(disk, rail_a))
            assert np.array_equal(colors["B"], conj(disk, rail_b))
        by = colors[low] if sign > 0 else INVERSE[colors[low]]
        if isinstance(high, int):
            factors[high] = PRODUCT[by, factors[high]]
        if high in colors:
            colors[high] = conj(by, colors[high])

    before = PRODUCT[PRODUCT[p, INVERSE[h]], a]
    after = PRODUCT[PRODUCT[q, INVERSE[h]], colors[0]]
    earlier = PRODUCT[after, INVERSE[before]]
    later = PRODUCT[INVERSE[colors[1]], b]
    assert np.all(factors[2:5] == earlier)
    assert np.all(factors[6:] == later)
    assert np.all(colors["L"] == INVERSE[h]) and np.array_equal(colors["R"], q)

    values = [0, h, p, q, a, b]

    def signed_value(index):
        return values[index] if index >= 0 else INVERSE[values[-index]]

    operations, outputs = circuit
    for left, right in operations:
        values.append(PRODUCT[signed_value(left), signed_value(right)])
    required = conj(INVERSE[factors[5]], INVERSE[colors["B"]])
    expected = [required, colors["A"], earlier, later, factors[0], factors[1]]
    assert all(np.all(signed_value(index) == value)
               for index, value in zip(outputs, expected, strict=True))
    # Every root pair, including unequal pairs, entered this local check.
    return {"seed": seed, "literal_local_inputs": len(p),
            "distinct_adjacent_root_inputs": int((p != q).sum())}


def limited_source(source):
    """Add accounting and a frontier across both stages of the B45 traversal."""
    def replace(old, new):
        nonlocal source
        assert source.count(old) == 1, old
        source = source.replace(old, new)

    replace("#include <cstdint>", "#include <cstdint>\n#include <chrono>")
    replace(
        "    bool hit_limit=false, witnessed=false, emit_leaves=false;",
        f"""    bool hit_limit=false, hit_time=false, witnessed=false, emit_leaves=false;
    using Clock = std::chrono::steady_clock;
    Clock::time_point deadline=Clock::now()+std::chrono::seconds({SECONDS_PER_SEED});
    std::uint64_t prefix_transitions=0;
    bool take_transition(int stage, int i, Color d, Color q, const Word &path, const State &s) {{
        hit_time=Clock::now()>=deadline;
        hit_limit=tested>=budget;
        if(hit_time || hit_limit) {{
            std::cout<<"frontier_stage "<<stage<<" station "<<i+1<<" guess "<<int(d)
                     <<" next_root "<<int(q)<<" prior_roots";
            for(int j=0;j<=i;++j) std::cout<<' '<<int(path[j]);
            std::cout<<" state";
            for(Color c:{{s.root,s.x,s.y,s.m,s.p,s.fx,s.fy,s.normalized[0],s.normalized[1]}})
                std::cout<<' '<<int(c);
            std::cout<<'\\n';
            return false;
        }}
        ++tested;
        if(stage==1) ++prefix_transitions;
        return true;
    }}""",
    )
    replace(
        "            if(!advance(i,d,q,s,next,initial)) continue;",
        "            if(!take_transition(1,i,d,q,path,s)) return;\n"
        "            if(!advance(i,d,q,s,next,initial)) continue;",
    )
    replace(
        "            first(i+1,d,next,path,a,product[initial][u]);",
        "            first(i+1,d,next,path,a,product[initial][u]);\n"
        "            if(hit_limit || hit_time) return;",
    )
    old_start = source.index("            if(tested>=budget)")
    old_end = source.index("            State next;", old_start)
    source = (source[:old_start]
              + "            if(!take_transition(2,i,end.d2,q,path,s)) return;\n"
              + source[old_end:])
    assert source.count("if(hit_limit || witnessed)") == 3
    source = source.replace("if(hit_limit || witnessed)", "if(hit_limit || hit_time || witnessed)")
    replace(
        "        for(int d=0;d<60;++d) first(0,d,{h,x,y},path,0,0);",
        "        for(int d=0;d<60 && !hit_limit && !hit_time;++d) first(0,d,{h,x,y},path,0,0);",
    )
    replace(
        "        for(const auto &prefix:prefixes) {",
        "        for(const auto &prefix:prefixes) {\n"
        "            if(hit_limit || hit_time) break;",
    )
    replace(
        '                 <<" transitions "<<tested<<" leaves "<<leaves<<" limit "<<hit_limit',
        '                 <<" transitions "<<tested<<" prefix_transitions "<<prefix_transitions\n'
        '                 <<" leaves "<<leaves<<" limit "<<hit_limit<<" time_limit "<<hit_time',
    )
    assert "if(i==3 && s.root!=q)" not in source
    assert f"budget={TRANSITIONS_PER_SEED:,}".replace(",", "'") in source
    return source


def literal(marked, colors):
    report, lift = audit(marked, colors)
    values = dict(enumerate((PALETTE[i] for i in lift), 1))
    disk = word_image(DISK_WORD, values)
    report.pop("axis")
    report.pop("axis_order")
    report.update(disk_word=DISK_WORD, disk_value=one_line(disk),
                  disk_palette_index=INDEX[disk], disk_order=order(disk))
    return report


def terminal_readback(marked, terminals):
    """Independently read the crossed, capped and closed film in indexed words."""
    if not terminals:
        return {
            "all_crossings": 0, "all_caps": 0, "all_seams": 0,
            "x_slope_identity": 0, "y_slope_identity": 0, "both_slopes_identity": 0,
            "all_filled": 0, "nonidentity_disk_word": 0,
        }
    lifts = np.asarray(terminals, dtype=np.uint8)
    names, rows = marked["generator_names"], marked["movie_relators"]
    assert len(names) == len(rows) == 16283
    cups = [i for i, name in enumerate(names, 1) if name.startswith("cup ")]
    assert len(cups) == 30 and cups[:2] == [32, 33]
    values = np.full((len(names) + 1, len(lifts)), 255, dtype=np.uint8)
    values[1:32] = lifts[:, 30:].T
    values[cups[0]] = lifts[:, 0]
    values[cups[1:]] = INVERSE[lifts[:, 1:30].T]

    def evaluate(word):
        value = 0
        for letter in word:
            color = values[abs(letter)]
            value = PRODUCT[value, color if letter > 0 else INVERSE[color]]
        return value

    caps = np.ones(len(terminals), dtype=bool)
    seams = caps.copy()
    for i, row in enumerate(rows):
        if len(row) == 4:
            assert row[0] < 0 and values[-row[0], 0] == 255
            values[-row[0]] = evaluate(row[1:])
            assert np.all(evaluate(row) == 0)
        elif i < len(rows) - 31:
            caps &= evaluate(row) == 0
        else:
            seams &= evaluate(row) == 0
    assert np.all(values[1:] < 60)
    assert np.all(caps)
    x, y = (evaluate(word) == 0 for word in marked["inverse_product_longitudes"])
    return {
        "all_crossings": len(terminals),
        "all_caps": int(caps.sum()),
        "all_seams": int(seams.sum()),
        "x_slope_identity": int(x.sum()),
        "y_slope_identity": int(y.sum()),
        "both_slopes_identity": int((x & y).sum()),
        "all_filled": int((caps & seams & x & y).sum()),
        "nonidentity_disk_word": int((evaluate(DISK_WORD) != 0).sum()),
    }


def run_seed(binary, tape, seed, marked):
    lines = tape.splitlines(keepends=True)
    assert lines[60] == b"1 0 2\n"
    lines[60] = (" ".join(map(str, seed)) + "\n").encode()
    selected_tape = b"".join(lines)
    # The program tests the 180-second deadline before each transition and
    # prints the next branch on reaching it. The outer timeout is a watchdog.
    run = subprocess.run([binary, "1", "--leaves"], input=selected_tape, capture_output=True,
                         timeout=SECONDS_PER_SEED + 5, check=True)
    all_output = run.stdout.decode().splitlines()
    footer, = (row.split() for row in all_output if row.startswith("seed "))
    assert tuple(map(int, footer[1:4])) == seed
    counts = dict(zip(footer[4::2], map(int, footer[5::2]), strict=True))
    terminals = [list(map(int, row.split()[1:])) for row in all_output if row.startswith("terminal ")]
    assert all(len(row) == 61 and tuple(row[i] for i in (0, 30, 31)) == seed for row in terminals)
    assert counts["transitions"] <= TRANSITIONS_PER_SEED
    assert len(terminals) == counts["leaves"]
    readback = terminal_readback(marked, terminals)
    assert readback["all_filled"] == counts["witness"]
    output = [row for row in all_output if not row.startswith("terminal ")]
    detail = {
        "seed": seed,
        "selected_tape_sha256": sha256(selected_tape).hexdigest(),
        "counts": counts,
        "ordered_terminal_representatives_sha256": digest(terminals),
        "terminal_readback": readback,
        "solver_output": output,
    }
    if counts["witness"]:
        row, = (line.split()[1:] for line in output if line.startswith("witness "))
        colors = list(map(int, row))
        assert colors == terminals[-1]
        checked = literal(marked, colors)
        assert tuple(checked["seed"]) == seed
        assert checked["positive_meridian_order"] == 3
        assert not checked["failed_movie_relators_1_based"]
        assert checked["inverse_product_longitudes"] == [0, 0]
        detail.update(status="verified_witness", assignment=colors, assignment_sha256=digest(colors),
                      literal=checked)
    elif counts["time_limit"] or counts["limit"]:
        detail["status"] = "time_limit" if counts["time_limit"] else "transition_limit"
        assert any(row.startswith("frontier_stage ") for row in output)
    else:
        assert counts["rows"] == counts["prefixes"] * 60
        detail["status"] = "complete_no_witness"
    return detail


def search():
    charts = read_charts()
    restored = old_export()["marked"]
    rebuilt_restored, _ = build(charts, turn=0)
    assert digest(rebuilt_restored) == digest(restored)
    marked, pd = build(charts)
    check_station_caps(charts, marked)
    rows = marked["movie_relators"]
    assert marked["root_meridian"] == 32
    assert [word for word in rows if word[0] in (-1350, -1351)] == SPLICE_ROWS
    slopes = marked["inverse_product_longitudes"]
    tape = direct_input(charts, marked)
    stations, late = tape_parts(tape)
    prior_stations, prior_late = tape_parts(direct_input(charts, restored))
    assert [i for i, (a, b) in enumerate(zip(stations, prior_stations, strict=True), 1)
            if a != b] == [4]
    assert late == prior_late and len(late) == 34

    source_controls = json.loads((SCIENCE / "m2c_b46_two_lifts.json").read_text())
    control_colors = [source_controls["assignment"], source_controls["independent_lift"]["assignment"],
                      read_assignment(LEAD_RECEIPT)]
    controls = []
    for colors in control_colors:
        old_check, physical_check = (literal(data, colors) for data in (restored, marked))
        assert not old_check["failed_movie_relators_1_based"] and old_check["image_order"] == 60
        assert old_check["inverse_product_longitudes"] == [0, 0]
        assert (physical_check["failed_movie_relators_1_based"]
                or physical_check["inverse_product_longitudes"] != [0, 0])
        controls.append({"assignment_sha256": digest(colors), "restoration": old_check,
                         "same_assignment_on_physical_turn": physical_check})
    source = BASE_SOLVER.read_bytes()
    assert sha256(source).hexdigest() == BASE_SOLVER_SHA256
    bounded = limited_source(source.decode())

    attempts = []
    with tempfile.TemporaryDirectory() as work:
        source_copy, binary = Path(work) / "station_four.cpp", Path(work) / "station_four"
        source_copy.write_text(bounded)
        subprocess.run(["c++", "-std=c++17", "-O3", "-Wall", "-Wextra", "-Werror",
                        source_copy, "-o", binary], check=True)
        for seed in SEEDS:
            outcome = run_seed(binary, tape, seed, marked)
            attempts.append(outcome)
            if outcome["status"] == "verified_witness":
                break
    return {
        "scope": "physical +1 turn on station four with both hole fillings",
        "restored_marked_sha256": digest(restored),
        "physical_marked_sha256": digest(marked),
        "physical_diagram_sha256": digest(pd),
        "generator_count": len(marked["generator_names"]),
        "movie_by_arity": dict(Counter(map(len, rows))),
        "signed_splice_rows": SPLICE_ROWS,
        "hole_slope_word_lengths": list(map(len, slopes)),
        "hole_slope_word_sha256": list(map(digest, slopes)),
        "physical_filled_words_sha256": digest(rows + slopes),
        "inherited_solver_sha256": BASE_SOLVER_SHA256,
        "time_and_transition_bounded_solver_sha256": sha256(bounded.encode()).hexdigest(),
        "compiled_tape_sha256_before_seed_selection": sha256(tape).hexdigest(),
        "seed_order": SEEDS,
        "seconds_per_seed": SECONDS_PER_SEED,
        "transitions_per_seed": TRANSITIONS_PER_SEED,
        "changed_station_circuit_readback": [check_changed_station(marked, stations[3], seed)
                                              for seed in SEEDS],
        "restored_lift_controls": controls,
        "attempts": attempts,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--verify", type=Path, help="compare a fresh run with the filed receipt")
    args = parser.parse_args()
    report = search()
    if args.verify:
        assert digest(report) == digest(json.loads(args.verify.read_text()))
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
