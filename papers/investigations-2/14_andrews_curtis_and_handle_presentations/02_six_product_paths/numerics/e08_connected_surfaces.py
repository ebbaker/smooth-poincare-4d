"""Build and run the frozen CERT-E08 native inputs as independent processes."""

import os
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

from e02_native_replay import HELD, RECEIPTS, TAG, inv, load_receipt


def necklace(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == letter.swapcase():
            reduced.pop()
        else:
            reduced.append(letter)
    while len(reduced) >= 2 and reduced[0] == reduced[-1].swapcase():
        reduced = reduced[1:-1]
    text = "".join(reduced)
    return min((text[i:] + text[:i] for i in range(len(text))), default="")


def state(genus, words):
    return genus, tuple(sorted(filter(None, map(necklace, words)), key=lambda w: (len(w), w)))


def replay(report, genus, words):
    """Check the successful postorder cut tree independently of the C++ search."""
    stack = []
    for line in report.split("Witness (children precede their parent)\n", 1)[1].splitlines():
        match = re.fullmatch(r"g=(\d+) \[([XYxy ]*)\] (.*)", line)
        parent_genus = int(match[1])
        parent_words = tuple(match[2].split())
        detail = match[3]
        parent = state(parent_genus, parent_words)
        assert parent == (parent_genus, parent_words)
        if detail == "constant":
            assert parent_words == ()
        elif detail == "annulus":
            assert len(parent_words) == 2 and necklace(inv(parent_words[0])) == parent_words[1]
        else:
            edge = re.fullmatch(
                r"(join|nonseparating|separating) \((\d+),(\d+)\)-\((\d+),(\d+)\)"
                r"(?: partition=(\d+) left_g=(\d+))?",
                detail,
            )
            kind = edge[1]
            first, position, mate, index = map(int, edge.groups()[1:5])
            a, b = parent_words[first], parent_words[mate]
            assert a[position] == b[index].swapcase()
            tail = a[position + 1:] + a[:position]
            if kind == "join":
                assert first != mate
                rest = [w for i, w in enumerate(parent_words) if i not in (first, mate)]
                merged = tail + b[index + 1:] + b[:index]
                assert stack.pop() == state(parent_genus, [*rest, merged])
            else:
                assert first == mate
                rest = [w for i, w in enumerate(parent_words) if i != first]
                cut = (index - position - 1) % len(a)
                left, right = tail[:cut], tail[cut + 1:]
                if kind == "nonseparating":
                    assert parent_genus > 0
                    assert stack.pop() == state(parent_genus - 1, [*rest, left, right])
                else:
                    bits, left_genus = map(int, edge.groups()[5:])
                    assert 0 <= bits < 2**len(rest) and 0 <= left_genus <= parent_genus
                    left_words = [left, *(w for i, w in enumerate(rest) if bits & (1 << i))]
                    right_words = [right, *(w for i, w in enumerate(rest) if bits & (1 << i) == 0)]
                    assert stack.pop() == state(parent_genus - left_genus, right_words)
                    assert stack.pop() == state(left_genus, left_words)
        stack.append(parent)
    assert stack == [state(genus, words)]


def run(binary, label, genus, words):
    args = [binary, str(genus), *words]
    result = subprocess.run(args, capture_output=True, text=True, timeout=121, check=False)
    assert result.returncode in (0, 2), result.stderr
    assert len(result.stdout.encode()) <= 2**20
    outcome = result.stdout.splitlines()[0].split()[0]
    assert (result.returncode == 2) == (outcome == "CAP")
    if outcome == "YES":
        replay(result.stdout, genus, words)
    print(f"{label}\n{result.stdout}", flush=True)
    return outcome


def main():
    receipt = load_receipt(*RECEIPTS[1])
    mount = next(row for row in receipt["mounts"] if row["tag"] == TAG)
    assert TAG == 168 and mount["slot"] == HELD == 1
    h = mount["shared_H"]
    u, v = mount["partners"]
    assert mount["left_mount"]["middle"] == [u, h] and mount["right_mount"]["middle"] == [v, h]
    one = (v, inv(u))
    with TemporaryDirectory(prefix="acs-e08-") as temp:
        binary = Path(temp) / "e08_connected_surfaces"
        source = Path(__file__).with_suffix(".cpp")
        subprocess.run([os.environ.get("CXX", "c++"), "-std=c++20", "-O3", "-Wall", "-Wextra",
                        "-pedantic", str(source), "-o", str(binary)], check=True)
        run(binary, "Native H cuff", 1, (*one, h, inv(h)))
        double_low = run(binary, "Native partner double", 1, one * 2)
        if double_low == "NO":
            run(binary, "Native partner double", 2, one * 2)
        elif double_low == "CAP":
            print("Native partner double g=2 remains open after the g=1 cap", flush=True)
        assert run(binary, "Native degree-one control", 1, one) == "NO"
        assert run(binary, "Native degree-one control", 2, one) == "YES"
        assert run(binary, "Annulus control", 0, ("xy", "YX")) == "YES"
        assert run(binary, "Pair-of-pants control", 0, ("x", "y", "YX")) == "YES"


if __name__ == "__main__":
    main()
