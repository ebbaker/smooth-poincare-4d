"""Build CERT-E25 and replay its sampled routes on exact ordered based words."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import subprocess
import tempfile
import time

from e23_k3_control import Ledger, canonical_pair
from e18_ak_orbit_replay import canonical_word, free_reduce, inverse


DIRECTORY = Path(__file__).resolve().parent
DRIVER = DIRECTORY / "e25_interleaved.cpp"
E19 = DIRECTORY / "e19_two_ended_basis.cpp"
E16 = DIRECTORY / "e16_n2_height.cpp"
TWISTS = (("xy", "y"), ("xY", "y"), ("x", "yx"), ("x", "yX"))
SIGNED_BASES = tuple(
    tuple(inverse(letter) if signs & (1 << index) else letter
          for index, letter in enumerate(order))
    for order in (("x", "y"), ("y", "x"))
    for signs in range(4)
)
SAMPLES = ("first_outside_baseline", "first_interleaved",
           "first_interleaved_both", "first_plateau_exit", "first_at_max_depth")


def image(word, basis):
    x, y = basis
    lookup = {"x": x, "X": inverse(x), "y": y, "Y": inverse(y)}
    return free_reduce("".join(lookup[letter] for letter in word))


def inverse_signed(basis):
    return tuple(
        letter if source.islower() else inverse(letter)
        for target in ("x", "y")
        for letter, source in zip(("x", "y"), basis)
        if source.lower() == target
    )


class ExactLedger(Ledger):
    def __init__(self, start):
        super().__init__(start)
        self.labels = [0, 1]
        self.changed_labels = []

    def record(self, move, index=None, argument=None):
        if move == "swap":
            self.pair.reverse()
            self.labels.reverse()
            self.steps.append({"move": "swap", "after": list(self.pair)})
            return
        if move == "right_multiply":
            self.changed_labels.append(self.labels[index])
        super().record(move, index, argument)

    def basis(self, basis, inverse_basis):
        basis = tuple(basis)
        inverse_basis = tuple(inverse_basis)
        identity = ("x", "y")
        assert tuple(image(w, basis) for w in inverse_basis) == identity
        assert tuple(image(w, inverse_basis) for w in basis) == identity
        if basis == identity:
            return
        self.pair[:] = [image(word, basis) for word in self.pair]
        self.steps.append({"move": "basis", "basis": list(basis),
                           "inverse_basis": list(inverse_basis), "after": list(self.pair)})

    def signed_basis(self, index):
        basis = SIGNED_BASES[index]
        self.basis(basis, inverse_signed(basis))

    def normalize_pair(self, target):
        assert canonical_pair(self.pair) == canonical_pair(target)
        if canonical_word(self.pair[0]) != canonical_word(target[0]):
            self.record("swap")
        for index, word in enumerate(target):
            self.normalize(index, word)
        assert self.pair == list(target)

    def nielsen_steps(self, steps):
        lengths = [sum(map(len, self.pair))]
        for step in steps:
            twist_index = step["twist"]
            self.basis(TWISTS[twist_index], TWISTS[twist_index ^ 1])
            self.normalize_pair(canonical_pair(self.pair))
            self.signed_basis(step["signed_basis"])
            self.normalize_pair(step["to"])
            lengths.append(sum(map(len, self.pair)))
        assert all(a >= b for a, b in zip(lengths, lengths[1:]))
        return lengths

    def reduction(self, record):
        self.signed_basis(record["initial_signed_basis"])
        self.normalize_pair(canonical_pair(self.pair))
        lengths = self.nielsen_steps(record["steps"])
        assert self.pair == record["to"]
        return lengths

    def product(self, step):
        exit_lengths = self.nielsen_steps(step["exit_steps"])
        assert all(length == exit_lengths[0] for length in exit_lengths)
        assert self.pair == step["exit"]
        fixed = step["unchanged_index"]
        bridge = step["bridge"]
        relator = free_reduce(bridge + step["S"] + inverse(bridge))
        self.normalize(1 - fixed, step["R"])
        self.normalize(fixed, relator)
        self.record("right_multiply", 1 - fixed, fixed)
        assert canonical_word(self.pair[1 - fixed]) == canonical_word(step["cyclic_product"])
        self.normalize_pair(canonical_pair(self.pair))
        return self.reduction(step["reduction"])

    def reverse_moves(self, forward_ledger):
        assert self.pair == forward_ledger.pair
        for step in reversed(forward_ledger.steps):
            move = step["move"]
            if move == "basis":
                self.basis(step["inverse_basis"], step["basis"])
            elif move == "swap":
                self.record("swap")
            elif move == "invert":
                self.record("invert", step["relator_index"])
            elif move == "conjugate":
                self.record("conjugate", step["relator_index"], inverse(step["argument"]))
            elif move == "right_multiply":
                other = step["argument"]
                self.record("invert", other)
                self.record("right_multiply", step["relator_index"], other)
                self.record("invert", other)
            else:
                raise ValueError(move)


def route(start, record, height):
    ledger = ExactLedger(start)
    ledger.normalize_pair(canonical_pair(start))
    root_lengths = ledger.reduction(record["root_reduction"])
    product_lengths = [ledger.product(step) for step in record["products"]]
    peak = max(length for lengths in [root_lengths, *product_lengths] for length in lengths)
    assert peak <= height
    return ledger, {
        "canonical_peak": peak,
        "root_cyclic_lengths": root_lengths,
        "cyclic_lengths_after_product_then_during_reduction": product_lengths,
    }


def result(start, ledger):
    pairs = [start, *(step["after"] for step in ledger.steps)]
    move_names = ("basis", "swap", "invert", "conjugate", "right_multiply")
    return {
        "start": start,
        "end": ledger.pair,
        "based_peak_total": max(sum(map(len, pair)) for pair in pairs),
        "based_peak_single": max(len(word) for pair in pairs for word in pair),
        "product_replaced_original_relators": ledger.changed_labels,
        "move_counts": {move: sum(step["move"] == move for step in ledger.steps)
                        for move in move_names},
        "steps": ledger.steps,
    }


def add_replay(data):
    replay = {}
    for side in ("native", "ak"):
        found = data[side]
        start = data[side + "_input"]
        replay[side] = {}
        for sample in SAMPLES:
            record = found[sample]
            if record is None:
                continue
            ledger, profile = route(start, record, found["height"])
            if sample == "first_plateau_exit":
                assert any(step["exit_steps"] for step in record["products"])
            if sample == "first_interleaved_both":
                assert set(ledger.changed_labels) == {0, 1}
                for lengths in profile["cyclic_lengths_after_product_then_during_reduction"][:-1]:
                    if lengths[0] > lengths[-1]:
                        break
                else:
                    raise AssertionError("strict basis reduction between products missing")
            replay[side][sample] = {**result(start, ledger), **profile}
    meeting = data["meeting"]
    if meeting is not None:
        native_start = data["native_input"]
        ak_start = data["ak_input"]
        native, _ = route(native_start, meeting["native_route"], data["native"]["height"])
        ak, _ = route(ak_start, meeting["ak_route"], data["ak"]["height"])
        native.normalize_pair(meeting["oriented_native"])
        native.basis(meeting["basis"], meeting["inverse_basis"])
        native.normalize_pair(meeting["oriented_ak"])
        native.normalize_pair(ak.pair)
        native.reverse_moves(ak)
        assert native.pair == ak_start
        replay["meeting"] = result(native_start, native)
    return replay


def execute(bounds):
    declarations, marker, _ = E19.read_text().partition("\nint main(int argc, char** argv) {")
    if not marker:
        raise ValueError("frozen E19 main delimiter missing")
    compiler = os.environ.get("CXX", "c++")
    started = time.monotonic()
    with tempfile.TemporaryDirectory(prefix="cert-e25-") as tmp:
        unit = Path(tmp) / "search.cpp"
        binary = Path(tmp) / "search"
        unit.write_text(declarations + "\n" + DRIVER.read_text())
        subprocess.run([compiler, "-std=c++17", "-O3", "-Wall", "-Wextra", "-Wpedantic",
                        "-Wno-unused-const-variable", "-Wno-unused-function", "-I", str(DIRECTORY),
                        str(unit), "-o", str(binary)], check=True)
        execution = subprocess.run([str(binary), *map(str, bounds)],
                                   check=True, stdout=subprocess.PIPE, text=True, timeout=360)
    data = json.loads(execution.stdout)
    data["execution"] = {
        "bounds": bounds,
        "system": platform.platform(),
        "machine": platform.machine(),
        "compiler": subprocess.check_output([compiler, "--version"], text=True).splitlines()[0],
        "python": platform.python_version(),
        "driver_and_input_sha256": {path.name: hashlib.sha256(path.read_bytes()).hexdigest()
                                    for path in (DRIVER, E19, E16, Path(__file__),
                                                 DIRECTORY / "e23_k3_control.py",
                                                 DIRECTORY / "e18_ak_orbit_replay.py")},
        "wall_seconds_including_compile": round(time.monotonic() - started, 6),
    }
    return data


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bounds", nargs=6, type=int, default=[26, 24, 250_000, 250_000, 15_000_000, 170],
                        metavar=("NATIVE_H", "AK_H", "NATIVE_CAP", "AK_CAP", "EMISSIONS", "SECONDS"))
    parser.add_argument("--output", type=Path)
    parser.add_argument("--replay", type=Path, help="recheck an already generated result")
    args = parser.parse_args()
    if args.replay is not None:
        data = json.loads(args.replay.read_text())
        assert data["based_replay"] == add_replay(data)
        print("Exact based replay passed.")
        return
    data = execute(args.bounds)
    data["based_replay"] = add_replay(data)
    output = json.dumps(data, indent=2) + "\n"
    if args.output is not None:
        args.output.write_text(output)
    else:
        print(output, end="")


if __name__ == "__main__":
    main()
