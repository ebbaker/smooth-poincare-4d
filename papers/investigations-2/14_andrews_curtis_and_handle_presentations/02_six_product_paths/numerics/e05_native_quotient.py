#!/usr/bin/env python3
"""CERT-E05: check the 82 E01 native tag-168 schedules in the B12 quotient."""

from collections import Counter
from itertools import product
import resource
import signal
import sys
from time import monotonic

from e01_rows import DEPTH, LABELS, SIGNS, TERMINALS, sign_string
from e02_native_replay import HELD, RECEIPTS, TAG, held_witness, load_receipt


P = 11
I = (1, 0, 0, 1)
X = (0, 10, 1, 2)
Y = (1, 0, 8, 1)
E01_COUNTS = {
    "AAABBA": (12, 0),
    "AABAAB": (8, 2),
    "AABBAA": (12, 0),
    "ABAABA": (8, 2),
    "ABABAB": (6, 2),
    "ABBAAA": (12, 0),
    "BAABAA": (8, 2),
    "BABABA": (6, 2),
}
PREFERRED = ("ABABAB", (1, -1, 1, -1, 1, -1), (-1, -1))


class CapReached(RuntimeError):
    pass


def require_within(label, value, limit):
    if value > limit:
        raise CapReached(f"{label} exceeds {limit}")


def time_cap(_signum, _frame):
    raise CapReached("wall time reaches 120 seconds")


def peak_rss():
    size = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    return size if sys.platform == "darwin" else size * 1024


def inverse(matrix):
    a, b, c, d = matrix
    return d, -b % P, -c % P, a


class Work:
    def __init__(self):
        self.multiplications = 0
        self.layered_states = 0
        self.neighbor_visits = 0

    def mul(self, left, right):
        self.multiplications += 1
        require_within("matrix multiplications", self.multiplications, 600_000)
        a, b, c, d = left
        e, f, g, h = right
        return ((a * e + b * g) % P, (a * f + b * h) % P,
                (c * e + d * g) % P, (c * f + d * h) % P)

    def conjugate(self, g, matrix):
        return self.mul(self.mul(g, matrix), inverse(g))

    def check_memory(self):
        require_within("peak RSS in bytes", peak_rss(), 128 * 2**20)


def e01_schedules():
    """Regenerate the row action and retain the eight E01 residual orders."""
    masks = (1, 1), (-1, -1)
    counts = Counter()
    rows = []
    full_row_counts = Counter()
    for moves in product(tuple(product(range(len(LABELS)), SIGNS)), repeat=DEPTH):
        order = "".join(LABELS[slot] for slot, _ in moves)
        terminal = list(TERMINALS[1, 1])
        for slot, sign in moves:
            terminal[slot] = tuple(a + sign * b for a, b in zip(terminal[slot], terminal[1 - slot]))
        for mask in TERMINALS:
            if tuple(terminal) != TERMINALS[mask]:
                continue
            full_row_counts[mask] += 1
            if order in E01_COUNTS:
                counts[order, mask] += 1
                rows.append((order, tuple(sign for _, sign in moves), mask))
    assert full_row_counts == {(1, 1): 244, (-1, -1): 16}
    assert counts == {
        (order, mask): count
        for order, pair in E01_COUNTS.items() for mask, count in zip(masks, pair) if count
    }
    assert len(rows) == 82
    return sorted(rows)


def native_images(work):
    mount = next(row for row in load_receipt(*RECEIPTS[1])["mounts"] if row["tag"] == TAG)
    h = mount["shared_H"]
    u, v = mount["partners"]
    assert TAG == 168 and HELD == mount["slot"] == 1
    assert mount["basis"] == ["y", "xYYY"] and mount["inverse_basis"] == ["yxxx", "x"]
    assert mount["target_swap"] == mount["target_mask"] == 0
    assert mount["left_mount"]["middle"] == [u, h] and mount["right_mount"]["middle"] == [v, h]
    letters = {"x": X, "y": Y, "X": inverse(X), "Y": inverse(Y)}
    images = []
    for word in (h, u, v):
        value = I
        for letter in word:
            value = work.mul(value, letters[letter])
        images.append(value)
    assert images == held_witness((h, u, v))[0]
    h_image, u_image, v_image = images
    assert h_image == I
    return u_image, v_image


def whole_group(work):
    group = tuple((a, b, c, d) for a, b, c, d in product(range(P), repeat=4)
                  if (a * d - b * c) % P == 1)
    require_within("group elements", len(group), 1_500)
    assert len(group) == 1320
    discovered = {I}
    pending = [I]
    while pending:
        matrix = pending.pop()
        for generator in (X, Y):
            element = work.mul(matrix, generator)
            if element not in discovered:
                discovered.add(element)
                pending.append(element)
    assert discovered == set(group)
    return group


def conjugacy_classes(group, work):
    class_of = {}
    members = []
    for rep in group:
        if rep in class_of:
            continue
        orbit = {work.conjugate(g, rep) for g in group}
        assert orbit.isdisjoint(class_of)
        for element in orbit:
            class_of[element] = len(members)
        members.append(tuple(sorted(orbit)))
        require_within("oriented conjugacy classes", len(members), 20)
    assert class_of.keys() == set(group)
    return class_of, members


def edge_table(class_of, members, work):
    return [
        [tuple(sorted({class_of[work.mul(left[0], matrix)] for matrix in right}))
         for right in members]
        for left in members
    ]


