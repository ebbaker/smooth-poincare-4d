"""Reproduce the E26 held-word comparisons and expand the promoted paths."""

from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import platform
import subprocess
import sys
import tempfile
import time

from e18_ak_orbit_replay import canonical_word, free_reduce, inverse
from e23_k3_control import Ledger, canonical_pair, cyclic_decomposition
from e26_finite import witnesses


DIRECTORY = Path(__file__).resolve().parent
TARGETS = [(target, height) for target in ("ak", "k3") for height in (24, 26, 28)]
HELD_HEIGHTS = (32, 38, 44, 50, 54)
PROMOTED = {
    "two_changed_native_relators": ("ak", 24, 4838, 67557, "XXyyyxYxYYYxY"),
    "ak_degree_eight_separation": ("ak", 28, 5656, 51210, "XXXYxYYYxyyyyyyXYxy"),
    "k3_degree_nine_survivor": ("k3", 24, 1961, 34509, "XXXYxxxYXXyxxxyyyXY"),
}


def load_from_graph(binary, *arguments):
    return json.loads(subprocess.check_output([binary, *map(str, arguments)],
                                              text=True, timeout=366))


def check_path(source, vertex, height, held=None):
    before = canonical_pair(source)
    assert sum(map(len, before)) <= height
    for edge in vertex["path"]:
        assert tuple(edge["from"]) == before
        unchanged = edge["unchanged_index"]
        assert unchanged in (0, 1)
        assert free_reduce(edge["g"]) == edge["g"]
        assert canonical_word(edge["R"]) == before[1 - unchanged]
        assert canonical_word(edge["S"]) == before[unchanged]
        assert held is None or before[unchanged] == held
        word = edge["R"] + edge["g"] + edge["S"] + inverse(edge["g"])
        _, cyclic_product = cyclic_decomposition(word)
        assert cyclic_product == edge["cyclic_product"]
        before = canonical_pair((cyclic_product, before[unchanged]))
        assert before == tuple(edge["to"])
        assert sum(map(len, before)) <= height
    assert before == tuple(vertex["state"])


def elementary_ledger(start, vertex):
    """Keep the initial relator indices and make every conjugation elementary."""
    ledger = Ledger(start)
    changed_indices = []
    for edge in vertex["path"]:
        assert canonical_pair(ledger.pair) == tuple(edge["from"])
        fixed_class = edge["from"][edge["unchanged_index"]]
        unchanged = [canonical_word(word) for word in ledger.pair].index(fixed_class)
        changed = 1 - unchanged
        changed_indices.append(changed)
        connector = edge["g"]
        ledger.normalize(unchanged, free_reduce(connector + edge["S"] + inverse(connector)))
        ledger.normalize(changed, edge["R"])
        ledger.record("right_multiply", changed, unchanged)
        assert canonical_pair(ledger.pair) == tuple(edge["to"])
        for index, word in enumerate(ledger.pair):
            ledger.normalize(index, canonical_word(word))
    assert canonical_pair(ledger.pair) == tuple(vertex["state"])
    visited_pairs = [start, *(step["after"] for step in ledger.steps)]
    return {
        "generators": ["x", "y"],
        "start": start,
        "end": ledger.pair,
        "changed_relator_indices_zero_based_in_product_order": changed_indices,
        "move_counts": {name: sum(step["move"] == name for step in ledger.steps)
                        for name in ("invert", "conjugate", "right_multiply")},
        "based_peak_total": max(sum(map(len, pair)) for pair in visited_pairs),
        "based_peak_single": max(len(word) for pair in visited_pairs for word in pair),
        "steps": ledger.steps,
    }


def partner(vertex, held):
    first, second = vertex["state"]
    assert (first == held) != (second == held)
    return second if first == held else first


def pairing(match):
    held = match["held"]
    return (held, partner(match["native"], held), partner(match["target"], held))


