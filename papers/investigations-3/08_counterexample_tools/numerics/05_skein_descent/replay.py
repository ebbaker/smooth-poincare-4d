"""Replay the frozen E01c reduced skein descent on one marked path."""

import argparse
from collections import Counter
import json
from pathlib import Path
import runpy
import time


HERE = Path(__file__).resolve().parent
SKEIN = runpy.run_path(str(HERE.parent / "04_skein" / "replay.py"))
E01A = SKEIN["E01A"]
INITIAL_PD_SHA = "6f9f445722aa76ef44797d57966c6a0fded823f439112c992223a28d256830cf"
MOD_TWO_PREFIX = "Unreduced Khovanov Homology mod 2 : "


def archived_table(entry):
    tops = [line for line in entry["stdout"].splitlines() if line.startswith(MOD_TWO_PREFIX)]
    if entry["status"] != "completed" or entry["exit"] != 0 or len(tops) != 1:
        raise ValueError(f"Incomplete archive entry {entry['label']}")
    if SKEIN["sha"](SKEIN["native"](entry["pd"], entry["loops"])[0].encode()) != entry["input_sha256"]:
        raise ValueError(f"Native input digest mismatch for {entry['label']}")
    return E01A["read_polynomial"](tops[0].removeprefix(MOD_TWO_PREFIX))


def smooth_marked(pd, crossing, bit, mark):
    child, new_loops = SKEIN["smooth"](pd, crossing, bit)
    if mark is None:
        return child, new_loops, None
    marked_labels = {mark}
    row = pd[crossing]
    pairings = (((0, 1), (2, 3)), ((0, 3), (1, 2)))
    joined = [{row[i], row[j]} for i, j in pairings[bit]]
    for _ in range(2):
        for pair in joined:
            if marked_labels & pair:
                marked_labels.update(pair)
    remaining = [row for i, row in enumerate(pd) if i != crossing]
    mark_image = {new_label for old_row, new_row in zip(remaining, child)
                  for old_label, new_label in zip(old_row, new_row) if old_label in marked_labels}
    if len(mark_image) > 1 or not mark_image and new_loops == 0:
        raise ValueError("Inconsistent marked-arc transport")
    return child, new_loops, next(iter(mark_image), None)


def tensor_unlink(table, loops):
    for _ in range(loops):
        expanded = Counter()
        for (h, q), dim in table.items():
            expanded[h, q - 1] += dim
            expanded[h, q + 1] += dim
        table = expanded
    return table


def calibrate(args, receipt):
    controls = {"runs": [], "results": []}
    receipt["controls"] = controls
    SKEIN["replay"](argparse.Namespace(java=args.java, jar=args.jar, controls_only=True), controls)
    archive = json.loads((HERE.parent / "04_skein" / "receipt.json").read_bytes())
    if archive["status"] != "completed" or archive["jar_sha256"] != SKEIN["JAR_SHA"]:
        raise ValueError("Unexpected crossing-4 archive")
    source = {entry["label"]: entry for entry in archive["runs"]}
    parent, zero, one = (source[label] for label in ("#75-mirror", "#75-4-0", "#75-4-1"))
    original = E01A["read_receipt"]("01_REVERSE_75_LITERAL.json")["runs"]["literal_75"]
    signed = json.loads((E01A["ESD"] / original["source_file"]).read_bytes())["pd"]
    if E01A["pd_digest"](signed) != E01A["PD_HASHES"]["literal_75"]:
        raise ValueError("Unexpected signed literal PD")
    if parent["pd"] != [row[1:] + row[:1] for row in signed]:
        raise ValueError("Archived crossing-4 mirror is not the prescribed literal mirror")
    parent_kh = archived_table(parent)
    if parent_kh != SKEIN["archived_mirror"](original):
        raise ValueError("Compact parent archive disagrees with the signed integral table")
    child_kh = []
    shifted = []
    point = 3
    for bit, child in enumerate((zero, one)):
        pd, loops, mark = smooth_marked(parent["pd"], 4, bit, point)
        if pd != child["pd"] or loops != child["loops"] or mark != point or loops:
            raise ValueError("Crossing-4 smoothing or mark disagrees with the archive")
        table = archived_table(child)
        signs = SKEIN["orientations"](pd)[1]
        if signs != child["signs"]:
            raise ValueError("Crossing-4 orientation normalization disagrees with the archive")
        moved, shift = SKEIN["shift"](table, signs, parent["signs"], bit)
        child_kh.append(table)
        shifted.append(moved)
        if shift != ([7, 22], [8, 23])[bit]:
            raise ValueError("Crossing-4 grading shift mismatch")
    full = SKEIN["skein"](shifted[1], parent_kh, shifted[0])
    reduced = SKEIN["reduced"]
    base = SKEIN["skein"](reduced(shifted[1]), reduced(parent_kh), reduced(shifted[0]))
    if [full[-2, 1], full[0, 1], base[-2, 0], base[0, 0]] != [
        [1, 0, 0], [10, 7, 0], [1, 0, 0], [7, 5, 0]
    ]:
        raise ValueError("Crossing-4 skein rank replay mismatch")
    start = one["pd"]
    if E01A["pd_digest"](start) != INITIAL_PD_SHA:
        raise ValueError("Unexpected initial PD digest")
    ranks = reduced(child_kh[1])
    if (ranks[-10, -23], ranks[-8, -23]) != (1, 7):
        raise ValueError("Crossing-4 starting reduced group mismatch")
    receipt["calibrated_crossing_4"] = {"unreduced": [full[-2, 1], full[0, 1]],
                                       "reduced": [base[-2, 0], base[0, 0]],
                                       "shift": [8, 23], "point": point}
    print("E01a, curl and 9_42 controls passed. Crossing-4 archive replay gives reduced 1→7.", flush=True)
    return {"pd": start, "rows": [i for i in range(28) if i != 4], "loops": 0, "mark": point,
            "signs": one["signs"], "level": 0, "degrees": [-10, -23],
            "shift_to_mirror": [8, 23], "ranks": ranks}


