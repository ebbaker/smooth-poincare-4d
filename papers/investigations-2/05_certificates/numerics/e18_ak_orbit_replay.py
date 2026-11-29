"""Independent terminal free-basis orbit replay for CERT-E18."""

from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import tempfile


HEIGHT = 22
AK_WORDS = ("xyxYXY", "xxxYYYY")
EXPECTED_COMPONENT = (21900, "22434a51deeccec9")


def inverse(word):
    return word[::-1].swapcase()


def free_reduce(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == letter.swapcase():
            stack.pop()
        else:
            stack.append(letter)
    return "".join(stack)


def canonical_word(word):
    word = free_reduce(word)
    start, stop = 0, len(word)
    while start < stop and word[start] == word[stop - 1].swapcase():
        start += 1
        stop -= 1
    word = word[start:stop]
    return min(
        (sign[i:] + sign[:i] for sign in (word, inverse(word)) for i in range(len(sign))),
        default="",
    )


def exponents(word):
    return tuple(word.count(letter) - word.count(letter.upper()) for letter in "xy")


def lift(matrix):
    """Reduce a unimodular matrix by Euclidean rows, then undo on words."""
    rows = [list(row) for row in matrix]
    undo = []

    def swap():
        rows.reverse()
        undo.append((0, 1, "swap"))

    def negate(i):
        rows[i] = [-entry for entry in rows[i]]
        undo.append((i, i, "negate"))

    def add(i, j, multiple):
        if multiple:
            rows[i] = [a + multiple * b for a, b in zip(rows[i], rows[j])]
            undo.append((i, j, -multiple))

    while rows[1][0]:
        quotient = rows[0][0] // rows[1][0]
        add(0, 1, -quotient)
        swap()
    for i in range(2):
        if rows[i][i] < 0:
            negate(i)
    add(0, 1, -rows[0][1])
    assert rows == [[1, 0], [0, 1]], matrix

    words = ["x", "y"]
    for i, j, operation in reversed(undo):
        if operation == "swap":
            words.reverse()
        elif operation == "negate":
            words[i] = inverse(words[i])
        else:
            factor = words[j] if operation > 0 else inverse(words[j])
            words[i] = free_reduce(words[i] + factor * abs(operation))
    assert tuple(map(exponents, words)) == matrix, (matrix, words)
    return tuple(words)


def targets():
    vectors = []
    for x in range(1 - HEIGHT, HEIGHT):
        for y in range(1 - HEIGHT, HEIGHT):
            length = abs(x) + abs(y)
            if 0 < length < HEIGHT:
                vectors.append(((x, y), length))

    a = tuple(map(exponents, AK_WORDS))
    assert a == ((1, -1), (3, -4))
    examined, accepted = 0, 0
    finite_orbit = {}
    for (r, nr) in vectors:
        for (s, ns) in vectors:
            if nr + ns > HEIGHT or abs(r[0] * s[1] - r[1] * s[0]) != 1:
                continue
            examined += 1
            # Left multiply B by A^-1. The images of x and y occupy rows.
            matrix = tuple(tuple(k * ri - si for ri, si in zip(r, s)) for k in (4, 3))
            u, v = lift(matrix)
            substitution = dict(zip("xyXY", (u, v, inverse(u), inverse(v))))
            images = tuple(free_reduce("".join(substitution[c] for c in w)) for w in AK_WORDS)
            assert tuple(map(exponents, images)) == (r, s)
            canonical = tuple(sorted(map(canonical_word, images)))
            if sum(map(len, canonical)) <= HEIGHT:
                accepted += 1
                finite_orbit.setdefault(canonical, (u, v))
    return examined, accepted, finite_orbit


def replay_component():
    # Reuse the frozen E15 search without the original main or higher levels.
    source = Path(__file__).resolve().with_name("e15_n2_replay.cpp").read_text()
    declarations, separator, _ = source.partition("\nint main() {")
    assert separator
    driver = r"""
int main() {
    const Pair start = canonical({relation("Xyyx", "yyy"), relation("Yxxy", "xxx")});
    const auto result = search(start, Pair{}, {}, 22, true,
                               Clock::now() + std::chrono::seconds(200));
    require(result.stop == "complete" && result.expanded == result.queue.size(),
            "height 22 must exhaust");
    for (const auto& vertex : result.queue)
        std::cout << (*vertex.pair)[0] << ',' << (*vertex.pair)[1] << '\n';
}
"""
    with tempfile.TemporaryDirectory(prefix="cert-e18-") as scratch:
        unit = Path(scratch) / "component.cpp"
        binary = Path(scratch) / "component"
        unit.write_text(declarations + "\n" + driver)
        subprocess.run([os.environ.get("CXX", "c++"), "-std=c++17", "-O3", unit, "-o", binary],
                       check=True)
        rows = subprocess.check_output([binary], text=True).splitlines()
    assert len(set(rows)) == len(rows)
    digest = 14695981039346656037
    for byte in ("\n".join(sorted(rows)) + "\n").encode("ascii"):
        digest = ((digest ^ byte) * 1099511628211) & ((1 << 64) - 1)
    assert (len(rows), f"{digest:016x}") == EXPECTED_COMPONENT
    return {tuple(row.split(",")) for row in rows}


def main():
    examined, accepted, finite_orbit = targets()
    component = replay_component()
    intersection = sorted(component.intersection(finite_orbit))
    records = [
        {"height": sum(map(len, pair)), "canonical": pair, "basis": basis}
        for pair, basis in finite_orbit.items()
    ]
    records.sort(key=lambda row: (row["height"], row["canonical"]))
    target_bytes = "".join(f"{a},{b}\n" for a, b in sorted(finite_orbit)).encode("ascii")
    print(json.dumps({
        "candidate_matrices": examined,
        "retained_matrices": accepted,
        "targets": records,
        "target_sha256": sha256(target_bytes).hexdigest(),
        "height22_component": len(component),
        "intersection": intersection,
    }, indent=2))


if __name__ == "__main__":
    main()