def search(start, target, signed_order, edges, inv_class, work):
    layers = [{start: None}]
    for label, sign in zip(*signed_order):
        next_layer = {}
        slot = LABELS.index(label)
        donor = 1 - slot
        for state in sorted(layers[-1]):
            b = state[donor]
            if sign == -1:
                b = inv_class[b]
            for c in edges[state[slot]][b]:
                successor = (c, state[1]) if slot == 0 else (state[0], c)
                next_layer.setdefault(successor, state)
                work.neighbor_visits += 1
                require_within("neighbor visits", work.neighbor_visits, 20_000_000)
        layers.append(next_layer)
        require_within("layered states", work.layered_states + sum(map(len, layers)), 1_000_000)
    sizes = tuple(map(len, layers))
    work.layered_states += sum(sizes)
    work.check_memory()
    if target not in layers[-1]:
        return sizes, None
    route = [target]
    for layer in reversed(layers[1:]):
        route.append(layer[route[-1]])
    return sizes, route[::-1]


def realize(route, signed_order, u, signed_v, group, class_of, work):
    """Choose actual relative conjugators with no rebasing between steps."""
    pair = [I, u]
    assert tuple(map(class_of.__getitem__, pair)) == route[0]
    steps = []
    for label, sign, expected in zip(*signed_order, route[1:]):
        slot = LABELS.index(label)
        signed_donor = pair[1 - slot]
        if sign == -1:
            signed_donor = inverse(signed_donor)
        for whisker in group:
            updated = work.mul(pair[slot], work.conjugate(whisker, signed_donor))
            if class_of[updated] == expected[slot]:
                break
        else:
            raise AssertionError(f"no group edge to {expected}")
        pair[slot] = updated
        assert tuple(map(class_of.__getitem__, pair)) == expected
        steps.append((label, sign, whisker, tuple(pair)))
    assert pair[0] == I
    final = next(g for g in group if work.conjugate(g, signed_v) == pair[1])
    for label, sign, whisker, _ in reversed(steps):
        slot = LABELS.index(label)
        donor = pair[1 - slot] if sign == -1 else inverse(pair[1 - slot])
        pair[slot] = work.mul(pair[slot], work.conjugate(whisker, donor))
    assert pair == [I, u]
    return steps, final


def main():
    started = monotonic()
    work = Work()
    rows = e01_schedules()
    u, v = native_images(work)
    group = whole_group(work)
    class_of, members = conjugacy_classes(group, work)
    edges = edge_table(class_of, members, work)
    inv_class = [class_of[inverse(orbit[0])] for orbit in members]
    work.check_memory()
    start = class_of[I], class_of[u]
    totals = Counter()
    depth_totals = [0] * (DEPTH + 1)
    survivors = 0
    example = None
    report = [
        f"Group and generated image: {len(group)} elements, {len(members)} oriented classes",
        f"Class sizes (lexicographic representatives): {[len(orbit) for orbit in members]}",
        f"Table entries: {len(members)**2}, distinct class edges: {sum(len(e) for row in edges for e in row)}",
        f"Images and classes: I={I}:{class_of[I]} U={u}:{class_of[u]} V={v}:{class_of[v]}"
        f" V^-1={inverse(v)}:{class_of[inverse(v)]}",
        "",
        "Order Signs Mask Verdict Layer sizes (including start)",
    ]
    for order, signs, mask in rows:
        signed_v = v if mask[1] == 1 else inverse(v)
        target = class_of[I], class_of[signed_v]
        sizes, route = search(start, target, (order, signs), edges, inv_class, work)
        survived = route is not None
        totals[order, mask, survived] += 1
        depth_totals = [x + y for x, y in zip(depth_totals, sizes)]
        report.append(f"{order} {sign_string(signs)} {sign_string(mask)} "
                      f"{'survives' if survived else 'excluded'} {sizes}")
        if survived:
            key = order, signs, mask
            survivors += 1
            if example is None or key == PREFERRED:
                example = key, route
    assert work.layered_states == sum(depth_totals)
    if example is not None:
        (order, signs, mask), route = example
        signed_v = v if mask[1] == 1 else inverse(v)
        steps, final = realize(route, (order, signs), u, signed_v, group, class_of, work)
        report.extend(("", f"Illustrative row: {order} {sign_string(signs)} {sign_string(mask)}",
                       f"Oriented class route: {route}",
                       f"Based start: {(I, u)}"))
        for label, sign, whisker, state in steps:
            report.append(f"{label}{sign_string((sign,))} g={whisker}: {state}")
        report.append(f"Terminal conjugator g for B_end = g V^mask g^-1: {final}")
    report.extend(("", "Order Mask Survives Excluded"))
    for order, pair in E01_COUNTS.items():
        for mask, count in zip(((1, 1), (-1, -1)), pair):
            if count:
                report.append(f"{order} {sign_string(mask)} "
                              f"{totals[order, mask, True]} {totals[order, mask, False]}")
    work.check_memory()
    report.extend(("", f"Total: {survivors} survive, {len(rows) - survivors} excluded",
                   f"Layered states: {work.layered_states}, by depth: {depth_totals}",
                   f"Neighbor visits: {work.neighbor_visits}",
                   f"Counted matrix multiplications: {work.multiplications}",
                   f"Elapsed: {monotonic() - started:.3f} s, peak RSS: {peak_rss() / 2**20:.2f} MiB"))
    output = "\n".join(report) + "\n"
    require_within("stdout bytes", len(output.encode()), 2**20)
    print(output, end="")


if __name__ == "__main__":
    signal.signal(signal.SIGALRM, time_cap)
    signal.alarm(120)
    try:
        main()
    except CapReached as error:
        sys.exit(f"Stopped at cap: {error}")
    finally:
        signal.alarm(0)
