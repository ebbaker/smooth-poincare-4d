"""Bounded marked preparation at the ends of the three pure sides, SSR-E03bt."""
import argparse
from collections import Counter
from hashlib import sha256
from heapq import heappop, heappush
from itertools import count, permutations
import json
from pathlib import Path
import runpy
from time import monotonic

HERE = Path(__file__).resolve().parent
BASE = HERE.parent
P = runpy.run_path(str(BASE / "row1_move16_preparation/prepare.py"))
raw, M = P["raw"], P["M"]
pack, show = P["pack"], P["show"]
INPUT = BASE / "row1_move16_preparation/word.json"
assert sha256(INPUT.read_bytes()).hexdigest() == "9a9e7f56f285243fa221401510a77209c2fabb1ca3344a0b9338062e93443a60"
origin = json.loads(INPUT.read_bytes())["endpoint"]
initial = M["parse"](origin["endpoint_raw"]), tuple(pack(r["dart_raw"]) for r in origin["marks"])
assert P["inventory"](initial) == origin["marks"]
assert P["receiving"](initial) and P["summary"](initial)["lower_attaching_intervals"] == origin["lower_attaching_intervals"]
MAX_BIRTHS, MAX_MOVES, MAX_TRIALS, MAX_SECONDS = 12, 45, 60000, 180


def side_data(chart):
    twins, arrows = chart
    paths = [raw.side(twins, d, P["bases"])[0] for d in P["corner"]]
    counts = []
    for path in paths:
        signed = [0, 0, 0, 0]
        for d in path[:-1]:
            vertex = twins[d]
            spectator = abs(arrows[vertex ^ 1])
            assert spectator in (3, 4)
            column = 2 * (spectator - 3) + (1 - vertex % 2)
            signed[column] += raw.crossing_sign(arrows, vertex & ~3)
        counts.append(signed)
    return paths, counts


def score(state, word):
    paths, signed = side_data(state[0])
    return (sum(map(len, paths)), sum(abs(v) for row in signed for v in row),
            len(paths[0]), sum(op[0] == "birth" for op in word), len(word))