def aggregate(binary):
    with ThreadPoolExecutor(max_workers=len(TARGETS)) as pool:
        sweeps = list(pool.map(lambda arguments: load_from_graph(binary, *arguments), TARGETS))

    native_search = None
    target_searches = []
    locations = defaultdict(list)
    promoted = {}
    for (target, height), sweep in zip(TARGETS, sweeps):
        metadata = {key: sweep[key] for key in ("native_root", "state_limit", "seconds_limit_each",
                    "native_radius", "native_search", "native_depth_counts", "native_held_count")}
        elapsed = metadata["native_search"].pop("elapsed_seconds_from_sweep_start")
        if native_search is None:
            native_search = metadata
        assert native_search == metadata
        target_searches.append({"target": target, "target_root": sweep["target_root"],
                                "search": sweep["target_search"], "native_seconds": elapsed,
                                "incidences": len(sweep["matches"]),
                                "shared_classes": len({pair["held"] for pair in sweep["matches"]})})
        for match in sweep["matches"]:
            key = pairing(match)
            here = [target, height, match["native"]["index"], match["target"]["index"]]
            locations[key].append(here)
            check_path(sweep["native_root"], match["native"], metadata["native_search"]["height"])
            check_path(sweep["target_root"], match["target"], height)
            for label, specification in PROMOTED.items():
                if (*here, match["held"]) == specification:
                    promoted[label] = {"location": here, "comparison": key,
                                       "native": match["native"], "target": match["target"],
                                       "native_ledger": elementary_ledger(sweep["native_root"], match["native"]),
                                       "target_ledger": elementary_ledger(sweep["target_root"], match["target"])}
    assert promoted.keys() == PROMOTED.keys()

    comparisons_by_held = defaultdict(list)
    for held, native, target in sorted(locations):
        comparisons_by_held[held].append((native, target))
    quotient_results = {}
    phase_one_survivors = []
    for held, comparisons in comparisons_by_held.items():
        found, summary = witnesses(held, comparisons)
        quotient_results[held] = summary
        phase_one_survivors.extend((held, *pair) for pair, witness in zip(comparisons, found)
                                   if witness is None)
        for pair, witness in zip(comparisons, found):
            key = (held, *pair)
            quotient_results[held].setdefault("comparisons", []).append({
                "partners": pair, "locations": locations[key], "first_witness": witness,
            })

    def held_search(key, height):
        result = load_from_graph(binary, "held", height, *key)
        held, native, target = key
        if result["path"] is not None:
            vertex = {"state": canonical_pair((held, target)), "path": result["path"]}
            check_path((held, native), vertex, height, held=held)
            result["elementary_ledger"] = elementary_ledger([held, native], vertex)
        return result

    follow_up = []
    requests = [(key, height) for key in phase_one_survivors for height in HELD_HEIGHTS]
    with ThreadPoolExecutor(max_workers=len(HELD_HEIGHTS)) as pool:
        held_results = dict(zip(requests, pool.map(lambda pair: held_search(*pair), requests)))
    for key in phase_one_survivors:
        held, *partners = key
        start = time.monotonic()
        found, summary = witnesses(held, [partners], max_degree=9)
        follow_up.append({"comparison": key, "locations": locations[key],
                          "held_rewrite_searches": [held_results[key, height] for height in HELD_HEIGHTS],
                          "permutation_summary": summary,
                          "permutation_seconds": time.monotonic() - start,
                          "first_witness": found[0]})

    old_receipt = json.loads((DIRECTORY / "e20_ak_join_receipt.json").read_text())
    old_keys = {(old_receipt["one_near_held_class"], canonical_word(native_search["native_root"][1]),
                 match["partner"]) for match in old_receipt["near_matches"]}
    native_root_classes = set(canonical_pair(native_search["native_root"]))
    return {
        "task": "SP4-CERT-E26",
        "input_revision": "7088ed5 with working CERT-E16, E18, E20, E23 artifacts",
        "source_sha256": {name: hashlib.sha256((DIRECTORY / name).read_bytes()).hexdigest()
                          for name in ("e16_n2_height.cpp", "e18_ak_orbit_replay.py",
                                       "e20_ak_join_receipt.json", "e23_k3_control.py")},
        "toolchain": {"platform": platform.platform(), "python": platform.python_version(),
                      "compiler": subprocess.check_output([os.environ.get("CXX", "c++"), "--version"],
                                                          text=True).splitlines()[0]},
        "native": native_search,
        "target_searches": target_searches,
        "distinct_held_classes": len(quotient_results),
        "distinct_partner_comparisons": len(locations),
        "comparisons_with_both_native_relators_changed":
            sum(not native_root_classes.intersection(key[:2]) for key in locations),
        "comparisons_repeated_from_e20": len(old_keys.intersection(locations)),
        "quotient_convention": "zero-based one-line permutations composed right to left",
        "quotient_tests_through_degree_seven": quotient_results,
        "follow_up_for_degree_seven_survivors": follow_up,
        "promoted_endpoints": promoted,
    }


def main():
    if len(sys.argv) == 2:
        result = aggregate(Path(sys.argv[1]).resolve())
    elif len(sys.argv) == 1:
        with tempfile.TemporaryDirectory(prefix="sp4-cert-e26-") as tmp:
            binary = Path(tmp) / "held_join"
            subprocess.run([os.environ.get("CXX", "c++"), "-std=c++17", "-O3", "-Wall", "-Wextra",
                            "-Wpedantic", DIRECTORY / "e26_held_join.cpp", "-o", binary], check=True)
            result = aggregate(binary)
    else:
        raise SystemExit("usage: e26_held_join.py [prebuilt_driver]")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
