"""Bounded, marked rotation-system search for SSR-E03h."""

from collections import defaultdict
from hashlib import sha256
import heapq
from itertools import count, permutations
import json
from pathlib import Path
from time import monotonic

HERE = Path(__file__).resolve().parent
CORE = 3  # Entry codes 1, 2, 3 correspond to live slots 0, 1, 2.
MAX_DEPTH = 16
MAX_STATES = 12_000
MAX_SECONDS = 180


def read(path):
    return json.loads(path.read_bytes())


def initial(record, rename=None):
    twins, arrows, pending = {}, {}, {}
    labels = record["crossing_labels"]
    index = {label: 4 * (rename or {}).get(label, label) for label in labels}
    for label, rows in zip(labels, record["pd"]):
        for slot, edge in enumerate(rows):
            dart = index[label] + slot
            if edge in pending:
                connect(twins, dart, pending.pop(edge))
            else:
                pending[edge] = dart
    assert not pending
    for color, component in enumerate(record["component_entries_by_live_slot"], 1):
        for label, slot in component:
            dart = index[label] + slot
            arrows[dart] = color
            arrows[dart ^ 2] = -color
    assert twins.keys() == arrows.keys()
    assert all(arrows[d] == -arrows[t] for d, t in twins.items())
    assert [crossing_sign(arrows, index[label]) for label in labels] == record["crossing_signs"]
    return twins, arrows


def connect(twins, first, second):
    twins[first] = second
    twins[second] = first


def rotate(dart, amount):
    return (dart & ~3) + ((dart + amount) & 3)


def crossing_sign(arrows, base):
    return 1 if (arrows[base] > 0) != (arrows[base + 1] > 0) else -1


def display(dart):
    return list(divmod(dart, 4))


def walk_faces(twins):
    pending = set(twins)
    while pending:
        dart = first = min(pending)
        face = []
        while True:
            face.append(dart)
            pending.remove(dart)
            dart = twins[rotate(dart, 1)]
            if dart == first:
                break
        yield tuple(face)


def side(twins, start, pure_bases):
    edges = [start]
    end = twins[start]
    while end & ~3 not in pure_bases:
        edges.append(end ^ 2)
        end = twins[end ^ 2]
    return edges, end


def normalized_slot(arrows, dart):
    base = dart & ~3
    return dart if arrows[base] > 0 else dart ^ 2


def pure_key(twins, arrows, pure_bases):
    key = []
    for base in sorted(pure_bases):
        for slot in range(4):
            dart = normalized_slot(arrows, base + slot)
            _, end = side(twins, dart, pure_bases)
            key.append((arrows[dart], normalized_slot(arrows, end)))
    return tuple(key)


