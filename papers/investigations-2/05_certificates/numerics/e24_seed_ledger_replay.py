"""Independently check the signed based CERT-E23 ledger and its canonical edges."""

from collections import Counter
from copy import deepcopy
import json
from pathlib import Path
import sys


ALPHABET = "xXyY"
INVERSE = dict(zip(ALPHABET, "XxYy"))
START = ("XyyyxYYYY", "XYxxY")
TARGET = ("xyxYXY", "xxxYYYY")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def inverse(word):
    return "".join(INVERSE[letter] for letter in reversed(word))


def reduce_word(word):
    require(all(letter in INVERSE for letter in word), "invalid signed letter")
    while True:
        for index, (a, b) in enumerate(zip(word, word[1:])):
            if INVERSE[a] == b:
                word = word[:index] + word[index + 2:]
                break
        else:
            return word


def cyclic_reduce(word):
    word = reduce_word(word)
    while len(word) > 1 and INVERSE[word[0]] == word[-1]:
        word = word[1:-1]
    return word


def cyclic_class(word):
    word = cyclic_reduce(word)
    return min((rotation[i:] + rotation[:i]
                for rotation in (word, inverse(word)) for i in range(len(word))),
               default="")


def canonical_pair(pair):
    return tuple(sorted(cyclic_class(word) for word in pair))


def replay_canonical(edges):
    pair = canonical_pair(TARGET)
    peak = sum(map(len, pair))
    for row, edge in enumerate(edges):
        require(tuple(edge["from"]) == pair, f"canonical source {row}")
        fixed_index = edge["unchanged_index"]
        require(type(fixed_index) is int and fixed_index in (0, 1), f"canonical index {row}")
        r, s, g = (edge[key] for key in ("R", "S", "g"))
        require(cyclic_reduce(r) == r and cyclic_class(r) == pair[1-fixed_index],
                f"changed representative {row}")
        require(cyclic_reduce(s) == s and cyclic_class(s) == pair[fixed_index],
                f"held representative {row}")
        require(reduce_word(g) == g, f"nonreduced connector {row}")
        product = cyclic_reduce(r + g + s + inverse(g))
        require(product == edge["cyclic_product"], f"cyclic product {row}")
        pair = canonical_pair((pair[fixed_index], product))
        require(tuple(edge["to"]) == pair, f"canonical destination {row}")
        peak = max(peak, sum(map(len, pair)))
    require(len(edges) == 5 and pair == canonical_pair(START), "wrong canonical endpoint or count")
    return peak


def replay_based(ledger, edges):
    require(ledger["generators"] == ["x", "y"], "changed generator list")
    require(ledger["kind"] == "pure rank-two Andrews–Curtis", "unexpected move family")
    pair = tuple(ledger["start"])
    require(pair == START and tuple(ledger["end"]) == TARGET, "wrong ordered inputs")
    states = [pair]
    counts = Counter()
    steps = ledger["steps"]
    for number, step in enumerate(steps, 1):
        move, index = step["move"], step["relator_index"]
        require(type(index) is int and index in (0, 1), f"relator index at step {number}")
        args = set(step) - {"move", "relator_index", "after"}
        argument = step.get("argument")
        word = pair[index]
        if move == "invert":
            require(not args, f"inversion operands at step {number}")
            product = inverse(word)
        elif move == "conjugate":
            require(args == {"argument"} and isinstance(argument, str) and argument in INVERSE,
                    f"one signed conjugating letter at step {number}")
            product = argument + word + INVERSE[argument]
        elif move == "right_multiply":
            require(args == {"argument"} and type(argument) is int and argument == 1-index,
                    f"different multiply operand at step {number}")
            product = word + pair[argument]
        else:
            raise ValueError(f"nonprimitive move at step {number}")
        changed = reduce_word(product)
        pair = (changed, pair[1]) if index == 0 else (pair[0], changed)
        require(tuple(step["after"]) == pair, f"literal based state at step {number}")
        counts[move] += 1
        states.append(pair)
    require(pair == TARGET and dict(counts) == ledger["move_counts"], "endpoint or counts")

    ranges = ledger["reverse_product_step_ranges_zero_based_half_open"]
    require(len(ranges) == len(edges), "wrong number of reverse blocks")
    cursor = 0
    for (begin, end), edge in zip(ranges, reversed(edges)):
        require(cursor == begin < end <= len(steps), "reverse block boundaries")
        require(canonical_pair(states[begin]) == tuple(edge["to"]), "reverse block source")
        require(canonical_pair(states[end]) == tuple(edge["from"]), "reverse block target")
        require([i for i in range(begin, end) if steps[i]["move"] == "right_multiply"] == [end-1],
                "reverse block multiplication mismatch")
        changed_index = steps[end-1]["relator_index"]
        r, s, g = (edge[key] for key in ("R", "S", "g"))
        held = reduce_word(g + s + inverse(g))
        before = states[end-1]
        require(before[changed_index] == reduce_word(r + held)
                and before[1-changed_index] == inverse(held)
                and states[end][changed_index] == r, "reverse product operands")
        cursor = end
    require(all(step["move"] != "right_multiply" for step in steps[cursor:]),
            "unexpected product in endpoint normalization")

    total_peak = max(sum(map(len, state)) for state in states)
    single_peak = max(len(word) for state in states for word in state)
    require(total_peak == ledger["based_peak_total"] and single_peak == ledger["based_peak_single"],
            "based length peaks")
    return dict(counts), total_peak, single_peak


def main():
    receipt = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).with_name(
        "e23_k3_control_receipt.json")
    payload = json.loads(receipt.read_text())
    require(payload["seed_input"] == list(START) and payload["ak_input"] == list(TARGET),
            "wrong frozen endpoints")
    edges, ledger = payload["ak_to_seed_canonical_path"], payload["elementary_k3_to_ak"]
    cyclic_peak = replay_canonical(edges)
    require(cyclic_peak == ledger["canonical_path_peak"] <= 22, "canonical peak")
    counts, total_peak, single_peak = replay_based(ledger, edges)

    altered = deepcopy(ledger)
    step = altered["steps"][1]
    require(step["move"] == "conjugate" and step["argument"] == "Y", "regression input")
    step["argument"] = "y"
    try:
        replay_based(altered, edges)
    except ValueError as error:
        require(str(error) == "literal based state at step 2", f"unexpected corruption error: {error}")
    else:
        raise ValueError("altered conjugation passed")

    print(json.dumps({"canonical_products": len(edges), "canonical_peak": cyclic_peak,
                      "elementary_moves": sum(counts.values()), "move_counts": counts,
                      "based_peak_total": total_peak, "based_peak_single": single_peak,
                      "start": START, "end": TARGET,
                      "corruption": "step 2 conjugator Y replaced with y, rejected at step 2"}))


if __name__ == "__main__":
    main()
