"""CERT E49: length-four comparisons from the E31 prefix to the P4 control."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import groupby, product
import json
from pathlib import Path
import platform
import runpy
from time import monotonic

from e27_e31_replay import elementary
from e34_terminal_quotient import (
    HERE, HNN_REPLAY, K3, NATIVE, OPERATIONS, PROJECTIONS, SOURCE, WORD_CAP,
    evaluate_projection, inverse, multiply_relator, orient_and_lift, quotient_fingerprint,
    read_pinned, signed_order,
)
from e36_two_factors import Budget, FreeProduct, Limit as PlacementLimit, check_slot, compact, reverse_factors
from e38_five_boundaries import sign
from e40_marked_letter import ATTEMPT_CAP, STATE_CAP, TIME_CAP, Limit, MarkedGraph, boundary_state, reduce_word
from e42_native_four import update_rows
from e44_native_control_middle import CANDIDATE_CAP, DESCENT_CAP, Shortening, midpoint, verify_inverse_witness


TAG_CAP = 2048
OPTIONAL_PLACEMENTS = 300_000
PINS = {
    "e40_marked_letter_receipt.json": "42f1ee18e1234d30ade0c449eed6db2ee9e552fe271ef5cecedca2b962f15e1b",
    "e41_marked_arc_replay_receipt.json": "5fcf82c5c91956d2a552adec11f3c848001c181411b32ff3c37717547d555cab",
    "e44_native_control_middle_receipt.json": "b11bb7324d015f78310fdde0dd32690e09bb3a71190d01486369b0917f4c7b39",
    "e45_control_middle_replay_receipt.json": "3ef9fee712a9e6437fd42f6c05ed7b35a468061b8493568966b39b6df4f11931",
}


class ProjectionBudget(Budget):
    def placement(self, lane):
        self.check_time()
        if sum(self.placements.values()) == OPTIONAL_PLACEMENTS:
            raise PlacementLimit("projected_placement_cap")
        self.placements[lane] += 1


def all_tags():
    result = {"fast": [], "double": [], "alternating": []}
    signs = tuple(product((1, -1), repeat=4))
    for index, pattern in enumerate(product(OPERATIONS, repeat=4)):
        slots, eps = tuple(zip(*pattern))
        blocks = [list(group) for _, group in groupby(slots)]
        category = "alternating" if len(blocks) == 4 else "double" if len(blocks) == 3 and len(blocks[1]) == 2 else "fast"
        rows = update_rows(SOURCE, pattern)
        for swap, mask in product(range(2), range(4)):
            tag = 8 * index + 4 * swap + mask
            target = signed_order(K3, swap, mask)
            matrix, basis, backwards, expanded, source = orient_and_lift(SOURCE, rows, target)
            local = 8 * (16 * slots[0] + signs.index(eps)) + 4 * swap + mask
            result[category].append({"tag": tag, "old_alternating_tag": local if category == "alternating" else None,
                                     "shape": slots, "schedule": pattern, "target_swap": swap,
                                     "target_inversion_mask": mask, "source": source, "target": target,
                                     "basis": basis, "inverse_basis": backwards, "matrix": matrix,
                                     "expanded": expanded, "blocks": len(blocks)})
    assert {name: len(tags) for name, tags in result.items()} == {"fast": 1536, "double": 256, "alternating": 256}
    return result


def canonical_held(data):
    return (1 - data["shape"][-1]) ^ data["target_swap"]


def singleton_fast(data, hnn):
    last = data["shape"][-1]
    source_slot = last if data["blocks"] <= 2 else 1 - last
    held = canonical_held(data)
    if data["source"] is None:
        return [data["tag"], held, source_slot, "word_cap", None, None]
    incoming = quotient_fingerprint(data["source"][source_slot], "P4", held, hnn)
    outgoing = quotient_fingerprint(data["target"][last], "P4", held, hnn)
    if held == 0:
        assert incoming != outgoing  # E04/E05 and E07/E10 cover both exact source slots.
        if source_slot == 1:
            assert incoming[0] == 5
    return [data["tag"], held, source_slot, "excluded" if incoming != outgoing else "survives", incoming, outgoing]


def load_previous(filename):
    data = (HERE / filename).read_bytes()
    if sha256(data).hexdigest() != PINS[filename]:
        raise ValueError(f"Unexpected E49 input bytes for {filename}")
    return json.loads(data)


def previous_coverage(alternating):
    e40, e41, e44, e45 = (load_previous(name) for name in PINS)
    early = {row["tag"]: row for row in e40["tags"] if row["result"].startswith("excluded")}
    late = {row["tag"]: row for row in e45["rows"] if row["class"] == "E31" and row["result"] == "excluded"}
    early_checked = {row["tag"] for row in e41["rows"] if row["outcome"] == "excluded"}
    late_checked = {row["tag"] for row in e44["tags"] if row["kind"] == "E31" and row["result"] == "excluded"}
    assert not early.keys() & late.keys() and early.keys() | late.keys() == set(range(256))
    assert len(early) == 158 and len(late) == 98
    assert len(early.keys() - early_checked) == 12 and len(late.keys() - late_checked) == 91
    residual = {}
    records = []
    for data in alternating:
        old = data["old_alternating_tag"]
        if old in early:
            record = early[old]
            direction = slice(None, None, -1 if data["shape"][0] else 1)
            old_source = record["source_update_order"][direction]
            old_target = record["target_update_order"][direction]
            checked = old in early_checked
            name = "E40"
        else:
            record = late[old]
            old_source, old_target = record["aligned"], record["target"]
            checked = old in late_checked
            name = "E45"
        assert data["source"] == tuple(old_source) and data["target"] == tuple(old_target)
        assert list(data["basis"]) == record["basis"] and list(data["inverse_basis"]) == record["inverse_basis"]
        assert [list(row) for row in data["matrix"]] == record["matrix"]
        records.append([data["tag"], old, name, checked])
        if not checked:
            residual[old] = (name, data)
    return records, residual


def plan_rows(data, shortening):
    plans = []
    for slot, left, right, words in midpoint(data["source"], data["target"], data["schedule"]):
        preparation = shortening.shortest(words, data["basis"], data["inverse_basis"])
        plans.append({**preparation, "slot": slot, "left": left, "right": right})
    if data["shape"][1] == data["shape"][2]:
        outer = data["shape"][0]
        A, B = data["source"][::(-1 if outer else 1)]
        C, D = data["target"][::(-1 if outer else 1)]
        a, b, c, d = (eps for _, eps in data["schedule"])
        assert plans[outer]["original_words"] == (A, sign(B, a), sign(D, d), inverse(C))
        expected = (B, sign(A, b), sign(B, a*b), sign(D, -d*c), sign(C, c), inverse(D))
        assert boundary_state(plans[1 - outer]["original_words"]) == boundary_state(expected)
        plans.sort(key=lambda row: len(row["original_words"]))
    else:
        plans.sort(key=lambda row: (row["cyclic_length_after"], len(row["state"]), row["slot"]))
    return plans


def named_midpoint(row, witness):
    terms = list(witness["original_boundary_indices_and_whiskers"])
    words, forward = row["original_words"], len(row["left"])
    # Restore the literal source-list then inverse-target-list order by Hurwitz exchanges.
    for index in range(len(words)):
        position = next(k for k, (label, _) in enumerate(terms) if label == index)
        while position > index:
            left_id, left_by = terms[position - 1]
            right_id, right_by = terms[position]
            right_factor = reduce_word(right_by + words[right_id] + inverse(right_by))
            terms[position - 1] = (right_id, right_by)
            terms[position] = (left_id, reduce_word(inverse(right_factor) + left_by))
            position -= 1
    factors = tuple(reduce_word(by + words[index] + inverse(by)) for index, by in terms)
    lhs, rhs = reduce_word("".join(factors[:forward])), inverse(reduce_word("".join(factors[forward:])))
    assert lhs == rhs
    return {"midpoint": lhs, "source_factors": factors[:forward],
            "target_factors": tuple(inverse(factor) for factor in reversed(factors[forward:]))}


def surface_test(graph, row):
    before = graph.statistics()
    accepted = graph.solve(row["state"], balanced=True)
    result = {"slot": row["slot"], "boundaries": len(row["original_words"]), "before": before,
              "after": graph.statistics(), "result": "pass" if accepted else "fail"}
    if accepted:
        witness = verify_inverse_witness(graph, row)
        result["certificate"] = witness
        result["mounts"] = named_midpoint(row, witness)
    return result


def optional_projection(data, group):
    if canonical_held(data) != 1:
        return None
    projection = PROJECTIONS["P4", 1]
    last = data["shape"][-1]
    slot = 1 - last
    partner_word, source_word = data["target"][last], data["source"][slot]
    if any(sum(len(projection[1]["xy".index(letter.lower())]) for letter in word) > WORD_CAP
           for word in (partner_word, source_word)):
        return None
    partner, source = (evaluate_projection(word, projection) for word in (partner_word, source_word))
    factor_list = reverse_factors(data["schedule"])[slot]
    assert len(factor_list) == 2
    result, witness = check_slot(group, source, partner, factor_list)
    return {"slot": slot, "signs": factor_list, "source": compact(source), "terminal_partner": compact(partner),
            "result": result, "witness": witness}


def controls(graph, shortening, hnn):
    rows = []
    schedule = ((0, -1), (1, 1), (1, -1), (0, 1))
    words = [("x", "y")]
    for (slot, eps), whisker in zip(schedule, ("x", "y", "Y", "X")):
        words.append(multiply_relator(words[-1], slot, eps, whisker))
    fixture = {"source": words[0], "target": words[-1], "schedule": schedule,
               "shape": (0, 1, 1, 0), "basis": ("x", "y"), "inverse_basis": ("x", "y")}
    for plan in plan_rows(fixture, shortening):
        result = surface_test(graph, plan)
        assert result["result"] == "pass"
        rows.append({"plan": plan, "result": result})
    hnn_result = quotient_fingerprint(K3[1], "P4", 0, hnn)
    assert hnn_result == quotient_fingerprint(inverse(K3[1]), "P4", 0, hnn) == (3, (2, 3))
    projection = PROJECTIONS["P4", 1]
    assert all(not evaluate_projection(word, projection) for word in (K3[1], inverse(K3[1])))
    assert tuple(evaluate_projection(word, projection) for word in projection[2]) == (((0, 1),), ((1, 1),))
    assert quotient_fingerprint(K3[0], "P4", 1, hnn) == quotient_fingerprint(inverse(K3[0]), "P4", 1, hnn)
    return {"exact_signed_double_middle": words, "rows": rows, "hnn_control": hnn_result,
            "counts": graph.statistics()}


def run(progress=False):
    started = monotonic()
    native, _ = elementary(read_pinned("e31_ordered_classical_ledger.json"), NATIVE)
    assert native[-1] == SOURCE and len(native) == 67 and tuple(read_pinned("e23_k3_control_receipt.json")["seed_input"]) == K3
    assert len(native[34][0]) == len(SOURCE[0]) and SOURCE[0] in native[34][0] * 2
    assert len(NATIVE[1]) == len(SOURCE[1]) and SOURCE[1] in NATIVE[1] * 2
    graph = MarkedGraph(started)
    shortening = Shortening(graph)
    hnn = runpy.run_path(str(HNN_REPLAY))
    inputs = all_tags()
    fast = [singleton_fast(data, hnn) for data in inputs["fast"]]
    if progress:
        print("fast", Counter(row[3] for row in fast), flush=True)
    carried, residual = previous_coverage(inputs["alternating"])
    control_data = controls(graph, shortening, hnn)
    graph.first_literal_failure = None
    budget = ProjectionBudget()
    budget.started = started
    group = FreeProduct((3, 2), budget)
    passed, results, prepared = [], [], []
    cutoff = None
    prior_residual = list(residual.values())
    work = [("new_double", data) for data in inputs["double"]] + prior_residual
    for name, data in work:
        try:
            graph.check_time()
            plans = plan_rows(data, shortening) if data["source"] is not None else []
        except Limit as error:
            cutoff = str(error)
            break
        prepared.append((name, data, plans))
    priorities = {"new_double": 0, "E40": 1, "E45": 2}
    prepared.sort(key=lambda item: (priorities[item[0]],
                                   item[2][0]["cyclic_length_after"] if item[2] else float("inf"),
                                   item[1]["tag"]))
    preparation_cutoff = cutoff
    for name, data, plans in (() if preparation_cutoff else prepared):
        rows, projected = [], None
        results.append({"kind": name, "data": data, "plans": plans, "rows": rows})
        result = results[-1]
        if not plans:
            result["result"] = "word_cap"
            continue
        for row_index, plan in enumerate(plans):
            try:
                if name == "new_double" and row_index == 1:
                    projected = optional_projection(data, group)
                    result["projected_condition"] = projected
                    if projected and projected["result"] == "fail":
                        result["result"] = "excluded_projection"
                        break
                comparison = surface_test(graph, plan)
            except (Limit, PlacementLimit) as error:
                cutoff = str(error)
                result["result"] = "partial"
                result["stopped_row"] = plan["slot"]
                break
            rows.append(comparison)
            if comparison["result"] == "fail":
                result["result"] = "excluded_surface"
                break
            passed.append([name, data["tag"], plan["slot"], comparison["mounts"]["midpoint"]])
        if progress:
            print(name, data["tag"], result.get("result", "both_pass"), graph.statistics(), flush=True)
        if cutoff:
            break
        result.setdefault("result", "both_pass")

    visited = {row["data"]["tag"] for row in results}
    counts = Counter((row["kind"], row["result"]) for row in results)
    files = [HERE / name for name in PINS] + [Path(__file__), HNN_REPLAY]
    files += [HERE / name for name in ("e31_ordered_classical_ledger.json", "e23_k3_control_receipt.json",
                                      "e34_terminal_quotient.py", "e36_two_factors.py", "e38_five_boundaries.py",
                                      "e40_marked_letter.py", "e42_native_four.py", "e44_native_control_middle.py")]
    return {"task": "SP4-CERT-E49", "source": SOURCE, "target": K3,
            "bounds": {"alignments": TAG_CAP, "nontrivial_states": STATE_CAP, "endpoints_and_subsets": ATTEMPT_CAP,
                       "nielsen_evaluations": CANDIDATE_CAP, "shortening_steps_per_row": DESCENT_CAP,
                       "projected_placements": OPTIONAL_PLACEMENTS, "word": WORD_CAP, "seconds": TIME_CAP},
            "ordering": "E36 four-product tag numbering; fast rows first; then new double middle and E40/E45 residual batches",
            "max_expanded_alignment": max(max(data["expanded"]) for entries in inputs.values() for data in entries),
            "fast_row_fields": ["tag", "canonical_held_slot", "source_slot", "result", "source_fingerprint", "target_fingerprint"],
            "fast_counts": [[*key, n] for key, n in sorted(Counter((row[1], row[2], row[3]) for row in fast).items())],
            "fast_rows": fast, "fast_alignments": inputs["fast"],
            "prior_alternating_coverage": carried, "outstanding_prior_tags": sorted(residual),
            "surface_counts": [[*key, n] for key, n in sorted(counts.items())],
            "unstarted_surface_tags": [[name, data["tag"], data["old_alternating_tag"]] for name, data in work
                                       if data["tag"] not in visited],
            "cutoff": cutoff, "preparation_cutoff": preparation_cutoff, "cutoff_details": graph.cutoff_details,
            "graph_counts": graph.statistics(), "shortening_counts": dict(shortening.counts),
            "max_nielsen_expanded": shortening.max_expanded, "projected_placements": dict(budget.placements),
            "first_literal_failure": graph.first_literal_failure, "single_row_passes": passed,
            "both_slots_pass": [row["data"]["tag"] for row in results if row["result"] == "both_pass"],
            "surfaces": results, "controls": control_data,
            "input_hashes": {path.name: sha256(path.read_bytes()).hexdigest() for path in files},
            "execution": {"seconds": round(monotonic() - started, 6), "python": platform.python_version(),
                          "platform": platform.platform()}}


def compact_receipt(result):
    result["fast_alignments"] = [[row["tag"], row["matrix"], row["basis"], row["inverse_basis"], row["expanded"]]
                                 for row in result["fast_alignments"]]
    result["fast_alignment_fields"] = ["tag", "matrix", "basis", "inverse_basis", "expanded_source_lengths"]
    result["fast_quotient_encoding"] = "held 0 uses HNN length and residues; held 1 uses a/A and b in C3*C2"
    for row in result["fast_rows"]:
        if row[1] == 1 and row[4] is not None:
            row[4:] = [compact(fingerprint) for fingerprint in row[4:]]
    for row in result["surfaces"]:
        tested_slots = {test["slot"] for test in row["rows"]}
        if "stopped_row" in row:
            tested_slots.add(row["stopped_row"])
        row["plans"] = [{key: plan[key] for key in ("slot", "original_words", "state", "cyclic_length_before",
                          "cyclic_length_after", "shortening", "undo_shortening")}
                        for plan in row["plans"] if plan["slot"] in tested_slots]
        for test in row["rows"]:
            test.pop("before")
            test.pop("after")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e49_prefix_control_four_receipt.json")
    parser.add_argument("--progress", action="store_true")
    args = parser.parse_args()
    result = run(args.progress)
    compact_receipt(result)
    compact_keys = ("fast_rows", "fast_alignments", "prior_alternating_coverage", "surfaces")
    tables = {name: result.pop(name) for name in compact_keys}
    parts = [json.dumps(result, indent=2)[:-2]]
    for name, rows in tables.items():
        parts.append(f',\n  "{name}": [\n')
        parts.append(",\n".join("    " + json.dumps(row, separators=(",", ":")) for row in rows))
        parts.append("\n  ]")
    payload = "".join(parts) + "\n}\n"
    if len(payload.encode()) >= 1024**2:
        raise ValueError("Receipt reaches the repository size limit")
    args.output.write_text(payload)
    print(json.dumps({key: result[key] for key in ("fast_counts", "surface_counts", "cutoff", "graph_counts",
                                                   "projected_placements", "both_slots_pass", "execution")}))


if __name__ == "__main__":
    main()
