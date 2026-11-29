"""Compare the E31 producing receipt with the independent return-ball and based replay."""

import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path

from e27_ledger_replay import (
    AK, HERE, NATIVE, canon, e30_portal, e31_search, height, key, product_step,
)


def reduce_word(word):
    stack = []
    for letter in word:
        assert letter in "xXyY"
        if stack and stack[-1] == letter.swapcase():
            stack.pop()
        else:
            stack.append(letter)
    return "".join(stack)


def inverse(word):
    return "".join(c.swapcase() for c in reversed(word))


def apply_basis(word, basis):
    x, y = basis
    letters = {"x": x, "X": inverse(x), "y": y, "Y": inverse(y)}
    return reduce_word("".join(letters[c] for c in word))


def elementary(ledger, exact_start):
    pair = tuple(ledger["start"])
    assert pair == exact_start
    states = [pair]
    moves = Counter()
    for entry in ledger["steps"]:
        kind = entry["move"]
        moves[kind] += 1
        if kind == "swap":
            pair = pair[::-1]
        elif kind == "basis":
            basis, backwards = (entry[field] for field in ("basis", "inverse_basis"))
            for one, other in ((basis, backwards), (backwards, basis)):
                assert [apply_basis(word, other) for word in one] == ["x", "y"]
            pair = tuple(apply_basis(word, basis) for word in pair)
        else:
            slot = entry["relator_index"]
            assert slot in (0, 1)
            word = pair[slot]
            if kind == "invert":
                word = inverse(word)
            elif kind == "conjugate":
                a = entry["argument"]
                assert len(a) == 1
                word = reduce_word(a + word + inverse(a))
            elif kind == "right_multiply":
                assert entry["argument"] == 1 - slot
                word = reduce_word(word + pair[1 - slot])
            else:
                raise ValueError(kind)
            updated = list(pair)
            updated[slot] = word
            pair = tuple(updated)
        assert pair == tuple(entry["after"])
        states.append(pair)
    assert pair == tuple(ledger["end"])
    assert all(moves[name] == count for name, count in ledger["move_counts"].items())
    assert sum(moves.values()) == sum(ledger["move_counts"].values())
    assert max(sum(map(len, pair)) for pair in states) == ledger["based_peak_total"]
    assert max(len(word) for pair in states for word in pair) == ledger["based_peak_single"]
    return states, moves


def witness(data, report):
    sampled = data["outside_native_witness"]
    ledger = data["based_outside_native_witness"]
    states, moves = elementary(ledger, NATIVE)
    assert moves["basis"] == 0
    portal = e30_portal()
    assert tuple(data["portal_based"]) == states[12] == tuple(portal["raw_end"])
    assert tuple(data["portal_canonical"]) == canon(states[12])
    assert states[1:13] == [tuple(step["after"]) for step in portal["based_history"]]
    edges = sampled["products"]
    sections = ledger["product_sections_zero_based_half_open"]
    assert len(edges) == len(sections) == sampled["radius"] + 2
    assert moves["right_multiply"] == 3 + len(edges)
    endpoint = tuple(data["portal_canonical"])
    heights = []
    last_end = None
    for edge, section in zip(edges, sections):
        preparation, stop = section["preparation_step_range"]
        multiply = section["multiply_step_index"]
        canonicalize, end = section["canonicalization_step_range"]
        assert stop == multiply and canonicalize == multiply + 1 and canonicalize <= end
        assert preparation == last_end if last_end is not None else preparation >= 12
        assert endpoint == tuple(edge["from"]) == states[preparation]
        endpoint, factors = product_step(endpoint, edge, edge["bridge"])
        assert endpoint == tuple(edge["to"]) == states[end]
        step = ledger["steps"][multiply]
        slot = step["relator_index"]
        assert step["move"] == "right_multiply" and edge["unchanged_index"] == 1 - slot
        assert (states[multiply][slot], states[multiply][1 - slot]) == factors
        heights.append(height(endpoint))
        last_end = end
    assert last_end == len(states) - 1 and endpoint == states[-1]
    assert tuple(edges[1]["to"]) in report["exact_seeds"]
    assert heights == ledger["canonical_product_heights"]
    assert 27 <= heights[0] <= 36 and all(n <= 26 for n in heights[1:])
    assert tuple(sampled["key"]) == key(endpoint)
    return {"radius": sampled["radius"], "steps": len(states) - 1, "endpoint": endpoint,
            "product_heights": heights, "based_peak_total": ledger["based_peak_total"],
            "exact_key": sampled["key"]}


