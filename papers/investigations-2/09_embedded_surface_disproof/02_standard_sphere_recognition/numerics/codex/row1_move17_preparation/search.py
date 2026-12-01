"""SSR-E03by: bounded raw preparation of the last saved Reidemeister II."""

from collections import Counter, deque
from fractions import Fraction
from hashlib import sha256
from heapq import heappop, heappush
from itertools import count, permutations
import argparse
import json
from pathlib import Path
import runpy
from time import monotonic

HERE = Path(__file__).resolve().parent
BASE = HERE.parent
INPUTS = {
    "row1_move16_nested13/word.json": "488ba37948582a3bb68768652e46fbca9fd28796c2c9e5447d5ad9aaca726db2",
    "row1_move15_marks/receipt.json": "ed090b4dc688067f25b9527d245bcbff0868325d85c1c2cee3d46c05df6acc88",
    "row1_movie/stage_1.json": "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json": "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json": "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE17_MARKED_20261130.md":
        "7f4b97e8e6dc5a1213e620e1cd0ef57e3b06e9c00c817e10207c7611f403dd99",
    "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE17_PREP_20261130.md":
        "6386bc1580dc488be1f50e5f5563010e223b5e4570a26e10d38d9a0275d4b5e8",
}
for filename, digest in INPUTS.items():
    assert sha256((BASE / filename).read_bytes()).hexdigest() == digest, filename
