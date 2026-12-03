"""Run the frozen SP4-DCR-E13 permutation search with exact integer arithmetic."""

from itertools import permutations


def cycle_types(remaining, minimum_length=1):
    """Yield the nondecreasing integer partitions of a degree."""
    if remaining == 0:
        yield ()
        return
    for length in range(minimum_length, remaining + 1):
        for tail in cycle_types(remaining - length, length):
            yield (length,) + tail


def cycle_type_representative(lengths):
    """Use consecutive labels in each cycle, starting at zero."""
    images = []
    for length in lengths:
        start = len(images)
        images.extend(range(start + 1, start + length))
        images.append(start)
    return tuple(images)


def inverse(permutation):
    result = [0] * len(permutation)
    for point, image in enumerate(permutation):
        result[image] = point
    return tuple(result)


def is_transitive(x, y):
    reached = {0}
    frontier = [0]
    while frontier:
        point = frontier.pop()
        for image in (x[point], y[point]):
            if image not in reached:
                reached.add(image)
                frontier.append(image)
    return len(reached) == len(x)


def word_permutation(factors):
    """Evaluate each word with the rightmost factor acting first."""
    images = tuple(range(len(factors[0])))
    for factor in reversed(factors):
        images = tuple(factor[point] for point in images)
    return images


def defect(permutation):
    visited = set()
    cycles = 0
    for start in range(len(permutation)):
        if start in visited:
            continue
        cycles += 1
        point = start
        while point not in visited:
            visited.add(point)
            point = permutation[point]
    return len(permutation) - cycles


def search():
    print("n  candidates  transitive  min_sum  min_count")
    for degree in range(2, 9):
        candidates = 0
        transitive_pairs = 0
        minimum = 2 * degree
        minimum_count = 0
        for lengths in cycle_types(degree):
            x = cycle_type_representative(lengths)
            x_inv = inverse(x)
            for y in permutations(range(degree)):
                candidates += 1
                if not is_transitive(x, y):
                    continue
                transitive_pairs += 1
                y_inv = inverse(y)
                r1 = word_permutation((x_inv, y, y, x, y_inv, y_inv, y_inv))
                r2 = word_permutation((x_inv, y, x, x, y_inv, x_inv, x_inv))
                d1, d2 = defect(r1), defect(r2)
                defect_sum = d1 + d2
                if 2 * defect_sum < degree - 1:
                    print(f"Witness in degree {degree} (images on labels 0..{degree - 1})")
                    print(f"x={x}\ny={y}\nr1={r1}\nr2={r2}\nd1={d1}, d2={d2}")
                    return
                if defect_sum < minimum:
                    minimum = defect_sum
                    minimum_count = 0
                if defect_sum == minimum:
                    minimum_count += 1
        print(f"{degree:1d}  {candidates:10d}  {transitive_pairs:10d}"
              f"  {minimum:7d}  {minimum_count:9d}", flush=True)


if __name__ == "__main__":
    search()
