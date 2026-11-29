"""Reproduce CERT-E23 and expand the positive control into based elementary moves."""

import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

from e18_ak_orbit_replay import canonical_word, free_reduce, inverse


def canonical_pair(pair):
    return tuple(sorted(map(canonical_word, pair)))


def cyclic_decomposition(word):
    """Return p, c for the freely reduced word p c p^-1."""
    word = free_reduce(word)
    start, end = 0, len(word)
    while start < end and word[start] == word[end - 1].swapcase():
        start += 1
        end -= 1
    return word[:start], word[start:end]


def normalization(word, target):
    """Find a short inversion and explicit conjugator carrying word to target."""
    q, d = cyclic_decomposition(target)
    candidates = []
    for invert in (False, True):
        oriented_word = inverse(word) if invert else word
        p, c = cyclic_decomposition(oriented_word)
        for offset in range(len(c)):
            if c[offset:] + c[:offset] == d:
                prefix = c[:offset]
                conjugator = free_reduce(q + inverse(prefix) + inverse(p))
                candidates.append((len(conjugator) + int(invert), invert, conjugator))
    _, invert, conjugator = min(candidates)
    return invert, conjugator


class Ledger:
    def __init__(self, seed):
        self.pair = list(seed)
        self.steps = []

    def record(self, move, index, argument=None):
        word = self.pair[index]
        if move == "invert":
            self.pair[index] = inverse(word)
        elif move == "conjugate":
            assert argument in "xXyY" and len(argument) == 1
            self.pair[index] = free_reduce(argument + word + inverse(argument))
        elif move == "right_multiply":
            assert argument == 1 - index
            self.pair[index] = free_reduce(word + self.pair[argument])
        else:
            raise ValueError(move)
        step = {"move": move, "relator_index": index, "after": list(self.pair)}
        if argument is not None:
            step["argument"] = argument
        self.steps.append(step)

    def normalize(self, index, target):
        invert, conjugator = normalization(self.pair[index], target)
        if invert:
            self.record("invert", index)
        for letter in reversed(conjugator):
            self.record("conjugate", index, letter)
        assert self.pair[index] == target

    def undo_product(self, edge):
        assert canonical_pair(self.pair) == tuple(edge["to"])
        fixed_class = edge["from"][edge["unchanged_index"]]
        fixed_index = [canonical_word(w) for w in self.pair].index(fixed_class)
        changed_index = 1 - fixed_index
        g = edge["g"]
        fixed = free_reduce(g + edge["S"] + inverse(g))
        changed = free_reduce(edge["R"] + fixed)
        self.normalize(changed_index, changed)
        self.normalize(fixed_index, inverse(fixed))
        self.record("right_multiply", changed_index, fixed_index)
        assert self.pair[changed_index] == edge["R"]
        assert canonical_pair(self.pair) == tuple(edge["from"])


def expand(data):
    ledger = Ledger(data["seed_input"])
    reversed_products = []
    for edge in reversed(data["ak_to_seed_canonical_path"]):
        first_step = len(ledger.steps)
        ledger.undo_product(edge)
        reversed_products.append([first_step, len(ledger.steps)])
    for index, target in enumerate(data["ak_input"]):
        ledger.normalize(index, target)
    assert ledger.pair == data["ak_input"]
    return {
        "generators": ["x", "y"],
        "kind": "pure rank-two Andrews–Curtis",
        "start": data["seed_input"],
        "end": ledger.pair,
        "steps": ledger.steps,
        "reverse_product_step_ranges_zero_based_half_open": reversed_products,
        "move_counts": {move: sum(step["move"] == move for step in ledger.steps)
                        for move in ("invert", "conjugate", "right_multiply")},
        "canonical_path_peak": max(sum(map(len, edge["to"]))
                                   for edge in data["ak_to_seed_canonical_path"]),
        "based_peak_total": max(sum(map(len, step["after"])) for step in ledger.steps),
        "based_peak_single": max(len(word) for step in ledger.steps for word in step["after"]),
    }


def build_and_run():
    directory = Path(__file__).resolve().parent
    frozen = (directory / "e19_two_ended_basis.cpp").read_text()
    declarations, marker, _ = frozen.partition("\nint main(int argc, char** argv) {")
    assert marker
    driver = (directory / "e23_k3_control.cpp").read_text()
    with tempfile.TemporaryDirectory(prefix="cert-e23-") as tmp:
        unit = Path(tmp) / "control.cpp"
        binary = Path(tmp) / "control"
        unit.write_text(declarations + "\n" + driver)
        subprocess.run([os.environ.get("CXX", "c++"), "-std=c++17", "-O3",
                        "-Wall", "-Wextra", "-Wpedantic", "-Wno-unused-const-variable",
                        "-I", directory, unit, "-o", binary], check=True)
        return json.loads(subprocess.check_output([binary], text=True, timeout=180))


def main():
    # Accept recorded traversal data for quick elementary ledger replay.
    data = json.loads(Path(sys.argv[1]).read_text()) if len(sys.argv) == 2 else build_and_run()
    data["elementary_k3_to_ak"] = expand(data)
    print(json.dumps(data, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
