"""SSR-E03bo. Marked, bounded preparation on the saved move-16 projection."""
import argparse
from collections import Counter, deque
from hashlib import sha256
from heapq import heappush, heappop
from itertools import count, permutations, product
import json
from pathlib import Path
import runpy
from time import monotonic

HERE = Path(__file__).resolve().parent
BASE = HERE.parent
M = runpy.run_path(str(BASE / "row1_move15_marks/replay.py"))
R = runpy.run_path(str(BASE / "row1_move9_faces/search.py"))
raw = R["raw"]
pack, show = M["pack"], M["show"]
FROZEN = {
    "row1_move15_marks/receipt.json": "ed090b4dc688067f25b9527d245bcbff0868325d85c1c2cee3d46c05df6acc88",
    "row1_movie/stage_1.json": M["INPUTS"]["row1_movie/stage_1.json"],
    "row1_move5_feet/receipt.json": M["INPUTS"]["row1_move5_feet/receipt.json"],
}
for filename, digest in FROZEN.items():
    assert sha256((BASE / filename).read_bytes()).hexdigest() == digest
origin = raw.read(BASE / "row1_move15_marks/receipt.json")["levels"][-1]
stages = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
feet = raw.read(BASE / "row1_move5_feet/receipt.json")["inverse_levels_17_through_5"]
labels = origin["pure_projection"]["stage_to_raw_chart"]
pure = [M["parse"](stages[i]["diagram"]) for i in (14, 15)]
saved_face, = stages[15]["supporting_faces"]
start = M["parse"](origin["endpoint_raw"])
lookup = M["projection"](start, pure[0], labels)[0]
corner = tuple(lookup[pack(d)] for d in saved_face)
bases = {d & ~3 for d in lookup.values()}
corners = {d // 4 for d in corner}
foot_names = ("foot-1", "foot-2")
names = [r["mark"] for r in origin["marks"]]
foot_ids = [names.index(k) for k in foot_names]
initial_darts = tuple(pack(r["dart_raw"]) for r in origin["marks"])
# All eligible II moves have empty material support. On III the directed
# parameter is fixed, so the named dart tuple determines the entire marking.
initial = (start, initial_darts)
first = ("III", (26, 62, 75))
pure_key = raw.pure_key(*start, bases)


def neighborhood(chart):
    twins, _ = chart
    sides = [raw.side(twins, d, bases)[0] for d in corner]
    faces = list(raw.walk_faces(twins))
    by_dart = {d: f for f in faces for d in f}
    rim = set().union(*sides)
    reverse = {twins[d] for d in rim}
    inner, outer = {by_dart[d] for d in rim}, {by_dart[d] for d in reverse}
    todo = list(inner)
    while todo:
        face = todo.pop()
        for d in face:
            adjacent = by_dart[twins[d]]
            if d not in rim and d not in reverse and adjacent not in inner:
                inner.add(adjacent)
                todo.append(adjacent)
    assert not inner & outer
    return tuple(map(len, sides)), sorted(inner), sorted(outer)


def protected(state):
    (twins, _), darts = state
    return set(darts) | {twins[d] for d in darts}


def receiving(state, final=False):
    (twins, arrows), darts = state
    for idx, ref in zip(foot_ids, feet[str(15 + final)], strict=True):
        d, e = [lookup[pack(x)] for x in (ref["dart"], ref["mate"])]
        path, target = raw.side(twins, d, bases)
        if target != e or darts[idx] not in path or arrows[darts[idx]] != -1:
            return False
    d = darts[foot_ids[1]]
    return darts[names.index("Lminus")] == d


def transition(state, op):
    chart, darts = state
    twins, arrows = chart
    kind, support = op
    if kind in ("III", "pure"):
        face = raw.normalize_triangle(support)
        target = raw.type_three(*chart, face)
        # Match the directed first, middle and last segment on each strand.
        transfer = {}
        for d in face:
            e = twins[d]
            a, b = (d, e) if arrows[d] < 0 else (e, d)
            for source, image in ((a ^ 2, b), (a, b ^ 2), (b, a ^ 2), (b ^ 2, a)):
                transfer[source] = image
        moved = tuple(transfer.get(d, d) for d in darts)
        assert all(target[0][transfer.get(d,d)] == transfer.get(e,e) for d,e in twins.items())
    elif kind == "birth":
        over, under, fresh, second = support
        assert not {over, under} & protected(state)
        target = raw.insert_two(*chart, over, under, fresh, second)
        moved = darts
    else:
        assert kind == "delete"
        inside = {4 * (d // 4) + i for d in support for i in range(4)}
        assert not inside & protected(state)
        target = raw.delete_two(*chart, support)
        moved = darts
    assert all(target[1][e] == arrows[d] for d, e in zip(darts, moved, strict=True))
    return target, moved


def state_key(state):
    (twins, arrows), darts = state
    return tuple(sorted(twins.items())), tuple(sorted(arrows.items())), darts


def inventory(state):
    chart, darts = state
    slots, normalized = M["normalized"](chart)
    rows = [dict(row, dart_raw=show(d), mate_raw=show(chart[0][d]),
                 dart_normalized=show(slots[d]), mate_normalized=show(slots[chart[0][d]]))
            for row, d in zip(origin["marks"], darts, strict=True)]
    result = M["inventory"](chart, rows, "raw")
    assert result == M["inventory"](normalized, rows, "normalized")
    assert all(value == origin[k] for k, value in result.items())
    return rows


def fixed_ops(state, neighborhood_faces):
    chart, _ = state
    twins, arrows = chart
    used = protected(state)
    for face in neighborhood_faces:
        if all(abs(arrows[(d & ~3) + i]) < 3 for d in face for i in (0, 1)):
            continue
        triangle = raw.normalize_triangle(face)
        if triangle:
            yield ("III", triangle)
        elif R["admissible_deletion"](twins, arrows, face):
            if all((d & ~3) + i not in used for d in face for i in range(4)):
                yield ("delete", face)


def advance(state, op):
    child = transition(state, op)
    final = op[0] == "pure"
    if not receiving(child, final):
        return None
    if final:
        M["projection"](child[0], pure[1], labels)
    else:
        assert raw.pure_key(*child[0], bases) == pure_key
    # All sites and complete intervals follow the same monotone map on
    # each strand. Check the resulting cyclic order for every admission.
    inventory(child)
    return child


def literal(state, region):
    lengths, inner, _ = region
    if lengths == (1, 1, 1) and M["cycle"](corner) in inner:
        op = ("pure", raw.normalize_triangle(corner))
        if advance(state, op):
            return op
    return None


def no_birth(exit_state):
    todo = deque([(exit_state, ())])
    seen = {state_key(exit_state)}
    rows = []
    cuts = 0
    while todo and len(rows) < 128:
        state, path = todo.popleft()
        area = neighborhood(state[0])
        choices = list(fixed_ops(state, area[1] + area[2]))
        rows.append(dict(path=encode(path), rim=area[0], legal_mark_clear_II_or_III=encode(choices),
                         literal_target=bool(literal(state, area))))
        for op in choices:
            child = advance(state, op)
            if child and state_key(child) not in seen:
                if len(path) >= 12:
                    cuts += 1
                    continue
                seen.add(state_key(child))
                todo.append((child, path + (op,)))
    return dict(levels=rows, unprocessed=len(todo), truncated_depth_offers=cuts)


def births(state, region):
    chart, _ = state
    twins, arrows = chart
    used = protected(state)
    fresh = max(twins) + 1
    tried = set()
    for face in region[1] + region[2]:
        ports = [d for d in face if d not in used]
        for over, under in permutations(ports, 2):
            if (over, under) in tried or twins[over] == under:
                continue
            if (abs(arrows[over]) <= 2) == (abs(arrows[under]) <= 2):
                continue
            tried.add((over, under))
            yield ("birth", (over, under, fresh, fresh + 4))


def encode(ops):
    return [[kind, [show(d) for d in support]] for kind, support in ops]


def decode(rows):
    return tuple((kind, tuple(map(pack, support))) for kind, support in rows)


def constructive(exit_state):
    started = monotonic()
    stats = Counter()
    serial = count()
    queue = []
    best = None
    hit = False
    limits = set()

    def add(state, word, blocks):
        nonlocal best
        rim = neighborhood(state[0])[0]
        score = (sum(rim), sum(kind == "birth" for kind, _ in word), len(word))
        if best is None or score < best[0]:
            best = (score, word, rim)
        heappush(queue, (*score, next(serial), state, word, blocks))

    def cutoff():
        if monotonic() - started >= 120:
            limits.add("time")
        if stats["local_children"] >= 25000:
            limits.add("local children")
        return bool(limits)

    add(exit_state, (), 0)
    visited = set()
    while queue and stats["expanded_roots"] < 12 and not cutoff():
        prior_length, _, _, _, root, prefix, depth = heappop(queue)
        key = state_key(root)
        if key in visited:
            continue
        visited.add(key)
        region = neighborhood(root[0])
        if op := literal(root, region):
            best = ((3, sum(k == "birth" for k, _ in prefix), len(prefix)+1), prefix+(op,), region[0])
            hit = True
            break
        if depth >= 10:
            stats["roots_at_block_limit"] += 1
            continue
        stats["expanded_roots"] += 1

        def descend(state, segment, remaining):
            if cutoff():
                return
            area = neighborhood(state[0])
            if segment and sum(area[0]) < prior_length:
                add(state, prefix+segment, depth+1)
            if not remaining:
                return
            for op in fixed_ops(state, area[1] + area[2]):
                if cutoff():
                    break
                stats["local_children"] += 1
                child = advance(state, op)
                if child is not None:
                    descend(child, segment+(op,), remaining-1)

        descend(root, (), 3)
        for birth in births(root, region):
            if cutoff():
                break
            stats["local_children"] += 1
            stats["clear_births_examined"] += 1
            child = transition(root, birth)
            opened = neighborhood(child[0])
            new = {d // 4 for d in birth[1][2:]}
            ops = [op for op in fixed_ops(child, opened[1]+opened[2]) if op[0] == "III"
                   and {d // 4 for d in op[1]} & new and {d // 4 for d in op[1]} & corners]
            if not ops:
                continue
            stats["births_opening_corner"] += 1
            child = advance(root, birth)
            if child is None:
                continue
            for op in ops:
                if cutoff():
                    break
                stats["local_children"] += 1
                after = advance(child, op)
                if after is not None:
                    descend(after, (birth, op), 2)
    if queue and stats["expanded_roots"] == 12 and not hit:
        limits.add("block roots")
    return dict(success=hit, elapsed_seconds=round(monotonic()-started, 3), counters=stats,
                cutoffs=sorted(limits), unprocessed_block_offers=len(queue), best_rim=best[2],
                selected=encode((first,)+best[1]))


def summary(state, final=False):
    chart, darts = state
    rows = inventory(state)
    projection, _ = M["projection"](chart, pure[int(final)], labels)
    slots, norm = M["normalized"](chart)
    intervals = {}
    for idx, ref in zip(foot_ids, feet[str(15+final)], strict=True):
        name = names[idx]
        intervals[name] = {"pure_edge_in_printed_direction":[ref["dart"],ref["mate"]]}
        for key, s in (("raw", None), ("normalized", slots)):
            part, = origin["lower_attaching_intervals"][name][key]
            d, e = darts[idx], chart[0][darts[idx]]
            intervals[name][key] = [dict(part, directed_joint_edge=[show(s[d] if s else d),show(s[e] if s else e)])]
    assert receiving(state, final)
    support = None if final else M["inspect_support"](chart, projection, saved_face, rows, intervals, "raw")
    return dict(endpoint_raw=M["emit"](chart),endpoint_normalized=M["emit"](norm),marks=rows,
                lower_attaching_intervals=intervals, stage_index=14+final,
                raw_to_pure=[[show(projection[p]),show(p)] for p in sorted(projection)],
                saved_move16_support=support)


def inverse_step(before, after, op):
    (a,b), _ = before
    (t,arrows), _ = after
    kind, support = op
    if kind in ("III","pure"):
        nameset = {d // 4 for d in support}
        inverse, = [f for f in raw.walk_faces(t) if len(f)==3 and {d // 4 for d in f} == nameset]
        assert transition(after, ("III", inverse)) == before
        return dict(kind="III", face=list(map(show,inverse)))
    if kind == "birth":
        nameset = {d // 4 for d in support[2:]}
        face, = [f for f in raw.walk_faces(t) if len(f)==2 and {d // 4 for d in f}==nameset]
        assert R["admissible_deletion"](t, arrows, face)
        assert transition(after, ("delete", face)) == before
        return dict(kind="delete", face=list(map(show,face)), cuts_from_each_forward_port=["1/2","3/4"])
    fresh = [d & ~3 for d in support]
    inside = {u+i for u in fresh for i in range(4)}
    adjacent = {a[d] for d in inside} - inside
    for face in raw.walk_faces(t):
        for c,d in permutations([u for u in face if u in adjacent],2):
            if d == t[c]:
                continue
            for v,w in permutations(fresh):
                for i,j in product((0,2),repeat=2):
                    tt,aa = raw.insert_two(t,arrows,c,d,v,w)
                    rotate = {e:e ^ (i if e & ~3 == v else j if e & ~3 == w else 0) for e in tt}
                    if ({rotate[e]:rotate[x] for e,x in tt.items()},{rotate[e]:x for e,x in aa.items()})==(a,b):
                        assert after[1]==before[1] and not adjacent & protected(after)
                        return dict(kind="birth",face=list(map(show,face)),ports=list(map(show,(c,d))),
                                    labels=[v//4,w//4],slot_rotations=[i,j],cuts_from_each_inverse_port=["1/3","2/3"])
    raise ValueError("no inverse birth")


def replay(ops):
    state = initial
    steps = []
    assert ops[0] == first
    for op in ops:
        rim, inner, outer = neighborhood(state[0])
        kind, support = op
        if kind == "birth":
            assert op in births(state, (rim, inner, outer))
            where, = [f for f in inner+outer if all(p in f for p in support[:2])]
        else:
            where, = [f for f in inner+outer if M["cycle"](support)==f]
            if kind != "pure":
                assert op in fixed_ops(state, [where])
            else:
                assert literal(state, (rim, inner, outer)) == op
        child = advance(state, op)
        assert child is not None
        # The saved feet may meet III germs. Their whole intervals use the
        # same affine map as the centers. All II operations have empty support.
        changed = []
        for name,d,e in zip(names,state[1],child[1],strict=True):
            old, new = [show(d),show(state[0][0][d])],[show(e),show(child[0][0][e])]
            if old!=new:
                changed.append([name,old,new])
        steps.append(dict(move=encode([op])[0],support_face=list(map(show,where)),
                          region="interior" if where in inner else "whole-edge exterior collar",
                          incoming_rim=rim, crossings_after=len(child[0][0])//4,
                          inverse=inverse_step(state,child,op),moving_names=changed))
        state = child
    last = summary(state, ops[-1][0]=="pure")
    if last["saved_move16_support"]:
        lengths, inner, outer = neighborhood(state[0])
        last["eligible_nonbirth_on_rim_neighborhood"]=encode(fixed_ops(state,inner+outer))
    return dict(task="SSR-E03bo",input_sha256=FROZEN,steps=steps,endpoint=last)


if __name__ == "__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--replay", type=Path)
    args=parser.parse_args()
    if args.replay:
        operations=decode(json.loads(args.replay.read_bytes())["selected"])
        print(json.dumps(replay(operations),separators=(",",":")))
    else:
        exit_state=advance(initial,first)
        assert exit_state and neighborhood(exit_state[0])[0]==(9,5,5)
        no_birth_scan=no_birth(exit_state)
        result=constructive(exit_state)
        replay(decode(result["selected"]))
        print(json.dumps(dict(no_birth=no_birth_scan,**result),indent=1))