def signed_rotations(word):
    return sorted({w[i:] + w[:i] for w in (word, inverse(word)) for i in range(len(w))})


def products(pair, bound):
    for fixed, partner in (pair, pair[::-1]):
        room = (bound - len(partner) - 2 * len(fixed)) // 2
        for r in signed_rotations(partner):
            for s in signed_rotations(fixed):
                overlap = canon((r + s, fixed))
                if height(overlap) <= bound:
                    yield overlap
                if room <= 0:
                    continue
                candidates = [c for c in "xXyY" if c not in (r[0], r[-1].swapcase())]
                while candidates:
                    bridge = candidates.pop()
                    if bridge[-1] not in (s[-1], s[0].swapcase()):
                        yield canon((r + bridge + s + inverse(bridge), fixed))
                    if len(bridge) < room:
                        candidates.extend(bridge + c for c in "xXyY" if c != bridge[-1].swapcase())


def digest(pairs):
    value = 14695981039346656037
    for pair in sorted(pairs):
        for symbol in (",".join(pair) + "\n").encode("ascii"):
            value = ((value ^ symbol) * 1099511628211) % 2**64
    return f"{value:016x}"


def per_layer(data, report):
    assert report["status"] == "radius_exhausted"
    layers = [set(report["exact_seeds"])]
    seen = set(layers[0])
    for depth in range(2):
        next_layer = set()
        emitted = 0
        for pair in layers[-1]:
            for successor in products(pair, 26):
                emitted += 1
                if successor not in seen:
                    next_layer.add(successor)
                    seen.add(successor)
        assert emitted == report["emissions_by_source_depth"][depth]
        layers.append(next_layer)
    summaries = []
    for i, (layer, expected) in enumerate(zip(layers, data["levels"])):
        keys = {key(pair) for pair in layer}
        assert len(layer) == expected["states"] and len(keys) == expected["keys"]
        assert digest(layer) == expected["state_fnv1a64"]
        assert digest(keys) == expected["key_fnv1a64"]
        summaries.append({"depth": i, "states": len(layer), "keys": len(keys),
                          "state_digest": digest(layer), "key_digest": digest(keys)})
    chosen = report["selected_witness"]
    assert chosen["endpoint"] in layers[chosen["radius"]]
    return summaries


def compare(data, report):
    assert tuple(data["native_input"]) == NATIVE and tuple(data["ak_input"]) == AK
    assert data["bounds"] == dict(portal_peak_min=27, portal_peak_max=36, extension_height=26,
                                  extension_radius=2, discovery_cap=150000, seconds_cap=180)
    assert list(map(tuple, data["root_representatives"])) == report["exact_seeds"]
    normalized_status = {"radius_exhausted": "exhausted_radius_2", "state_cap": "discovery_cap",
                         "seconds_cap": "seconds_cap"}
    assert data["status"] == normalized_status[report["status"]]
    for field, name in (("states", "discoveries_by_depth"), ("ak_hit_states", "target_matching_states"),
                        ("states_outside_native", "native_miss_states")):
        assert [level[field] for level in data["levels"]] == report[name]
    assert [level["emissions"] for level in data["levels"]] == report["emissions_by_source_depth"] + [0]
    assert sum(level["expanded"] for level in data["levels"]) == report["return_ball"][1]
    assert data["total_states"] == report["return_ball"][0]
    assert data["total_state_fnv1a64"] == report["return_ball"][-1]
    assert data["total_distinct_keys"] == report["return_ball_keys"][0]
    assert data["total_key_fnv1a64"] == report["return_ball_keys"][-1]
    assert data["total_distinct_keys_outside_native"] == report["native_miss_keys"]
    assert data["total_ak_hit_keys"] == report["target_matching_keys"]
    report["selected_witness"] = witness(data, report)
    report["verified_layers"] = per_layer(data, report)
    if data["ak_meeting"] is not None:
        joined = data["based_ak_meeting"]["full_chain"]
        states, moves = elementary(joined, NATIVE)
        assert states[-1] == AK
        report["joined_ledger"] = {"moves": dict(moves), "end": AK}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("graph_output", type=Path)
    parser.add_argument("--e31", type=Path, default=HERE / "e31_valley_receipt.json")
    parser.add_argument("--e25", type=Path, default=HERE / "e25_interleaved_receipt.json")
    args = parser.parse_args()
    a, b = [json.loads(path.read_text()) for path in (args.e25, args.e31)]
    result = e31_search(a, args.graph_output.read_text())
    compare(b, result)
    result["input_sha256"] = {path.name: hashlib.sha256(path.read_bytes()).hexdigest()
                              for path in (args.e25, args.e31)}
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