def corner_births(state, region):
    """Each trial puts a newborn on the transverse pure branch at a rim corner.
    Its other germ meets the first spectator visit on an incident rim side.
    """
    (twins, arrows), _ = state
    clear = P["protected"](state)
    paths, _ = side_data(state[0])
    pairs = set()
    for path in paths:
        if len(path) == 1:
            continue
        for endpoint, visit in ((path[0], twins[path[0]]), (twins[path[-1]], path[-1])):
            pure_base, mixed_base = endpoint & ~3, visit & ~3
            pure_germs = {raw.rotate(endpoint, j) for j in (1, -1)}
            mixed_germs = {raw.rotate(visit, j) for j in (1, -1)}
            pure_ports = pure_germs | {twins[d] for d in pure_germs}
            mixed_ports = mixed_germs | {twins[d] for d in mixed_germs}
            for face in region[1] + region[2]:
                for a in sorted((set(face) & pure_ports) - clear):
                    for b in sorted((set(face) & mixed_ports) - clear):
                        assert abs(arrows[a]) <= 2 < abs(arrows[b])
                        for over, under in ((a,b), (b,a)):
                            pairs.add((over, under, pure_base, mixed_base))
    fresh = max(twins) + 1
    for over, under, pure_base, mixed_base in sorted(pairs):
        yield ("birth", (over, under, fresh, fresh+4)), {pure_base//4, mixed_base//4}


def key(state):
    # All fixed material parameters are encoded by the named directed darts.
    return sha256(repr(P["state_key"](state)).encode()).digest()


def search():
    started = monotonic()
    serial = count()
    queue = []
    seen = {}
    stats = Counter()
    best = None
    success = False
    def admit(state, word):
        nonlocal best
        rank = score(state, word)
        budget = rank[-2:]
        token = key(state)
        frontier = seen.get(token, [])
        if any(a <= budget[0] and b <= budget[1] for a,b in frontier):
            return
        seen[token] = [(a,b) for a,b in frontier if not (a >= budget[0] and b >= budget[1])] + [budget]
        heappush(queue, (rank, next(serial), state, word, token))
        stats["admitted"] += 1
        if best is None or rank < best[0]:
            best = rank, word
    def trial(state, op):
        stats["trials"] += 1
        child = P["advance"](state, op)
        if child is None:
            stats["receiving_rejections"] += 1
        return child
    def bounded():
        return stats["trials"] >= MAX_TRIALS or monotonic()-started >= MAX_SECONDS

    admit(initial, ())
    while queue and not bounded():
        rank, _, state, word, token = heappop(queue)
        if rank[-2:] not in seen[token]:
            continue
        region = P["neighborhood"](state[0])
        if region[0] == (1,1,1):
            stats["literal_charts"] += 1
            if op := P["literal"](state, region):
                best = rank, word + (op,)
                success = True
                break
            stats["literal_receiving_rejections"] += 1
        if len(word) >= MAX_MOVES - 1:
            continue
        stats["expanded"] += 1
        for op in P["fixed_ops"](state, region[1]+region[2]):
            if bounded():
                break
            if child := trial(state, op):
                admit(child, word+(op,))
        if rank[-2] >= MAX_BIRTHS or len(word) > MAX_MOVES-3:
            continue
        for birth, required in corner_births(state, region):
            if bounded():
                break
            child = trial(state,birth)
            if child is None:
                continue
            area = P["neighborhood"](child[0])
            for op in P["fixed_ops"](child, area[1]+area[2]):
                if bounded():
                    break
                vertices = {d//4 for d in op[1]}
                if op[0]!="III" or not required <= vertices or not vertices & {d//4 for d in birth[1][2:]}:
                    continue
                if after := trial(child,op):
                    admit(after,word+(birth,op))
    return dict(success=success, selected=P["encode"](best[1]), best_rank=best[0],
                counters=stats, queued=len(queue), elapsed_seconds=round(monotonic()-started,3),
                stop="marked target" if success else "trial limit" if stats["trials"]>=MAX_TRIALS
                else "time limit" if bounded() else "queue exhausted")


def replay(operations):
    state = initial
    steps = []
    for op in operations:
        region = P["neighborhood"](state[0])
        kind, support = op
        where, = [face for face in region[1]+region[2] if
                  (all(d in face for d in support[:2]) if kind=="birth" else M["cycle"](support)==face)]
        if kind=="birth":
            assert op in P["births"](state, region)
        elif kind=="pure":
            assert P["literal"](state, region)==op
        else:
            assert op in P["fixed_ops"](state,[where])
        child = P["advance"](state,op)
        assert child
        step = dict(move=P["encode"]([op])[0], support_face=list(map(show,where)),
                    region="interior" if where in region[1] else "whole-edge exterior collar",
                    incoming_rim=region[0], crossings_after=len(child[0][0])//4,
                    incoming_signed_counts=side_data(state[0])[1], inverse=P["inverse_step"](state,child,op))
        steps.append(step)
        state = child
    final = bool(operations and operations[-1][0]=="pure")
    endpoint=P["summary"](state,final)
    if final:
        pmap,_=M["projection"](state[0],P["pure"][1],P["labels"])
        face,=P["stages"][16]["supporting_faces"]
        endpoint["next_saved_support"]=M["inspect_support"](state[0],pmap,face,endpoint["marks"],
                                                           endpoint["lower_attaching_intervals"],"raw")
    return dict(task="SSR-E03bt",steps=steps,endpoint=endpoint)


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--replay",type=Path)
    args=parser.parse_args()
    if args.replay:
        print(json.dumps(replay(P["decode"](json.loads(args.replay.read_bytes())["selected"])),separators=(",",":")))
    else:
        print(json.dumps(search(),indent=1))
