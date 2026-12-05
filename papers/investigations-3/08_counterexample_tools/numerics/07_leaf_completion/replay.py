"""Finish the frozen E01d leaf ranks and test at most one selected successor."""

import argparse
import json
from pathlib import Path
import runpy
import time


HERE = Path(__file__).resolve().parent
DESCENT = runpy.run_path(str(HERE.parent / "05_skein_descent" / "replay.py"))
SKEIN = DESCENT["SKEIN"]
E01A = DESCENT["E01A"]
LEAF_PD_SHA = "5d74e7829cd1cb7156777a148a8070e8fa603a3851f226c539d3ba55aa086c9e"
LEAF_LABEL = "level0-local8-row9-bit1"


def verify_leaf(args, receipt, deadline, state):
    archive = json.loads((HERE.parent / "05_skein_descent" / "receipt.json").read_bytes())
    entries = {r["label"]: r for r in archive["runs"]}
    if archive["status"] != "completed" or archive["jar_sha256"] != SKEIN["JAR_SHA"]:
        raise ValueError("Unexpected E01c receipt")
    choice = archive["levels"][0]["choice"]
    if choice != {"local_index": 8, "original_row": 9, "bit": 1}:
        raise ValueError("Unexpected previous crossing choice")
    leaf, loops, mark = DESCENT["smooth_marked"](state["pd"], choice["local_index"], 1, state["mark"])
    if E01A["pd_digest"](leaf) != LEAF_PD_SHA or leaf != entries[LEAF_LABEL]["pd"]:
        raise ValueError("Leaf PD differs from the frozen marked diagram")
    if loops != 0 or mark != 3 or mark != archive["leaf"]["mark"]:
        raise ValueError("Unexpected basepoint image or detached circle on the leaf")
    signs = SKEIN["orientations"](leaf)[1]
    if signs != entries[LEAF_LABEL]["signs"] or signs.count(1) != 6 or signs.count(-1) != 20:
        raise ValueError("Unexpected leaf signing")
    fresh, fresh_signs = SKEIN["kh"](leaf, loops, "leaf-control", args, receipt["runs"], deadline)
    if fresh != DESCENT["archived_table"](entries[LEAF_LABEL]) or fresh_signs != signs:
        raise ValueError("Fresh leaf table disagrees with the archived exact table")
    recent = receipt["runs"][-1]
    if recent["input_sha256"] != entries[LEAF_LABEL]["input_sha256"]:
        raise ValueError("Fresh leaf native input has a different hash")

    reduced = SKEIN["reduced"](fresh)
    one, shift = SKEIN["shift"](reduced, signs, state["signs"], 1)
    zero_pd, zero_loops, zero_mark = DESCENT["smooth_marked"](
        state["pd"], choice["local_index"], 0, state["mark"])
    zero_entry = entries["level0-local8-row9-bit0"]
    if (zero_pd, zero_loops, zero_mark) != (zero_entry["pd"], 0, 3):
        raise ValueError("Previous row-9 complement disagrees with the archive")
    zero_signs = SKEIN["orientations"](zero_pd)[1]
    if zero_signs != zero_entry["signs"]:
        raise ValueError("Previous row-9 complement orientation mismatch")
    zero, other_shift = SKEIN["shift"](
        SKEIN["reduced"](DESCENT["archived_table"](zero_entry)), zero_signs, state["signs"], 0)
    ranks = SKEIN["skein"](one, state["ranks"], zero)
    old_h, old_q = state["degrees"]
    source_maps = ranks[old_h, old_q]
    target_maps = ranks[old_h + 2, old_q]
    if shift != [0, -1] or (source_maps, target_maps) != ([1, 0, 0], [6, 1, 0]):
        raise ValueError("Previous row-9 grading shifts or arrows failed to replay")

    i = choice["local_index"]
    remaining = state["rows"][:i] + state["rows"][i + 1:]
    h, q = old_h - shift[0], old_q - shift[1]
    if [h, q] != [-10, -22] or [reduced[h, q], reduced[h + 2, q]] != [1, 6]:
        raise ValueError("Unexpected leaf square degrees or dimensions")
    state = {"pd": leaf, "rows": remaining, "loops": loops, "mark": mark,
             "signs": signs, "level": 1, "degrees": [h, q],
             "shift_to_mirror": [8, 22], "ranks": reduced}
    if DESCENT["state_summary"](state) != archive["leaf"]:
        raise ValueError("Complete fresh leaf marking differs from its receipt")
    trials = archive["levels"][1]["trials"]
    if [(t["local_index"], t["original_row"]) for t in trials] != list(enumerate(remaining[:12])):
        raise ValueError("Cannot establish the interval of crossings already tested")
    receipt["verified_row_9"] = {"shifts_0_1": [other_shift, shift],
                                 "source_map_ranks": source_maps, "target_map_ranks": target_maps,
                                 "previous_indices": list(range(12))}
    print("Fresh marked leaf and both preceding skein arrows verified", flush=True)
    return state


def examine_level(state, indices, args, deadline, receipt):
    notes = {"state": DESCENT["state_summary"](state), "trials": [], "viable": []}
    receipt["levels"].append(notes)
    options = []
    for i in indices:
        trial, children = DESCENT["examine"](state, i, args, receipt, deadline)
        notes["trials"].append(trial)
        for child_note, child in zip(trial["children"], children):
            bit = child_note["bit"]
            option = {"local_index": i, "original_row": trial["original_row"], "bit": bit,
                      "dims": child_note["dims"], "terminal_zero": child_note["terminal_zero"]}
            if child_note["terminal_zero"]:
                notes["viable"].append(option)
                notes["choice"] = option
                receipt.update(terminal="certified zero", leaf=DESCENT["state_summary"](child))
                return None
            if child_note["eligible"]:
                notes["viable"].append(option)
                options.append((child_note["dims"][1], i, bit, option, child))
    if options:
        _, _, _, option, child = min(options, key=lambda items: items[:3])
        notes["choice"] = option
        return child
    return None


def replay(args, receipt):
    state = DESCENT["calibrate"](args, receipt)
    deadline = time.monotonic() + 300
    state = verify_leaf(args, receipt, deadline, state)
    successor = examine_level(state, range(12, 26), args, deadline, receipt)
    if receipt.get("terminal"):
        return
    if successor is None:
        receipt.update(terminal="no qualifying leaf crossing", leaf=DESCENT["state_summary"](state))
        return
    if len(successor["pd"]) != 25:
        raise ValueError("Successor does not have the expected crossing count")
    frontier = examine_level(successor, range(25), args, deadline, receipt)
    if not receipt.get("terminal"):
        endpoint = frontier if frontier is not None else successor
        receipt.update(terminal="two-level bound" if frontier is not None else "no qualifying successor crossing",
                       leaf=DESCENT["state_summary"](endpoint))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--java", required=True)
    parser.add_argument("--jar", required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    receipt = {"jar_sha256": SKEIN["JAR_SHA"], "levels": [], "runs": []}
    with args.output.open("x") as out:
        try:
            replay(args, receipt)
            receipt["status"] = "completed"
        except Exception as exc:
            receipt.update(status="stopped", reason=str(exc))
            raise
        finally:
            json.dump(receipt, out, separators=(",", ":"))
            out.write("\n")


if __name__ == "__main__":
    main()
