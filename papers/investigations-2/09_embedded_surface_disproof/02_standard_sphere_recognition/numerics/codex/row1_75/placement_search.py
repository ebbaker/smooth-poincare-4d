"""Bounded whole-link Reidemeister search for the literal row-1 seed projection."""
import argparse
from collections import defaultdict
import heapq
from itertools import permutations
import json
import resource
import sys
import time

import snappy
from spherogram.links import simplify
from spherogram.links.links_base import CrossingStrand

from replay import CENSUS, HERE, read, rooted_chart


def plane_key(link):
    # Tails are immaterial for this pruning key. The accepted collar separately
    # checks the exact orientation at every move and at its endpoint.
    return min(tuple(row[:2] for row in rooted_chart(c, i)[0])
               for c in link.crossings for i in range(4))


def labelled_key(link):
    return tuple((c.label, tuple((b.label, j) for b, j in c.adjacent))
                 for c in link.crossings)


def nonincreasing_moves(link):
    for i in range(len(link.crossings)):
        child = link.copy()
        eliminated, _ = simplify.reidemeister_I_and_II(child, child.crossings[i])
        if eliminated:
            child._rebuild(same_components_and_orientations=True)
            yield child, ('reduce', i, sorted(c.label for c in eliminated))
    for face in simplify.possible_type_III_moves(link):
        darts = [(link.crossings.index(port.crossing), port.strand_index) for port in face]
        child = link.copy()
        simplify.reidemeister_III(child, [CrossingStrand(child.crossings[i], j) for i, j in darts])
        child._rebuild(same_components_and_orientations=True)
        yield child, ('r3', darts)


def pure_distances(start, goal):
    key = plane_key(start)
    diagrams = {key: start}
    frontier = [key]
    predecessors = defaultdict(set)
    for _ in range(35):
        next_frontier = []
        for key in frontier:
            for child, _ in nonincreasing_moves(diagrams[key]):
                child_key = plane_key(child)
                predecessors[child_key].add(key)
                if child_key not in diagrams:
                    diagrams[child_key] = child
                    next_frontier.append(child_key)
        if not next_frontier:
            break
        frontier = next_frontier
    if goal not in diagrams:
        return {}, len(diagrams)

    distances = {goal: 0}
    frontier = [goal]
    while frontier:
        next_frontier = []
        for key in frontier:
            for parent in predecessors[key]:
                if parent not in distances:
                    distances[parent] = distances[key] + 1
                    next_frontier.append(parent)
        frontier = next_frontier
    return distances, len(diagrams)


def mixed_inverse_moves(link):
    for face in link.faces():
        for c, d in permutations(face, 2):
            if d == c.opposite() or c.crossing.strand_components[c.strand_index] == d.crossing.strand_components[d.strand_index]:
                continue
            first = (link.crossings.index(c.crossing), c.strand_index)
            second = (link.crossings.index(d.crossing), d.strand_index)
            child = link.copy()
            label = max(x.label for x in child.crossings) + 1
            a, b = [CrossingStrand(child.crossings[i], j) for i, j in (first, second)]
            simplify.reverse_type_II(child, a, b, label, label + 1, rebuild=True)
            yield child, ('r2+', [first, second], [label, label + 1])


def search(mode):
    alternate = mode == 'alternate'
    drawing = read(HERE / ('joint_pd_alternate.json' if alternate else 'joint_pd.json'))
    joint = snappy.Link(drawing['pd'])
    literal = snappy.Link(read(CENSUS / 'seed_1.json')['seed']['certificate'][0])
    ranks, pure_states = pure_distances(joint.sublink(0), plane_key(literal))
    if not ranks:
        return dict(pure_states=pure_states, reason='literal projection absent from pure orbit')

    queue = []
    history = []
    seen = set()

    def enqueue(link, parent, move, depth):
        key = labelled_key(link)
        if key in seen:
            return
        rank = ranks.get(plane_key(link.sublink(0)))
        if rank is None:
            return
        seen.add(key)
        index = len(history)
        history.append((parent, move))
        heapq.heappush(queue, (rank, len(link.crossings), depth, index, link))

    enqueue(joint, None, None, 0)
    start = time.monotonic()
    budget = 68 if mode == 'mixed' else 84
    best = None
    expanded = 0
    while queue and time.monotonic() - start < budget:
        max_rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
        if sys.platform != 'darwin':
            max_rss *= 1024
        if max_rss >= 2 * 1024**3:
            break
        rank, crossings, depth, index, link = heapq.heappop(queue)
        expanded += 1
        if best is None or rank < best['rank']:
            path = []
            previous = index
            while previous is not None:
                previous, move = history[previous]
                if move is not None:
                    path.append(move)
            best = dict(rank=rank, crossings=crossings, travel=list(reversed(path)),
                        pd=link.PD_code())
        if rank == 0:
            break
        for child, move in nonincreasing_moves(link):
            enqueue(child, index, move, depth + 1)
        if mode == 'mixed' and rank <= 3 and crossings == 31 and depth <= 11:
            for child, move in mixed_inverse_moves(link):
                enqueue(child, index, move, depth + 1)
    return dict(pure_states=pure_states, best=best, expanded=expanded, pending=len(queue))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=('decreasing', 'mixed', 'alternate'))
    args = parser.parse_args()
    print(json.dumps(search(args.mode), indent=1))
