"""Independent connected-action census for the actual E47 native tag 182."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path
from time import monotonic

from e58_residual_action_replay import (
    action,
    action_letters,
    cycle_representative,
    cycle_type,
    histogram,
    partitions,
    weight,
)

HERE = Path(__file__).resolve().parent
E47 = "e47_realized_partners_receipt.json"
E47_HASH = "969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6"
E48 = "e48_realized_partner_replay_receipt.json"
E48_HASH = "be2b033b74fe4cb90349942229976095e89095b091dbf182fb19722e7e39155f"
DEGREES = (2, 3, 4, 5, 6, 7)
NODE_CAP = 90_000
ORBIT_CAP = 90_000
WORD_CAP = 15_000
TIME_CAP = 600
STRATA = ("all", "connected", "connected_even", "connected_not_all_even", "disconnected")


def read_locked(name, digest):
    contents = (HERE / name).read_bytes()
    assert sha256(contents).hexdigest() == digest
    return json.loads(contents)


def frozen_mount():
    canonical = read_locked(E47, E47_HASH)
    independent = read_locked(E48, E48_HASH)
    assert canonical["source"] == ["XyyxYYY", "YxxyXXX"]
    assert canonical["target"] == ["XyyyxYYYY", "XYxxY"]
    mount = next(row for row in canonical["mounts"] if row["tag"] == 182)
    replay = next(row for row in independent["mounts"] if row["tag"] == 182)
    assert replay["slot"] == mount["slot"] == 0
    assert replay["basis"] == mount["basis"] == ["YxYYY", "yyyX"]
    assert replay["inverse_basis"] == mount["inverse_basis"] == ["YYXYXYX", "YX"]
    assert replay["shared_H"] == mount["shared_H"] and replay["partners"] == mount["partners"]
    h, (u, v) = mount["shared_H"], mount["partners"]
    assert mount["left_ledger"]["end"] == [h, u]
    assert mount["right_ledger"]["end"] == [h, v]
    assert all(len(word) <= WORD_CAP for word in (h, u, v))
    return {"tag": 182, "slot": 0, "source": canonical["source"], "target": canonical["target"],
            "basis": mount["basis"], "inverse_basis": mount["inverse_basis"],
            "schedule": mount["schedule"], "H": h, "U": u, "V": v,
            "E47_sha256": E47_HASH, "E48_sha256": E48_HASH}


def orbit_mask(x, y):
    """Close the singleton {0} under both generators using simultaneous bit-set passes."""
    seen = 1
    while True:
        old = seen
        for source, (a, b) in enumerate(zip(x, y)):
            if old & (1 << source):
                seen |= (1 << a) | (1 << b)
        if old == seen:
            return seen


def even(kind, degree):
    return (degree - len(kind)) % 2 == 0


class Budget:
    def __init__(self):
        self.started = monotonic()
        self.nodes = 0
        self.orbits = 0

    def limit(self):
        if self.nodes >= NODE_CAP:
            return "nodes"
        if self.orbits >= ORBIT_CAP:
            return "orbits"
        if monotonic() - self.started >= TIME_CAP:
            return "time"
        return None


def compare_counters(histograms):
    result = {}
    for label, (a, b) in histograms.items():
        homs = sum(a.values())
        assert homs == sum(b.values())
        result[label] = {"weighted_homomorphisms": homs,
                         "U_histogram": histogram(a), "V_histogram": histogram(b),
                         "differs": a != b}
    totals = {label: item["weighted_homomorphisms"] for label, item in result.items()}
    assert totals["all"] == totals["connected"] + totals["disconnected"]
    assert totals["connected"] == totals["connected_even"] + totals["connected_not_all_even"]
    for sign_index in range(2):
        assert histograms["all"][sign_index] == (
            histograms["connected"][sign_index] + histograms["disconnected"][sign_index]
        )
        assert histograms["connected"][sign_index] == (
            histograms["connected_even"][sign_index] + histograms["connected_not_all_even"][sign_index]
        )
    return result


def census(degree, h, u, v, budget, *, direct=False):
    group = tuple(permutations(range(degree)))
    type_cache = {g: cycle_type(g) for g in group}
    kinds = tuple(partitions(degree))
    assert Counter(type_cache.values()) == {kind: weight(kind) for kind in kinds}
    x_generators = (
        ((x, 1) for x in group) if direct else ((cycle_representative(kind), weight(kind)) for kind in kinds)
    )
    full_mask = (1 << degree) - 1
    tallies = {label: (Counter(), Counter()) for label in STRATA}
    normalized = Counter()
    marked_misses = Counter()
    weighted_marked_misses = Counter()
    witnesses = {}
    raw_pairs = 0
    rows = []
    cutoff = None
    for x, class_weight in x_generators:
        kind_x = type_cache[x]
        class_counts = Counter()
        for y in group:
            if cutoff_reason := budget.limit():
                cutoff = {"reason": cutoff_reason, "x": x, "y": y}
                break
            budget.nodes += 1
            class_counts["pairs"] += 1
            raw_pairs += class_weight
            table = action_letters(x, y)
            if not action(h, table, identity_only=True):
                continue
            budget.orbits += 1
            class_counts["H_trivial"] += 1
            orbit = orbit_mask(x, y)
            supporting_stratum = ["all"]
            if orbit == full_mask:
                supporting_stratum.append("connected")
                parity = even(kind_x, degree) and even(type_cache[y], degree)
                supporting_stratum.append("connected_even" if parity else "connected_not_all_even")
            else:
                supporting_stratum.append("disconnected")
            images = (action(u, table), action(v, table))
            a, b = map(type_cache.__getitem__, images)
            for label in supporting_stratum:
                normalized[label] += 1
                class_counts[label] += 1
                left, right = tallies[label]
                left[a] += class_weight
                right[b] += class_weight
                if a != b:
                    marked_misses[label] += 1
                    weighted_marked_misses[label] += class_weight
                    if label not in witnesses:
                        witnesses[label] = {"x": x, "y": y, "H": action(h, table), "U": images[0],
                                            "V": images[1], "U_type": a, "V_type": b,
                                            "orbit_of_zero": [p for p in range(degree) if orbit & (1 << p)]}
        rows.append({"x": x, "cycle_type": kind_x, "weight": class_weight, **class_counts})
        if cutoff:
            break
    row_total = sum(row.get("pairs", 0) for row in rows)
    if cutoff is None:
        assert raw_pairs == len(group)**2
        assert row_total == (len(group)**2 if direct else len(group) * len(kinds))
    assert normalized["all"] == normalized["connected"] + normalized["disconnected"]
    records = compare_counters(tallies)
    for label, result in records.items():
        result.update({"normalized_homomorphisms": normalized[label],
                       "normalized_marked_mismatches": marked_misses[label],
                       "weighted_marked_mismatches": weighted_marked_misses[label],
                       "first_mismatch": witnesses.get(label)})
    return {"degree": degree, "normalized_pairs": row_total, "weighted_pairs": raw_pairs,
            "strata": records, "partition_rows": rows, "cutoff": cutoff}


def controls():
    h, u, v = "xx", "xyXY", "xxXX"
    direct = census(3, h, u, v, Budget(), direct=True)["strata"]
    weighted = census(3, h, u, v, Budget())["strata"]
    keys = ("weighted_homomorphisms", "U_histogram", "V_histogram")
    for label in STRATA:
        assert all(direct[label][key] == weighted[label][key] for key in keys)
    assert [direct[label]["weighted_homomorphisms"] for label in STRATA] == [24, 14, 2, 12, 10]
    assert direct["connected"]["U_histogram"] == [[[1, 1, 1], 2], [[3], 12]]
    assert direct["connected"]["V_histogram"] == [[[1, 1, 1], 14]]
    assert direct["connected_even"]["U_histogram"] == direct["connected_even"]["V_histogram"]
    return {"degree": 3, "words": [h, u, v], "raw_pairs": 36, "normalized_control_pairs": 18,
            "direct_strata": direct, "weighted_strata": weighted}


def run():
    budget = Budget()
    words = frozen_mount()
    control = controls()
    degrees = []
    separating_degree = None
    for degree in DEGREES:
        result = census(degree, words["H"], words["U"], words["V"], budget)
        degrees.append(result)
        if result["cutoff"]:
            break
        if any(row["differs"] for row in result["strata"].values()):
            separating_degree = degree
            break
    return {"task": "SP4-CERT-E62", "mount": words, "control": control, "degrees": degrees,
            "normalized_pairs": budget.nodes, "orbit_traversals": budget.orbits,
            "separating_degree": separating_degree, "elapsed_seconds": monotonic() - budget.started}


def compare_strata(own, peer):
    labels = {
        "full": "all", "transitive": "connected", "transitive_even": "connected_even",
        "transitive_not_even": "connected_not_all_even",
    }
    fields = (
        ("normalized_homomorphisms", "normalized_hits"), ("weighted_homomorphisms", "weighted_hits"),
        ("normalized_marked_mismatches", "normalized_marked_disagreements"),
        ("weighted_marked_mismatches", "weighted_marked_disagreements"),
        ("U_histogram", "U_histogram"), ("V_histogram", "V_histogram"), ("differs", "histograms_differ"),
    )
    for key, label in labels.items():
        for key_own, key_peer in fields:
            assert own[label][key_own] == peer[key][key_peer], (key, key_own, own[label], peer[key])


def compare_peer(report, peer):
    assert peer["task"] == "SP4-CERT-E61"
    own_mount = report["mount"]
    peer_mount = peer["mount"]
    for key in ("tag", "slot", "basis", "inverse_basis", "schedule", "H", "U", "V"):
        assert own_mount[key] == peer_mount[key], key
    assert own_mount["E47_sha256"] == peer_mount["source_ledger_sha256"]
    assert report["separating_degree"] == peer["first_histogram_exclusion"]
    assert len(report["degrees"]) == len(peer["results"])
    partition_count = 0
    for own, original in zip(report["degrees"], peer["results"]):
        for field in ("degree", "normalized_pairs", "weighted_pairs", "cutoff"):
            assert own[field] == original[field], (own["degree"], field)
        compare_strata(own["strata"], original["strata"])
        expected_rows = {tuple(kind): (wgt, pairs, hits) for kind, _, wgt, pairs, hits
                         in original["partition_X_weight_pairs_relator_hits"]}
        assert len(expected_rows) == len(own["partition_rows"])
        for row in own["partition_rows"]:
            assert (row["weight"], row["pairs"], row.get("H_trivial", 0)) == expected_rows[tuple(row["cycle_type"])]
            partition_count += 1
    synthetic = peer["synthetic_control_H_U_V"]
    compare_strata(census(3, *synthetic, Budget(), direct=True)["strata"],
                   peer["synthetic_control_direct_labeled"])
    compare_strata(census(3, *synthetic, Budget())["strata"],
                   peer["synthetic_control_census"]["strata"])
    literal = (own_mount[word] for word in ("H", "U", "V"))
    compare_strata(census(2, *literal, Budget(), direct=True)["strata"],
                   peer["literal_degree_two_direct_control"])
    return {"matched_degrees": len(report["degrees"]), "matched_partitions": partition_count,
            "matched_strata_per_degree": 4, "verified_E61_direct_controls": 2}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--compare", type=Path, help="compare the canonical E61 receipt")
    args = parser.parse_args()
    report = run()
    if args.compare:
        raw = args.compare.read_bytes()
        report["E61_comparison"] = compare_peer(report, json.loads(raw))
        report["E61_sha256"] = sha256(raw).hexdigest()
    if args.out:
        data = json.dumps(report, separators=(",", ":")) + "\n"
        assert len(data.encode()) < 1024**2
        args.out.write_text(data)
    print(json.dumps({key: value for key, value in report.items() if key not in {"mount", "control", "degrees"}},
                     indent=2))


if __name__ == "__main__":
    main()
