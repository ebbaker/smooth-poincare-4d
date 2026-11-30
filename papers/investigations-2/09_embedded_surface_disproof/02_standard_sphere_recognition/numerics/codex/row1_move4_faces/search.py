"""Bounded local signed search for SSR-E03o, the four-mark move 4."""

from collections import defaultdict
from hashlib import sha256
import heapq
import importlib.util
from itertools import count, permutations
import json
from pathlib import Path
from time import monotonic

HERE = Path(__file__).resolve().parent
MAX_DEPTH = 18
MAX_STATES = 18_000
MAX_SECONDS = 180
MAX_INSERTIONS = 3
INVERSE_BRANCH = 18


def load(folder, filename, name):
    spec = importlib.util.spec_from_file_location(name, HERE.parent / folder / filename)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


raw = load("row1_move3_search", "search.py", "row1_e03h")


def emit(twins, arrows):
    labels = sorted(d for d in twins if d % 4 == 0)
    entries = {d for d in arrows if arrows[d] > 0}
    edges = {}
    components = []
    for color in range(1, 5):
        dart = start = min(d for d in entries if arrows[d] == color)
        component = []
        while dart in entries:
            entries.remove(dart)
            component.append(raw.display(dart))
            edges[dart] = edges[twins[dart]] = len(edges) // 2
            dart = twins[dart ^ 2]
        assert dart == start
        components.append(component)
    assert not entries
    return {"pd": [[edges[b+i] for i in range(4)] for b in labels],
            "crossing_labels": [b//4 for b in labels],
            "crossing_signs": [raw.crossing_sign(arrows, b) for b in labels],
            "component_entries_by_live_slot": components, "isolated_unknots": 0}


def invariants(arrows):
    writhe = [0] * 4
    counts = [[0] * 4 for _ in range(4)]
    for base in (d for d in arrows if d % 4 == 0):
        a, b = abs(arrows[base])-1, abs(arrows[base+1])-1
        sign = raw.crossing_sign(arrows, base)
        if a == b:
            writhe[a] += sign
        else:
            counts[a][b] += sign
            counts[b][a] += sign
    assert all(v % 2 == 0 for row in counts for v in row)
    return {"self_writhes": writhe, "linking_matrix": [[v//2 for v in row] for row in counts]}


def show(darts):
    return [raw.display(dart) for dart in darts]


def neighborhood(twins, sides):
    """Return the interior disk faces, its one exterior collar and side darts."""
    faces = tuple(raw.walk_faces(twins))
    face_of = {dart: k for k, face in enumerate(faces) for dart in face}
    inside_darts = {d for side in sides for d in side}
    outside_darts = {twins[d] for d in inside_darts}
    assert not inside_darts.intersection(outside_darts)
    boundary = inside_darts | outside_darts
    inner = {face_of[d] for d in inside_darts}
    outer = {face_of[d] for d in outside_darts}
    assert not inner.intersection(outer)
    queue = list(inner)
    for face_id in queue:
        for dart in faces[face_id]:
            if dart in boundary:
                continue
            adjacent = face_of[twins[dart]]
            if adjacent not in inner:
                inner.add(adjacent)
                queue.append(adjacent)
    assert not inner.intersection(outer)
    return [faces[i] for i in sorted(inner)], [faces[i] for i in sorted(outer)], boundary


def is_spectator(arrows, dart):
    return abs(arrows[dart]) >= 3


def one_spectator_vertex(arrows, dart):
    base = dart & ~3
    return any(is_spectator(arrows, base + i) for i in (0, 1))


def fixed_choices(twins, arrows, faces):
    for face in faces:
        tri = raw.normalize_triangle(face)
        if tri and any(one_spectator_vertex(arrows, d) for d in tri):
            yield ["mixed RIII", show(tri)], raw.type_three(twins, arrows, tri), False
        if (len(face) == 2 and (face[0] & 1) != (face[1] & 1)
            and face[0] // 4 != face[1] // 4
            and any(is_spectator(arrows, d ^ i) for d in face for i in (0, 1))
            and raw.crossing_sign(arrows, face[0] & ~3) ==
                -raw.crossing_sign(arrows, face[1] & ~3)):
            yield ["mixed RII deletion", show(face)], raw.delete_two(twins, arrows, face), False


def inverse_choices(twins, arrows, internal, external, boundary):
    first = max(twins) + 1
    near = {d & ~3 for d in boundary}
    prior = []
    for interior, faces in ((True, internal), (False, external)):
        for face in faces:
            for c, d in permutations(face, 2):
                if twins[c] == d or not (is_spectator(arrows,c) or is_spectator(arrows,d)):
                    continue
                direct = int(c in boundary) + int(d in boundary)
                incidence = int(c & ~3 in near) + int(d & ~3 in near)
                if not interior and not incidence:
                    continue
                operation = ["inverse mixed RII",
                    {"face": show(face), "ports": show((c,d)), "new_labels": [first//4, first//4+1]}]
                child, marks = raw.insert_two(twins, arrows, c, d, first, first+4)
                # Prefer insertions that expose a nontrivial RIII in their own face.
                new_darts = set(range(first, first+8))
                nearby_triangles = sum(
                    raw.normalize_triangle(f) is not None and any(v in new_darts for v in f)
                    for f in raw.walk_faces(child) if len(f) == 3
                )
                if not nearby_triangles:
                    continue
                priority = (-nearby_triangles, -int(interior), -incidence, -direct, c, d)
                prior.append((priority, operation, (child, marks), True))
    for _, operation, child, added in sorted(prior, key=lambda item: item[0])[:INVERSE_BRANCH]:
        yield operation, child, added


def explore(twins, arrows, pure_bases, normalized_triangle, source_key, target_key):
    start = monotonic()
    initial_invariants = invariants(arrows)
    serial = count()
    queue = []
    visited = {}
    stats = defaultdict(int)

    def offer(new, marks, path, inserted):
        key = raw.state_key(new, marks, pure_bases)
        depth = len(path)
        frontier = visited.get(key, ())
        if any(i <= inserted and n <= depth for i, n in frontier):
            return
        if stats["admitted"] >= MAX_STATES:
            return
        raw.check_arrows(new, marks)
        if raw.pure_key(new, marks, pure_bases) != source_key:
            stats["changed_pure_rejections"] += 1
            return
        visited[key] = [(i,n) for i,n in frontier if not (inserted <= i and depth <= n)]
        visited[key].append((inserted, depth))
        sides = raw.support_sides(new, marks, pure_bases, normalized_triangle)
        hits = [len(side) - 1 for side in sides]
        occupied = sum(h > 0 for h in hits)
        priority = (3 * sum(hits) + 4 * occupied + depth + 2 * inserted,
                    occupied, sum(hits), depth, inserted, next(serial))
        heapq.heappush(queue,(priority, new, marks, path, inserted, sides, key))
        stats["admitted"] += 1

    offer(twins, arrows, (), 0)
    best = None
    best_order = None
    while queue and monotonic() - start < MAX_SECONDS:
        _, twins, arrows, path, inserted, sides, key = heapq.heappop(queue)
        depth = len(path)
        if (inserted,depth) not in visited[key]:
            continue
        stats["tested"] += 1
        stats["max_tested_depth"] = max(stats["max_tested_depth"], depth)
        hits = sum(len(s)-1 for s in sides)
        occupied = sum(len(s)>1 for s in sides)
        local = (hits, occupied, depth)
        if best_order is None or local < best_order:
            best_order = local
            best = {"moves": path, "obstructing_subedges": [show(s) for s in sides],
                    "diagram": emit(twins, arrows), "signed_data": invariants(arrows)}
        if hits == 0:
            face = raw.normalize_triangle(tuple(side[0] for side in sides))
            assert face in [raw.normalize_triangle(f) for f in raw.walk_faces(twins)]
            full, marks = raw.type_three(twins, arrows, face)
            raw.check_arrows(full, marks)
            if raw.pure_key(full, marks, pure_bases) == target_key:
                assert invariants(marks) == initial_invariants
                assert len(tuple(raw.walk_faces(full))) == len(full)//4 + 2
                return {"termination": "signed pure endpoint reached", "statistics": dict(stats),
                        "best_preparatory_state": best, "witness": {
                            "moves": (*path, ["pure RIII", show(face)]),
                            "endpoint": emit(full,marks), "signed_data": invariants(marks),
                            "component_map": [[i,1] for i in range(4)]}}, marks
        if depth >= MAX_DEPTH-1 or stats["admitted"] >= MAX_STATES:
            continue
        inner, outer, boundary = neighborhood(twins, sides)
        stats["expanded"] += 1
        for operation, (child, marks), added in fixed_choices(twins, arrows, inner+outer):
            stats["offered_" + operation[0]] += 1
            offer(child, marks, (*path, operation), inserted + added)
        if inserted < MAX_INSERTIONS and monotonic() - start < MAX_SECONDS:
            for operation, (child, marks), added in inverse_choices(twins, arrows, inner, outer, boundary):
                stats["offered_" + operation[0]] += 1
                offer(child, marks, (*path, operation), inserted + added)
    if monotonic() - start >= MAX_SECONDS:
        reason = "180-second time cap"
    elif stats["admitted"] >= MAX_STATES:
        reason = "18,000-state cap"
    else:
        reason = "local queue exhausted within the depth bound, including inverse branch restriction"
    return {"termination": reason, "statistics": dict(stats),
            "best_preparatory_state": best, "witness": None}, None


def replay_witness(source, source_marks, pure_bases, triangle, witness, source_key, target_key):
    twins, arrows = source, source_marks
    signed_data = invariants(arrows)
    upper_bases = {d & ~3 for d in arrows if abs(arrows[d]) == 4}
    steps = []
    for kind, support in witness["moves"]:
        sides = raw.support_sides(twins, arrows, pure_bases, triangle)
        inner, outer, _ = neighborhood(twins, sides)
        faces = inner + outer
        if kind == "inverse mixed RII":
            face = tuple(4*c+i for c,i in support["face"])
            assert face in faces
            c, d = (4*c+i for c,i in support["ports"])
            assert c in face and d in face and c != d and twins[c] != d
            first, second = (4*label for label in support["new_labels"])
            assert first not in twins and second not in twins
            participants = sorted({abs(arrows[c])-1, abs(arrows[d])-1})
            twins, arrows = raw.insert_two(twins, arrows, c, d, first, second)
        else:
            face = tuple(4*c+i for c,i in support)
            participants = sorted({abs(arrows[d^i])-1 for d in face for i in (0, 1)})
            if kind.endswith("RIII"):
                assert face in [raw.normalize_triangle(f) for f in faces]
                twins, arrows = raw.type_three(twins, arrows, face)
            else:
                assert kind == "mixed RII deletion" and face in faces and len(face) == 2
                assert (face[0] & 1) != (face[1] & 1)
                twins, arrows = raw.delete_two(twins, arrows, face)
        assert 3 not in participants  # the upper circle is exterior to each chosen move
        raw.check_arrows(twins, arrows)
        assert len(tuple(raw.walk_faces(twins))) == len(twins)//4 + 2
        assert invariants(arrows) == signed_data
        step = {"participating_slots": participants, "support_is_interior":
                face in (inner if kind == "inverse mixed RII" or kind.endswith("deletion") else
                         [raw.normalize_triangle(f) for f in inner])}
        if kind == "pure RIII":
            assert all(len(side) == 1 for side in sides)
            assert raw.pure_key(twins, arrows, pure_bases) == target_key
        else:
            assert raw.pure_key(twins, arrows, pure_bases) == source_key
            step["remaining_side_lengths"] = [len(side) for side in
                raw.support_sides(twins, arrows, pure_bases, triangle)]
        steps.append(step)
    assert emit(twins, arrows) == witness["endpoint"]
    for dart in source:
        if dart & ~3 in upper_bases:
            assert (twins[dart], arrows[dart]) == (source[dart], source_marks[dart])
    return steps, sorted(d//4 for d in upper_bases)


def main():
    paths = [HERE.parent / p for p in ("row1_upper_common/receipt.json",
             "row1_move3_isotopy/receipt.json", "row1_movie/stage_1.json")]
    marked, isotopy, stage = [raw.read(p) for p in paths]
    stage = stage["search"]["moves"]
    twins, arrows = raw.initial(marked["move3"]["endpoint"])
    rename = {b:a for a,b,_ in isotopy["pure_endpoint_chart"]}
    before_twins, before_arrows = raw.initial(stage[2]["diagram"], rename)
    after_twins, after_arrows = raw.initial(stage[3]["diagram"], rename)
    pure_bases = frozenset(d & ~3 for d in before_twins)
    source_key = raw.pure_key(before_twins, before_arrows, pure_bases)
    target_key = raw.pure_key(after_twins, after_arrows, pure_bases)
    assert raw.pure_key(twins, arrows, pure_bases) == source_key
    literal = tuple(4*label+slot for label, slot in ((36,1),(14,0),(29,1)))
    triangle = tuple(raw.normalized_slot(arrows,d) for d in literal)
    assert literal == tuple(4*rename[c]+i for c,i in stage[3]["move"][1])
    sides = raw.support_sides(twins, arrows, pure_bases, triangle)
    inner, outer, _ = neighborhood(twins, sides)
    initial = {"triangle": show(literal), "side_subedges": [show(s) for s in sides],
               "interior_faces": [show(f) for f in inner],
               "immediately_incident_exterior_faces": [show(f) for f in outer],
               "signed_data": invariants(arrows)}
    result, final_arrows = explore(twins, arrows, pure_bases, triangle, source_key, target_key)
    if final_arrows is not None:
        steps, unchanged_upper = replay_witness(twins, arrows, pure_bases, triangle,
                                              result["witness"], source_key, target_key)
        result["witness"]["replay_steps"] = steps
        result["witness"]["unchanged_upper_crossing_labels"] = unchanged_upper
        result["witness"]["stage_to_endpoint_chart"] = [[a, b,
            (raw.normalized_slot(after_arrows,4*b)-raw.normalized_slot(final_arrows,4*b))%4]
            for a,b in sorted(rename.items())]
    print(json.dumps({"task": "SSR-E03o", "baseline": "797cedb6ec4a", "date": "2026-11-30",
        "limits": {"moves": MAX_DEPTH, "admitted_states": MAX_STATES, "seconds": MAX_SECONDS,
            "inverse_pairs": MAX_INSERTIONS, "ranked_inverse_choices_per_expansion": INVERSE_BRANCH},
        "input_sha256": {str(p.relative_to(HERE.parent)): sha256(p.read_bytes()).hexdigest() for p in paths},
        "initial": initial, **result}, indent=1))


if __name__ == "__main__":
    main()