P = runpy.run_path(str(BASE / "row1_move16_preparation/prepare.py"))
M, R, raw = P["M"], P["R"], P["raw"]
pack, show, cycle = M["pack"], M["show"], M["cycle"]
origin = raw.read(BASE / "row1_move16_nested13/word.json")["endpoint"]
movie = raw.read(BASE / "row1_movie/stage_1.json")
reference = raw.read(BASE / "row1_move5_feet/receipt.json")
pure = [M["parse"](movie["search"]["moves"][i]["diagram"]) for i in (15, 16)]
lookup = {pack(saved): pack(lifted) for lifted, saved in origin["raw_to_pure"]}
surviving = {d: lookup[d] for d in pure[1][0]}
bases = {d & ~3 for d in lookup.values()}
surviving_bases = {d & ~3 for d in surviving.values()}
saved_face, = movie["search"]["moves"][16]["supporting_faces"]
corners = tuple(lookup[pack(d)] for d in saved_face)
assert list(map(show, corners)) == [[13, 3], [11, 2]]
corner_labels = {d // 4 for d in corners}
first = ("III", tuple(map(pack, ((11, 2), (47, 3), (18, 3)))))
initial_chart = M["parse"](origin["endpoint_raw"])
names = tuple(row["mark"] for row in origin["marks"])
foot_names = ("foot-1", "foot-2")
foot_ids = tuple(names.index(name) for name in foot_names)
initial_points = tuple((pack(row["dart_raw"]), Fraction(*row["fraction_from_dart_to_mate"]))
                       for row in origin["marks"])
initial_bounds = tuple(tuple(map(lambda t: Fraction(*t),
                                 origin["lower_attaching_intervals"][name]["raw"][0]["closed_joint_interval"]))
                       for name in foot_names)
initial = initial_chart, initial_points, initial_bounds
initial_signed = M["invariants"](initial_chart[1])
inventory_reference = M["inventory"](initial_chart, origin["marks"], "raw")
references = ([reference["inverse_levels_17_through_5"][str(i)] for i in (16, 17)])
assert references[0] == references[1]
zero, one = Fraction(0), Fraction(1)
full = zero, one


def neighborhood(chart):
    twins, _ = chart
    sides = tuple(tuple(raw.side(twins, d, bases)[0]) for d in corners)
    rim = {d for side in sides for d in side}
    reverse = {twins[d] for d in rim}
    by_dart = {d: f for f in raw.walk_faces(twins) for d in f}
    inner, outer = {by_dart[d] for d in rim}, {by_dart[d] for d in reverse}
    todo = list(inner)
    while todo:
        for d in todo.pop():
            adjacent = by_dart[twins[d]]
            if d not in rim and d not in reverse and adjacent not in inner:
                inner.add(adjacent)
                todo.append(adjacent)
    assert not inner & outer
    return sides, tuple(sorted(inner)), tuple(sorted(outer))


def projection(chart, final):
    twins, arrows = chart
    kept, darts = (surviving_bases, surviving) if final else (bases, lookup)
    saved_twins, saved_arrows = pure[final]
    assert set(darts) == set(saved_twins)
    for d, e in saved_twins.items():
        path, end = raw.side(twins, darts[d], kept)
        assert end == darts[e] and all(arrows[u] == saved_arrows[d] for u in path)
    return [[show(darts[d]), show(d)] for d in sorted(darts)]


def receiving(state, final=False):
    (twins, arrows), points, bounds = state
    kept, darts = (surviving_bases, surviving) if final else (bases, lookup)
    for idx, ref, (low, high) in zip(foot_ids, references[final], bounds, strict=True):
        d, e = (darts[pack(ref[k])] for k in ("dart", "mate"))
        path, end = raw.side(twins, d, kept)
        point, t = points[idx]
        if not (point in path and end == e and arrows[point] == -1
                and zero <= low < t < high <= one and (t - low) * 2 == high - low):
            return False
    return points[names.index("Lminus")] == (points[foot_ids[1]][0], bounds[1][1])


def locally_embedded(twins, face):
    inside = {d & ~3 for d in face}
    outside = {twins[u] for d in inside for u in range(d, d + 4)
               if twins[u] & ~3 not in inside}
    return len(outside) == (6 if len(face) == 3 else 4)


def admissible_existing(state, area):
    (twins, arrows), _, _ = state
    for face in area[1] + area[2]:
        if all(d & ~3 in bases for d in face) or not locally_embedded(twins, face):
            continue
        if raw.normalize_triangle(face):
            yield "III", face
        elif all(d & ~3 not in bases for d in face) and R["admissible_deletion"](twins, arrows, face):
            yield "delete", face


def clear(state):
    (twins, _), points, _ = state
    return {u for d, _ in points for u in (d, twins[d])}


def births(state, area):
    (twins, arrows), _, _ = state
    used = clear(state)
    fresh = max(twins) + 1
    attempted = set()
    for face in area[1] + area[2]:
        clean = tuple(d for d in face if d not in used)
        for over, under in permutations(clean, 2):
            ports = over, under
            if ports in attempted or twins[over] == under:
                continue
            if (abs(arrows[over]) <= 2) == (abs(arrows[under]) <= 2):
                continue
            if all(d // 4 not in corner_labels and twins[d] // 4 not in corner_labels
                   for d in ports):
                continue
            attempted.add(ports)
            yield "birth", (*ports, fresh, fresh + 4)


def delete_transfer(before, after, face):
    """Identify the three directed subedges of each removed strand."""
    old, old_arrows = before
    new, arrows = after
    removed = {d & ~3 for d in face}
    support = {u for b in removed for u in range(b, b+4)}
    outside = {old[d] for d in support} - support
    assert len(outside) == 4
    transfer = {}
    for d in outside:
        a = old[d] ^ 2
        b = old[a] ^ 2
        assert a in support and b in support
        assert old[b] == new[d] and old_arrows[d] == old_arrows[a] == old_arrows[b] == arrows[d]
        for i, u in enumerate((d, a, b)):
            transfer[u] = d, Fraction(i, 3), Fraction(i+1, 3)
    return transfer


def apply(state, op):
    chart, points, bounds = state
    twins, arrows = chart
    kind, support = op
    if kind == "III":
        triangle = raw.normalize_triangle(support)
        assert triangle and locally_embedded(twins, support)
        target = raw.type_three(*chart, triangle)
        transfer = {}
        for d in triangle:
            e = twins[d]
            a, b = (d, e) if arrows[d] < 0 else (e, d)
            for source, image in ((a ^ 2, b), (a, b ^ 2), (b, a ^ 2), (b ^ 2, a)):
                transfer[source] = image
        assert len(transfer) == 12
        result = target, tuple((transfer.get(d, d), t) for d, t in points), bounds
    elif kind == "birth":
        over, under, fresh, second = support
        assert not {over, under} & clear(state)
        result = raw.insert_two(*chart, over, under, fresh, second), points, bounds
    else:
        assert kind in ("delete", "pure")
        assert R["admissible_deletion"](*chart, support)
        target = raw.delete_two(*chart, support)
        transfer = delete_transfer(chart, target, support)

        def coordinates(d, t):
            u, low, high = transfer.get(d, (d, *full))
            return u, low + (high-low)*t

        result = (target, tuple(coordinates(d, t) for d, t in points),
                  tuple(tuple(coordinates(points[i][0], t)[1] for t in interval)
                        for i, interval in zip(foot_ids, bounds, strict=True)))
    return result


def literal(state, area):
    chart = state[0]
    if tuple(map(len, area[0])) != (1, 1) or cycle(corners) not in area[1]:
        return None
    assert tuple(M["sign"](chart[1], d // 4) for d in corners) == (1, -1)
    op = ("pure", cycle(corners))
    child = apply(state, op)
    projection(child[0], True)
    assert receiving(child, True)
    return op


def score(area):
    rim = area[0]
    lengths = tuple(map(len, rim))
    return sum(lengths), max(lengths), lengths


def state_key(state):
    chart, points, bounds = state
    twins, arrows = chart
    # Fix every old crossing label, including surviving spectator crossings.
    return tuple(twins[d] for d in sorted(twins)), tuple(sorted(twins)), tuple(arrows[d] for d in sorted(arrows)), points, bounds


def passes():
    start = monotonic()
    post = apply(initial, first)
    area = neighborhood(post[0])
    assert tuple(map(len, area[0])) == (13, 5)
    assert tuple(map(len, area[1:])) == (9, 18)
    projection(post[0], False)
    assert receiving(post)
    stats = Counter()
    queue = deque([(post, (), area)])
    seen = {state_key(post)}
    best = score(area), (), area
    cutoffs = set()
    solved = None
    while queue:
        if monotonic() - start >= 30:
            cutoffs.add("seconds")
            break
        state, path, area = queue.popleft()
        stats["tested_marked_states"] += 1
        if op := literal(state, area):
            if len(path) < 12:
                solved = (*path, op)
                break
            stats["pure_at_operation_bound"] += 1
        if len(path) == 12:
            stats["states_at_operation_bound"] += 1
            continue
        for operation in admissible_existing(state, area):
            if monotonic() - start >= 30:
                cutoffs.add("seconds")
                break
            stats["trial_" + operation[0]] += 1
            child = apply(state, operation)
            if not receiving(child):
                stats["receiving_rejections"] += 1
                continue
            key = state_key(child)
            if key in seen:
                stats["seen_rejections"] += 1
                continue
            if len(seen) == 2000:
                cutoffs.add("distinct marked states")
                continue
            seen.add(key)
            child_area = neighborhood(child[0])
            prefix = (*path, operation)
            if score(child_area) < best[0]:
                best = score(child_area), prefix, child_area
            queue.append((child, prefix, child_area))
    free = {
        "limits": {"operations": 12, "distinct_marked_states": 2000, "seconds": 30},
        "success": solved is not None, "cutoffs": sorted(cutoffs), "counts": stats,
        "admitted_distinct_marked_states": len(seen), "untested": len(queue),
        "best_preparatory_rim": list(map(len, best[2][0])),
        "selected": P["encode"]((first, *(solved or best[1]))),
        "elapsed_seconds": round(monotonic() - start, 6),
    }
    print(json.dumps(free), flush=True)
    return free, constructive(post)


def constructive_key(state, baseline):
    (twins, arrows), points, bounds = state
    anchor = min(bases)
    offsets = {anchor: anchor}
    order = [anchor]
    rotations = {}

    for base in order:
        root = offsets[base]
        index = len(rotations)
        for i in range(4):
            dart = raw.rotate(root, i)
            rotations[dart] = index + i
            mate = twins[dart]
            other = mate & ~3
            if other not in offsets:
                offsets[other] = mate
                order.append(other)
    assert len(rotations) == len(twins)
    return (tuple((base if base in baseline else -1, offsets[base] % 2, offsets[base] % 4 if base in baseline else -1,
                   tuple((rotations[twins[d]], arrows[d])
                         for i in range(4) if (d := raw.rotate(offsets[base], i)) in twins))
                  for base in order),
            tuple((rotations[d], t) for d, t in points), bounds)


def constructive(post):
    start = monotonic()
    stats, cutoffs = Counter(), set()
    queue, seen = [], {}
    sequence = count()
    best, solved = None, None
    baseline = {d & ~3 for d in post[0][0]}

    def trial(kind):
        if stats["trial_children"] == 60_000:
            cutoffs.add("trial children")
        if monotonic() - start >= 180:
            cutoffs.add("seconds")
        if cutoffs:
            return False
        stats["trial_children"] += 1
        stats["trial_" + kind] += 1
        return True

    def offer(state, word, used_births, area):
        nonlocal best
        depth = len(word)
        key = constructive_key(state, baseline)
        frontier = seen.setdefault(key, [])
        if any(b <= used_births and n <= depth for b, n in frontier):
            stats["dominated"] += 1
            return
        frontier[:] = [(b, n) for b, n in frontier if b < used_births or n < depth]
        frontier.append((used_births, depth))
        rim = area[0]
        twins = state[0][0]
        old_visits = sum(twins[d] & ~3 in baseline for side in rim for d in side[:-1])
        small = (*score(area), used_births, depth)
        if best is None or small < best[0]:
            best = small, word, area
        # A birth can move a pre-existing visit off one end, adding a temporary
        # visit on the opposite side. Rank such constructive exposures first.
        priority = (4 * old_visits + small[0] + 3 * used_births, old_visits,
                    *small, next(sequence))
        heappush(queue, (priority, state, word, used_births, area, key))
        stats["enqueued"] += 1
        stats["largest_admitted_total_depth"] = max(stats["largest_admitted_total_depth"], depth)
        stats["largest_admitted_birth_count"] = max(stats["largest_admitted_birth_count"], used_births)

    offer(post, (), 0, neighborhood(post[0]))
    while queue and not cutoffs:
        _, state, word, used_births, area, key = heappop(queue)
        depth = len(word)
        if (used_births, depth) not in seen[key]:
            stats["stale"] += 1
            continue
        stats["expanded"] += 1
        if op := literal(state, area):
            if depth < 48 and trial("pure"):
                solved = (*word, op)
                break
        if depth >= 48:
            stats["states_at_operation_bound"] += 1
            continue

        for op in admissible_existing(state, area):
            if not trial(op[0]):
                break
            child = apply(state, op)
            if receiving(child):
                offer(child, (*word, op), used_births, neighborhood(child[0]))
            else:
                stats["receiving_rejections"] += 1

        if used_births == 12 or depth == 47:
            stats["states_at_birth_bound"] += 1
            continue
        for birth in births(state, area):
            if not trial("birth"):
                break
            child = apply(state, birth)
            opened = neighborhood(child[0])
            assert receiving(child)
            fresh = {d // 4 for d in birth[1][2:]}
            for op in admissible_existing(child, opened):
                if op[0] != "III":
                    continue
                local = {d // 4 for d in op[1]}
                if not fresh & local or not corner_labels & local:
                    continue
                if not trial("new_corner_III"):
                    break
                target = apply(child, op)
                if not receiving(target):
                    stats["receiving_rejections"] += 1
                    continue
                area_after = neighborhood(target[0])
                if score(area_after)[0] >= score(opened)[0]:
                    stats["nonreducing_new_corner"] += 1
                    continue
                offer(target, (*word, birth, op), used_births + 1, area_after)
        if stats["expanded"] % 100 == 0:
            print("progress", stats["trial_children"], stats["expanded"], best[0], flush=True)
    return {
        "limits": {"mixed_births": 12, "further_operations": 48, "trial_children": 60000, "seconds": 180},
        "success": solved is not None, "cutoffs": sorted(cutoffs), "counts": stats,
        "admitted_distinct_marked_states": len(seen), "untested": len(queue),
        "best_preparatory_rim": list(map(len, best[2][0])),
        "selected": P["encode"]((first, *(solved or best[1]))),
        "elapsed_seconds": round(monotonic() - start, 6),
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    free, assisted = passes()
    selected = min((free, assisted), key=lambda a: (not a["success"], sum(a["best_preparatory_rim"]),
                                                    max(a["best_preparatory_rim"]), len(a["selected"])))
    receipt = {
        "task": "SSR-E03by", "base_commit": "9e102441525e", "input_sha256": INPUTS,
        "birth_free": free, "constructive": assisted, "selected": selected["selected"],
        "success": selected["success"],
    }
    args.destination.write_text(json.dumps(receipt, indent=2) + "\n")