def normalize_triangle(face):
    if len(face) != 3 or len({dart // 4 for dart in face}) != 3:
        return None
    if sum(dart & 1 for dart in face) not in (1, 2):
        return None
    for i in range(3):
        rotated = face[i:] + face[:i]
        if rotated[1] % 2 == 0 and rotated[2] % 2 == 1:
            return rotated
    raise AssertionError(face)


def type_three(twins, arrows, face):
    a, b, c = face
    old_border = (rotate(c, -1), rotate(c, -2), rotate(a, -1),
                  rotate(a, -2), rotate(b, -1), rotate(b, -2))
    new_border = (a, rotate(b, 1), b, rotate(c, 1), c, rotate(a, 1))
    transport = dict(zip(old_border, new_border))
    result = twins.copy()
    marks = arrows.copy()
    for old, new in transport.items():
        neighbor = twins[old]
        connect(result, new, transport.get(neighbor, neighbor))
        marks[new] = arrows[old]
        marks[new ^ 2] = -arrows[old]
    for first, second in ((a, b), (b, c), (c, a)):
        connect(result, rotate(first, -1), rotate(second, 2))
    return result, marks


def delete_two(twins, arrows, face):
    first, second = (dart & ~3 for dart in face)
    inside = {base + slot for base in (first, second) for slot in range(4)}
    outside = {twins[d] for d in inside} - inside
    result = {dart: twin for dart, twin in twins.items() if dart not in inside}
    for dart in outside:
        end = twins[twins[dart] ^ 2]
        while end in inside:
            end = twins[end ^ 2]
        connect(result, dart, end)
    return result, {dart: arrows[dart] for dart in result}


def insert_two(twins, arrows, c, d, first, second):
    result = twins.copy()
    marks = arrows.copy()
    for a, b in ((first + 2, second), (first + 3, second + 3),
                 (first, twins[d]), (first + 1, c),
                 (second + 1, twins[c]), (second + 2, d)):
        connect(result, a, b)
    for dart, mark in ((first, arrows[d]), (first + 1, -arrows[c]),
                       (second, arrows[d]), (second + 1, arrows[c])):
        marks[dart] = mark
        marks[dart ^ 2] = -mark
    return result, marks


def is_mixed(arrows, base):
    return (abs(arrows[base]) == CORE) != (abs(arrows[base + 1]) == CORE)


def state_key(twins, arrows, pure_bases):
    """Fix labeled pure vertices and their arrows, quotient mixed labels."""
    root = normalized_slot(arrows, min(pure_bases))
    offsets = {root & ~3: root}
    order = [root & ~3]
    rows = []
    for base in order:
        anchor = offsets[base]
        neighbors = []
        for slot in range(4):
            dart = rotate(anchor, slot)
            twin = twins[dart]
            next_base = twin & ~3
            if next_base not in offsets:
                offsets[next_base] = twin
                order.append(next_base)
            neighbors.append((next_base, twin))
        rows.append((base if base in pure_bases else -1, anchor & 1,
                     arrows[anchor], arrows[rotate(anchor, 1)], neighbors))
    assert len(order) * 4 == len(twins)
    indices = {base: i for i, base in enumerate(order)}
    return tuple((label, parity, entry0, entry1,
                  tuple(4 * indices[b] + ((twin - offsets[b]) & 3)
                        for b, twin in neighbors))
                 for label, parity, entry0, entry1, neighbors in rows)


def support_sides(twins, arrows, pure_bases, target):
    return [side(twins, normalized_slot(arrows, corner), pure_bases)[0] for corner in target]


def local_face_edges(twins, arrows, sides):
    # Edges on the current three pure sides, plus core projection edges
    # terminating at their mixed subdivision crossings.
    nearby = {dart for edges in sides for dart in edges}
    for dart in tuple(nearby):
        base = twins[dart] & ~3
        if is_mixed(arrows, base):
            nearby.update(d for d in range(base, base + 4) if abs(arrows[d]) == CORE)
    return nearby | {twins[dart] for dart in nearby}


def next_moves(twins, arrows, faces, sides, can_insert, initial_ceiling):
    nearby = local_face_edges(twins, arrows, sides) if can_insert else set()
    for face in faces:
        triangle = normalize_triangle(face)
        if triangle and any(is_mixed(arrows, dart & ~3) for dart in face):
            yield ("mixed_RIII", [display(dart) for dart in triangle]), type_three(twins, arrows, triangle), 0
        if len(face) == 2 and (face[0] & 1) != (face[1] & 1):
            first, second = (dart & ~3 for dart in face)
            if (first != second and is_mixed(arrows, first) and is_mixed(arrows, second)
                    and crossing_sign(arrows, first) == -crossing_sign(arrows, second)
                    and abs(arrows[face[0]]) == abs(arrows[face[1] ^ 1])):
                yield ("mixed_RII_delete", [display(dart) for dart in face]), delete_two(twins, arrows, face), 0
        if can_insert and nearby.intersection(face):
            first = initial_ceiling
            while first in twins:
                first += 4
            second = first + 4
            while second in twins:
                second += 4
            for c, d in permutations(face, 2):
                if twins[c] == d or (abs(arrows[c]) == CORE) == (abs(arrows[d]) == CORE):
                    continue
                details = {"face": [display(port) for port in face],
                           "ports": [display(c), display(d)], "new_labels": [first // 4, second // 4]}
                yield ("mixed_RII_insert", details), insert_two(twins, arrows, c, d, first, second), 1


def check_arrows(twins, arrows):
    for dart, twin in twins.items():
        assert twins[twin] == dart
        assert arrows[dart] == -arrows[twin] == -arrows[dart ^ 2]


def diagram(twins, arrows):
    entries = {dart for dart, mark in arrows.items() if mark > 0}
    edge_number = {}
    components = []
    for color in (1, 2, 3):
        start = dart = min(d for d in entries if arrows[d] == color)
        component = []
        while dart in entries:
            entries.remove(dart)
            component.append(display(dart))
            edge_number[dart] = edge_number[twins[dart]] = len(edge_number) // 2
            dart = twins[dart ^ 2]
        assert dart == start
        components.append(component)
    assert not entries
    bases = sorted(dart for dart in twins if dart % 4 == 0)
    return {"pd": [[edge_number[base + slot] for slot in range(4)] for base in bases],
            "crossing_labels": [base // 4 for base in bases],
            "crossing_signs": [crossing_sign(arrows, base) for base in bases],
            "component_entries_by_live_slot": components, "isolated_unknots": 0}


def search():
    paths = {
        "initial": HERE.parent / "row1_joint_band/receipt.json",
        "stage": HERE.parent / "row1_movie/stage_1.json",
    }
    blocked = read(paths["initial"])["first_blocked"]
    stage = read(paths["stage"])["search"]["moves"]
    twins, arrows = initial(blocked["current_joint"])
    rename = {a: b for a, b, _ in blocked["chart"]["crossing_map"]}
    pure_bases = frozenset(4 * b for b in rename.values())
    pure_twins, pure_arrows = initial(stage[1]["diagram"], rename=rename)
    target_twins, target_arrows = initial(stage[2]["diagram"], rename=rename)
    pure = pure_key(pure_twins, pure_arrows, pure_bases)
    endpoint = pure_key(target_twins, target_arrows, pure_bases)
    assert pure_key(twins, arrows, pure_bases) == pure
    normalized_support = tuple(normalized_slot(arrows, 4 * c + i) for c, i in blocked["mapped"][1])
    sides = support_sides(twins, arrows, pure_bases, normalized_support)
    assert [[display(dart) for dart in s] for s in sides] == [
        entry["subedges"] for entry in blocked["supports"][0]]
    initial_ceiling = max(twins) + 1
    assert initial_ceiling % 4 == 0
    start = monotonic()
    order = count()
    queue = []
    visited = {}
    stats = defaultdict(int)

    def offer(twins, arrows, path, inserted):
        key = state_key(twins, arrows, pure_bases)
        # An earlier route with both lower depth and fewer insertions dominates.
        frontier = visited.get(key, ())
        if any(i <= inserted and n <= len(path) for i, n in frontier):
            return
        if stats["admitted_states"] >= MAX_STATES or monotonic() - start >= MAX_SECONDS:
            return
        visited[key] = [(i, n) for i, n in frontier if not (inserted <= i and len(path) <= n)]
        visited[key].append((inserted, len(path)))
        sides = support_sides(twins, arrows, pure_bases, normalized_support)
        hits = sum(len(s) - 1 for s in sides)
        priority = (3 * hits + len(path) + 3 * inserted, hits, len(path), len(twins), next(order))
        heapq.heappush(queue, (priority, twins, arrows, path, inserted, sides, key))
        stats["admitted_states"] += 1

    offer(twins, arrows, (), 0)
    best, best_priority = None, None
    winner, termination = None, None
    while queue and monotonic() - start < MAX_SECONDS:
        _, twins, arrows, path, inserted, sides, key = heapq.heappop(queue)
        if (inserted, len(path)) not in visited[key]:
            continue
        stats["tested_states"] += 1
        obstruction = [[display(dart) for dart in s] for s in sides]
        score = (sum(len(s) - 1 for s in sides), len(path), len(twins))
        if best_priority is None or score < best_priority:
            best_priority = score
            best = {"moves": path, "obstructing_subedges": obstruction, "diagram": diagram(twins, arrows)}
        faces = tuple(walk_faces(twins))
        if all(len(s) == 1 for s in sides):
            triangle = normalize_triangle(tuple(s[0] for s in sides))
            assert triangle is not None
            assert triangle in tuple(normalize_triangle(f) for f in faces)
            full, marks = type_three(twins, arrows, triangle)
            check_arrows(full, marks)
            if pure_key(full, marks, pure_bases) == endpoint:
                winner = {"moves": (*path, ("pure_RIII", [display(dart) for dart in triangle])),
                          "pre_pure_diagram": diagram(twins, arrows), "endpoint": diagram(full, marks),
                          "stage_to_endpoint_chart": [
                              [a, b, ((normalized_slot(target_arrows, 4*b) -
                                       normalized_slot(marks, 4*b)) % 4)]
                              for a, b in sorted(rename.items())],
                          "component_map": [[0, 1], [1, 1]], "core_slot": 2}
                termination = "signed endpoint reached"
                break
        if len(path) >= MAX_DEPTH - 1 or stats["admitted_states"] >= MAX_STATES:
            continue
        for operation, (child, marks), cost in next_moves(
                twins, arrows, faces, sides, inserted < 2, initial_ceiling):
            stats["attempted_" + operation[0]] += 1
            check_arrows(child, marks)
            if pure_key(child, marks, pure_bases) != pure:
                stats["rejected_changed_pure"] += 1
                continue
            offer(child, marks, (*path, operation), inserted + cost)
            if monotonic() - start >= MAX_SECONDS or stats["admitted_states"] >= MAX_STATES:
                break
    if termination is None:
        if monotonic() - start >= MAX_SECONDS:
            termination = "wall-clock bound"
        elif stats["admitted_states"] >= MAX_STATES:
            termination = "state bound"
        else:
            termination = "queue exhausted at depth bound"
    print(json.dumps({"task": "SSR-E03h", "baseline": "2369602547e4", "limits": {
        "total_move_depth": MAX_DEPTH, "admitted_states": MAX_STATES, "seconds": MAX_SECONDS,
        "inverse_mixed_RII": 2}, "input_sha256": {
            str(path.relative_to(HERE.parent)): sha256(path.read_bytes()).hexdigest()
            for path in paths.values()}, "termination": termination, "statistics": stats,
        "witness": winner, "best_preparatory_state": best}, indent=1))


if __name__ == "__main__":
    search()