def examine(state, index, args, receipt, deadline):
    pd = state["pd"]
    source_h, quantum = state["degrees"]
    target_h = source_h + 2
    original = state["rows"][index]
    level = state["level"]
    local_note = {"local_index": index, "original_row": original, "children": []}
    children = []
    shifted = []
    for bit in (0, 1):
        child, added_loops, mark = smooth_marked(pd, index, bit, state["mark"])
        total_loops = state["loops"] + added_loops
        # Keep every crossingless-circle factor explicitly over F2.
        name = f"level{level}-local{index}-row{original}-bit{bit}"
        ordinary, signs = SKEIN["kh"](child, 0, name, args, receipt["runs"], deadline)
        ordinary = tensor_unlink(ordinary, total_loops)
        ranks = SKEIN["reduced"](ordinary)
        moved, shift = SKEIN["shift"](ranks, signs, state["signs"], bit)
        h, q = source_h - shift[0], quantum - shift[1]
        dim_src, dim_dst = ranks[h, q], ranks[h + 2, q]
        child_note = {"bit": bit, "run": name, "loops": total_loops, "added_loops": added_loops,
                      "mark": mark, "shift": shift, "degrees": [h, q], "dims": [dim_src, dim_dst]}
        local_note["children"].append(child_note)
        child_rows = state["rows"][:index] + state["rows"][index + 1:]
        cumulative = [old + step for old, step in zip(state["shift_to_mirror"], shift)]
        children.append({"pd": child, "ranks": ranks, "rows": child_rows, "mark": mark,
                         "loops": total_loops, "signs": signs, "degrees": [h, q],
                         "shift_to_mirror": cumulative, "level": level + 1})
        shifted.append(moved)
    ranks = SKEIN["skein"](shifted[1], state["ranks"], shifted[0])
    source_maps = ranks.get((source_h, quantum), [0, 0, 0])
    target_maps = ranks.get((target_h, quantum), [0, 0, 0])
    local_note.update(source_map_ranks=source_maps, target_map_ranks=target_maps)
    parent_src = state["ranks"][source_h, quantum]
    parent_dst = state["ranks"][target_h, quantum]
    for child_note in local_note["children"]:
        dim_src, dim_dst = child_note["dims"]
        bit = child_note["bit"]
        if bit == 1:
            onto = source_maps[0] == parent_src
            terminal = onto and target_maps[0] == 0
            eligible = onto and dim_src == 1 and dim_dst < parent_dst
        else:
            injective = target_maps[1] == parent_dst
            terminal = injective and dim_src == 0
            eligible = injective and dim_src == 1 and dim_dst < parent_dst
        child_note.update(terminal_zero=terminal, eligible=eligible)
    print(f"level {level}, original row {original}: "
          f"child dimensions {[c['dims'] for c in local_note['children']]}, "
          f"maps ({source_maps}, {target_maps})", flush=True)
    return local_note, children


def state_summary(state):
    h, q = state["degrees"]
    return {k: v for k, v in state.items() if k != "ranks"} | {
        "pd_sha256": E01A["pd_digest"](state["pd"]),
        "dims": [state["ranks"][h, q], state["ranks"][h + 2, q]],
    }


def descend(args, receipt):
    state = calibrate(args, receipt)
    deadline = time.monotonic() + 600
    for _ in range(4):
        level = {"state": state_summary(state), "trials": []}
        receipt["levels"].append(level)
        options = []
        for index in range(min(12, len(state["pd"]))):
            trial, children = examine(state, index, args, receipt, deadline)
            level["trials"].append(trial)
            for child_note, child in zip(trial["children"], children):
                bit = child_note["bit"]
                choice = {"local_index": index, "original_row": trial["original_row"], "bit": bit}
                if child_note["terminal_zero"]:
                    level["choice"] = choice
                    receipt.update(terminal="certified zero", leaf=state_summary(child))
                    print(f"Certified zero at {choice}", flush=True)
                    return
                if child_note["eligible"]:
                    options.append((child_note["dims"][1], index, bit, choice, child))
        if not options:
            receipt.update(terminal="no qualifying child", leaf=state_summary(state))
            return
        _, _, _, choice, state = min(options, key=lambda option: option[:3])
        level["choice"] = choice
        print(f"Advanced to {choice}, target rank {state_summary(state)['dims'][1]}", flush=True)
    receipt.update(terminal="depth bound", leaf=state_summary(state))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--java", required=True)
    parser.add_argument("--jar", required=True)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    receipt = {"jar_sha256": SKEIN["JAR_SHA"], "levels": [], "runs": []}
    with args.output.open("x") as out:
        try:
            descend(args, receipt)
            receipt["status"] = "completed"
        except Exception as exc:
            receipt.update(status="stopped", reason=str(exc))
            raise
        finally:
            json.dump(receipt, out, separators=(",", ":"))
            out.write("\n")


if __name__ == "__main__":
    main()
