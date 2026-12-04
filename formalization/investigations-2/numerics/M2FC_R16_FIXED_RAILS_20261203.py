"""Test commuting incoming page labels on the physical fourth twist.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Bounded 19 R09 / M2F-C-E02 packet. Serving and effort telemetry unavailable.
"""

import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

import numpy as np

from M2FC_R16_SEARCH_20261203 import (
    BASE_SOLVER,
    BASE_SOLVER_SHA256,
    INVERSE,
    PRODUCT,
    SECONDS_PER_SEED,
    TRANSITIONS_PER_SEED,
    build,
    check_changed_station,
    check_station_caps,
    direct_input,
    limited_source,
    literal,
    read_charts,
    tape_parts,
    terminal_readback,
)
from M2FC_B48_LITERAL_20261203 import indexed_values
from m2c_e80_replay import IDENTITY, INDEX, PALETTE, digest, word_image

SEED = (1, 4, 0)
CONTROL = Path(__file__).with_name("M2FC_R16_OTHER_COLORS_20261203.json")
MARKED = "d3066e93b3f49e0f9c2c9d411e9823bde1bc82a13a4f66a7b0e406c07fb22a34"
INCOMING_RAILS = (1348, 1349)


def add_gate(source):
    """Test the fourth edge before a resulting state can enter the cache."""
    original = "        auto e=table.at(i,s.root,q,s.x,s.y);\n"
    assert source.count(original) == 1
    const_advance = "State &next,Color &initial) const {"
    assert source.count(const_advance) == 1
    source = source.replace(const_advance, "State &next,Color &initial) {")
    gate = """        if(i==3) {
            ++gate_attempts;
            Color p=s.root, opposite_q=inverse[q];
            if(product[p][opposite_q]!=product[opposite_q][p]) return false;
            if(p==opposite_q) ++gate_equal;
            else {
                assert(p==q);
                ++gate_inverse;
            }
        }
"""
    source = source.replace(original, gate + original)
    counter_anchor = "    std::uint64_t prefix_transitions=0;"
    assert source.count(counter_anchor) == 1
    source = source.replace(
        counter_anchor,
        counter_anchor + "\n    std::uint64_t gate_attempts=0, gate_equal=0, gate_inverse=0;",
    )
    footer = '                 <<" leaves "<<leaves'
    assert source.count(footer) == 1
    return source.replace(
        footer,
        '                 <<" gate_attempts "<<gate_attempts<<" gate_equal "<<gate_equal\n'
        '                 <<" gate_inverse "<<gate_inverse<<" leaves "<<leaves',
    )


def incoming_rail_readback(marked, assignments):
    """Solve the literal defining rows up to and including the incoming rails."""
    if not assignments:
        return []
    roots = np.asarray(assignments, dtype=np.uint8)
    colors = np.full((1 + max(INCOMING_RAILS), len(roots)), 255, dtype=np.uint8)
    colors[1:32] = roots[:, 30:].T
    cups = [i for i, name in enumerate(marked["generator_names"], 1) if name.startswith("cup ")]
    assert cups[0] == 32
    colors[cups[0]] = roots[:, 0]
    for i, cup in enumerate(cups[1:], 1):
        if cup > max(INCOMING_RAILS):
            break
        colors[cup] = INVERSE[roots[:, i]]
    for row in marked["movie_relators"]:
        if len(row) != 4:
            continue
        new = -row[0]
        if new > max(INCOMING_RAILS):
            break
        result = 0
        for letter in row[1:]:
            color = colors[abs(letter)]
            result = PRODUCT[result, color if letter > 0 else INVERSE[color]]
        colors[new] = result
    a, b = colors[list(INCOMING_RAILS)]
    pairs = [[int(left), int(right)] for left, right in zip(a, b, strict=True)]
    old_a, old_b = roots[:, 3], INVERSE[roots[:, 4]]
    h = roots[:, 0]
    assert np.array_equal(a, PRODUCT[PRODUCT[h, old_a], INVERSE[h]])
    assert np.array_equal(b, PRODUCT[PRODUCT[h, old_b], INVERSE[h]])
    return pairs


def pair_type(pair):
    a, b = pair
    assert a != 0 and b != 0
    if a == b:
        assert b != INVERSE[a] and PRODUCT[a, b] == PRODUCT[b, a]
        return "equal"
    if b == INVERSE[a]:
        assert PRODUCT[a, b] == PRODUCT[b, a] == 0
        return "inverse"
    assert PRODUCT[a, b] != PRODUCT[b, a]
    return "noncommuting"


