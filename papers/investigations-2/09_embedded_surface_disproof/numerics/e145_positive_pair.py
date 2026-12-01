"""Find and replay a disk for the positive E142 pair by signed diagram moves."""

from collections import Counter
from heapq import heappop, heappush
from itertools import count
import json
from pathlib import Path

from e111_joint_replay import check_chart, pin
from e132_portal_replay import canonical_chart, owner_linking
from e135_lower_slide_disk import Diagram, E106, NAMES, cert_graph, trim


INPUT = Path(__file__).with_name("e142_trefoil_gate.json")
DIGEST = "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027"
STATE_LIMIT = 20_000
NONDECREASING_LIMIT = 20


def chart(diagram):
    return canonical_chart(diagram.words[2:4], diagram.signs)


def state_key(diagram):
    return tuple(word[word.index(min(word)):] + word[:word.index(min(word))]
                 for word in diagram.words[2:4])


def move(diagram, face):
    if len(face) > 1:
        child, details = E106["reidemeister"](diagram, face)
    else:
        label, = (d[0] for d in face)
        assert sum(d[0] == label for word in diagram.words for d in word) == 2
        assert any(sum(d[0] == label for d in word) == 2 for word in diagram.words)
        remaining = tuple(tuple(d for d in word if d[0] != label) for word in diagram.words)
        child = diagram.rebuild(remaining, {c: s for c, s in diagram.signs.items() if c != label})
        details = dict(face=face, removed_signs=[(label, diagram.signs[label])],
                       inverse_restores_old_words=diagram.words)
    check_chart(child.words, child.signs)
    return child, dict(kind={1: "I", 2: "II", 3: "III"}[len(face)], **details)


def neighbors(diagram, nondecreasing):
    for face in diagram.faces(-1):
        size = len(face)
        if size not in (1, 2, 3) or len({d[0] for d in face}) != size:
            continue
        heights = sorted(d[1] % 2 + diagram.mate[d][1] % 2 for d in face)
        if size == 2 and (heights != [0, 2] or sum(diagram.signs[d[0]] for d in face)):
            continue
        if size == 3 and (heights != [0, 1, 2] or nondecreasing == NONDECREASING_LIMIT):
            continue
        try:
            child, details = move(diagram, face)
        except (AssertionError, ValueError):
            # The move must be planar with a unique certified inverse.
            continue
        yield child, details, nondecreasing + (size == 3)


def search(start):
    serial = count()
    first = state_key(start)
    best_nondec = {first: 0}
    pending = [(len(start.signs), 0, next(serial), start, ())]
    best = None
    visited = 0
    tested = set()
    while pending and visited < STATE_LIMIT:
        n, nondec, _, current, path = heappop(pending)
        key = state_key(current)
        if nondec != best_nondec[key] or (key, nondec) in tested:
            continue
        tested.add((key, nondec))
        visited += 1
        rim = current.words[2]
        if len({d[0] for d in rim}) == len(rim):
            for side in ("right", "left"):
                graph = cert_graph(current, side)
                if not graph["feasible"]:
                    continue
                score = (graph["slide_hits"], n, len(path))
                if best is None or score < best[0]:
                    best = score, current, path, graph
                if score[0] == 1:
                    return best, visited, "one_hit"
        for child, details, steps in neighbors(current, nondec):
            new_key = state_key(child)
            if steps >= best_nondec.get(new_key, NONDECREASING_LIMIT + 1):
                continue
            best_nondec[new_key] = steps
            heappush(pending, (len(child.signs), steps, next(serial), child,
                               (*path, details["face"])))
    assert best is not None
    return best, visited, "state_limit" if pending else "frontier_exhausted"


def replay(start, endpoint, path):
    current = start
    moves = []
    prior = []
    for face in path:
        prior.append(current)
        current, record = move(current, face)
        moves.append(dict(crossings_after=len(current.signs), **record))
    assert current == endpoint
    for previous, record in zip(reversed(prior), reversed(moves), strict=True):
        if record["kind"] == "III":
            current, _ = move(current, record["inverse_face"])
        else:
            signs = {**current.signs, **dict(record["removed_signs"])}
            restored = current.rebuild(record["inverse_restores_old_words"], signs)
            assert move(restored, record["face"])[0] == current
            current = restored
        assert current.words == previous.words and current.signs == previous.signs
    return moves


def main():
    source = pin(INPUT, DIGEST)
    positive, = (x for x in source["turns"] if x["core_turn"] == 1)
    full = Diagram.read(positive["full_chart"])
    selected = trim(full, (1, 3))
    pair = selected.rebuild(((), (), selected.words[1], selected.words[3], (), ()))
    assert owner_linking(pair.words, pair.signs)[0][2][3] == 1
    (score, endpoint, path, graph), visited, exit_reason = search(pair)
    assert score[0] == len(graph["hits"])
    assert sum(hit[-1] for hit in graph["hits"]) == 1
    assert owner_linking(endpoint.words, endpoint.signs)[0][2][3] == 1
    movie = replay(pair, endpoint, path)
    receipt = dict(task="E145", source_sha256=DIGEST,
                   ordered_components=["U1", "slide"],
                   movie_word_slots=NAMES,
                   omitted_components=["U0", "U2", "gamma_u", "gamma_l"],
                   initial_crossings=len(pair.signs), final_crossings=len(endpoint.signs),
                   search_state_limit=STATE_LIMIT, search_nondecreasing_limit=NONDECREASING_LIMIT,
                   states_tested=visited, termination=exit_reason,
                   move_counts=dict(Counter(row["kind"] for row in movie)),
                   initial=chart(pair), endpoint=chart(endpoint), movie=movie,
                   inverse_recovers_pair=True, disk=graph)
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
