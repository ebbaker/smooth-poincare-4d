"""Replay the two based word disks of 2 December 2026, using the native relators."""

from collections import Counter


def inverse(word):
    return word[::-1].swapcase()


def reduce_word(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == letter.swapcase():
            stack.pop()
        else:
            stack.append(letter)
    return "".join(stack)


def cyclic_core(word):
    word = reduce_word(word)
    while len(word) >= 2 and word[0] == word[-1].swapcase():
        word = word[1:-1]
    return word


def whisker(path, left="", right=""):
    return [reduce_word(left + word + right) for word in path]


def join(*paths):
    result = [paths[0][0]]
    for path in paths:
        assert result[-1] == path[0], (result[-1], path[0])
        result.extend(path[1:])
    return result


def power_strip(k):
    # Use one first relator per step, keeping the vertex fixed.
    return [reduce_word("y" * (3*j) + "X" + "yy" * (k-j) + "x")
            for j in range(k+1)]


def check_disk(path, boundary):
    assert path[0] == boundary and path[-1] == ""
    relators = ["XyyxYYY", "XyxxYXX"]
    counts = Counter()
    for before, after in zip(path, path[1:]):
        core = cyclic_core(before + inverse(after))
        if not core:
            continue
        matches = [r for r in relators if len(core) == len(r)
                   and any(core in sign + sign for sign in (r, inverse(r)))]
        assert len(matches) == 1, (before, after, core)
        counts[matches[0]] += 1
    return tuple(counts[r] for r in relators)


def main():
    w = "yxxYXX"
    x_to_w = ["x", w]
    big_strip = join(whisker(power_strip(2), "X", "x"), power_strip(3))
    six_to_four = join(
        power_strip(2)[::-1],
        whisker(["X", inverse(w)], right="yyyyx"),
        whisker(x_to_w, inverse(w) + "yyyy"),
        whisker(big_strip, "xxy", "YXX"),
        whisker(big_strip[::-1], "xx", "XX"),
    )
    two = whisker(six_to_four, right="YYYY")
    three = join(power_strip(1)[::-1], whisker(two, "X", "x"))
    y_disk = join(whisker(three, right="YY"), [inverse(p) for p in two])
    x_disk = join(x_to_w, whisker(y_disk, right="xxYXX"),
                  whisker([inverse(p) for p in y_disk], "xx", "XX"))
    assert check_disk(y_disk, "y") == (25, 4)
    assert check_disk(x_disk, "x") == (50, 9)
    print("y: 25 first cells + 4 second cells; x: 50 first cells + 9 second cells")


if __name__ == "__main__":
    main()