def read_witness(marked, colors):
    checked = literal(marked, colors)
    assert checked["seed"] == list(SEED) and checked["positive_meridian_order"] == 3
    assert not checked["failed_movie_relators_1_based"]
    assert checked["inverse_product_longitudes"] == [0, 0]
    (pair,) = incoming_rail_readback(marked, [colors])
    kind = pair_type(pair)
    assert kind in {"equal", "inverse"}
    assert checked["disk_order"] == (3 if kind == "equal" else 1)
    values = indexed_values(marked, colors)
    changed = 1350
    values[changed] = PALETTE[(INDEX[values[changed]] + 1) % len(PALETTE)]
    failures = [i for i, word in enumerate(marked["movie_relators"], 1)
                if word_image(word, values) != IDENTITY]
    (defining_row,) = (i for i, word in enumerate(marked["movie_relators"], 1)
                       if len(word) == 4 and word[0] == -changed)
    assert defining_row in failures
    return checked | {"incoming_rails": pair, "pair_type": kind,
                      "changed_generator_control": {"generator": changed,
                                                    "failed_movie_rows": failures}}


def search():
    charts = read_charts()
    marked, _ = build(charts)
    assert digest(marked) == MARKED
    check_station_caps(charts, marked)
    control = json.loads(CONTROL.read_text())["attempts"][-1]
    assert tuple(control["seed"]) == SEED and control["status"] == "verified_witness"
    control_colors = control["assignment"]
    positive = literal(marked, control_colors)
    assert not positive["failed_movie_relators_1_based"] and positive["image_order"] == 60
    assert positive["inverse_product_longitudes"] == [0, 0] and positive["disk_order"] == 5
    (control_pair,) = incoming_rail_readback(marked, [control_colors])
    assert pair_type(control_pair) == "noncommuting"

    tape = direct_input(charts, marked)
    stations, _ = tape_parts(tape)
    station_check = check_changed_station(marked, stations[3], SEED)
    assert station_check["literal_local_inputs"] == 8000
    lines = tape.splitlines(keepends=True)
    assert lines[60] == b"1 0 2\n"
    lines[60] = (" ".join(map(str, SEED)) + "\n").encode()
    selected_tape = b"".join(lines)

    source = BASE_SOLVER.read_bytes()
    assert sha256(source).hexdigest() == BASE_SOLVER_SHA256
    gated = add_gate(limited_source(source.decode()))
    with tempfile.TemporaryDirectory() as temp:
        src = Path(temp) / "census.cpp"
        binary = Path(temp) / "census"
        src.write_text(gated)
        subprocess.run(["c++", "-std=c++17", "-O3", "-Wall", "-Wextra", "-Werror",
                        src, "-o", binary], check=True)
        data = subprocess.check_output([binary, "1", "--leaves"], input=selected_tape,
                                       timeout=SECONDS_PER_SEED + 5)
    output = data.decode().splitlines()
    (footer,) = (line.split() for line in output if line.startswith("seed "))
    assert tuple(map(int, footer[1:4])) == SEED
    counts = dict(zip(footer[4::2], map(int, footer[5::2]), strict=True))
    assert counts["transitions"] <= TRANSITIONS_PER_SEED
    terminals = [list(map(int, line.split()[1:])) for line in output if line.startswith("terminal ")]
    assert len(terminals) == counts["leaves"]
    assert all(len(row) == 61 and tuple(row[i] for i in (0, 30, 31)) == SEED for row in terminals)
    solver_output = [line for line in output if not line.startswith("terminal ")]
    readback = terminal_readback(marked, terminals)
    assert readback["all_filled"] == counts["witness"]
    pairs = incoming_rail_readback(marked, terminals)
    kinds = list(map(pair_type, pairs))
    assert "noncommuting" not in kinds and kinds.count("equal") == readback["nonidentity_disk_word"]
    receipt = {
        "seed": SEED,
        "physical_marked_sha256": MARKED,
        "filled_words_sha256": digest(marked["movie_relators"] + marked["inverse_product_longitudes"]),
        "gated_solver_sha256": sha256(gated.encode()).hexdigest(),
        "selected_tape_sha256": sha256(selected_tape).hexdigest(),
        "seconds": SECONDS_PER_SEED,
        "transitions": TRANSITIONS_PER_SEED,
        "incoming_ungated_witness_control": {
            "assignment_sha256": digest(control_colors),
            "incoming_rails": control_pair,
            "pair_type": "noncommuting",
            "disk_order": positive["disk_order"],
        },
        "changed_station_circuit_readback": station_check,
        "counts": counts,
        "ordered_terminal_representatives_sha256": digest(terminals),
        "terminal_readback": readback | {"equal_rails": kinds.count("equal"),
                                          "inverse_rails": kinds.count("inverse")},
        "solver_output": solver_output,
    }
    if counts["witness"]:
        (assignment,) = (list(map(int, line.split()[1:])) for line in output if line.startswith("witness "))
        assert assignment == terminals[-1]
        receipt.update(status="verified_witness", assignment=assignment,
                       assignment_sha256=digest(assignment), literal=read_witness(marked, assignment))
    elif counts["limit"] or counts["time_limit"]:
        assert any(line.startswith("frontier_stage ") for line in solver_output)
        receipt["status"] = "frontier"
    else:
        assert counts["rows"] == counts["prefixes"] * 60
        receipt["status"] = "complete_no_witness"
    return receipt


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--verify", type=Path)
    args = parser.parse_args()
    result = search()
    if args.verify:
        assert digest(result) == digest(json.loads(args.verify.read_text()))
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
