#!/usr/bin/env python3
"""Bounded SP4-M3-E25 search for nonincreasing paths relative to the R07 cap."""

from collections import Counter, deque
from dataclasses import dataclass
import hashlib
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path

import regina


SLOTS = range(5)
ROOT = "E25 fixed D"
BOUND = 5_000
DIMENSIONS = (0, 1, 2)
DELTAS = (-4, -2, 0)


@dataclass(frozen=True)
class Step:
    dimension: int
    simplex: int
    slots: tuple[int, ...]


def initial_state():
    # Share the frozen R07 input constructor, then use a separate search.
    module_path = Path(__file__).resolve().parents[3] / "master-3/numerics/refined_q.py"
    spec = spec_from_file_location("refined_q", module_path)
    original = module_from_spec(spec)
    spec.loader.exec_module(original)
    q = regina.Triangulation4.fromIsoSig(original.SIGNATURE)
    facets = original.facets_from_regina(q)
    mark = "0"
    for i in (0, 1, 2):
        facets = original.subdivide(facets, mark)
        mark = f"{mark}.{i}"
    triangulation, cells = original.build(facets)
    root = cells[mark]
    root.setDescription(ROOT)
    root.lock()
    check_state(triangulation, root, 16)
    return triangulation, root


def check_state(triangulation, root, count):
    assert triangulation.size() == count
    assert triangulation.isClosed() and triangulation.isConnected()
    assert triangulation.isValid() and triangulation.isOrientable()
    assert root.description() == ROOT and root.isLocked()
    assert sum(s.description() == ROOT for s in triangulation.simplices()) == 1
    assert len({root.vertex(i).index() for i in SLOTS}) == 5
    assert all(root.adjacentSimplex(i).index() != root.index() for i in SLOTS)


def key_of(triangulation, root):
    """Complete table in breadth-first order, with the root slots fixed."""
    n = triangulation.size()
    ordered = [root]
    names = [-1] * n
    names[root.index()] = 0
    labels = [regina.Perm5()]  # old slot -> canonical slot, in discovery order
    key = bytearray()
    for name, simplex in enumerate(ordered):
        label = labels[name]
        local = label.inverse()
        for i in SLOTS:
            j = local[i]
            neighbour = simplex.adjacentSimplex(j)
            gluing = simplex.adjacentGluing(j)
            old_name = neighbour.index()
            if names[old_name] < 0:
                names[old_name] = len(ordered)
                ordered.append(neighbour)
                labels.append(label * gluing.inverse())
            next_name = names[old_name]
            canonical_gluing = labels[next_name] * gluing * local
            key.extend((next_name, canonical_gluing.permCode2()))
    assert len(ordered) == n
    return bytes(key)


def from_key(key):
    triangulation = regina.Triangulation4()
    simplices = [triangulation.newPentachoron() for _ in range(len(key) // 10)]
    for a, simplex in enumerate(simplices):
        for i in SLOTS:
            offset = 10 * a + 2 * i
            b, code = key[offset : offset + 2]
            gluing = regina.Perm5.fromPermCode2(code)
            if (a, i) < (b, gluing[i]):
                simplex.join(i, simplices[b], gluing)
    root = simplices[0]
    root.setDescription(ROOT)
    root.lock()
    return triangulation, root


def relabel(triangulation, root, root_permutation):
    """Reverse the simplex indices and also apply nonuniform slot relabellings."""
    result = regina.Triangulation4()
    n = triangulation.size()
    new_cells = [result.newPentachoron() for _ in range(n)]
    labels = [regina.Perm5.Sn[(17 * a + 31) % 120] for a in range(n)]
    labels[root.index()] = root_permutation
    for simplex in triangulation.simplices():
        a = simplex.index()
        for i in SLOTS:
            b = simplex.adjacentSimplex(i).index()
            gluing = simplex.adjacentGluing(i)
            if (a, i) < (b, gluing[i]):
                new_cells[n - 1 - a].join(
                    labels[a][i], new_cells[n - 1 - b],
                    labels[b] * gluing * labels[a].inverse(),
                )
    new_root = new_cells[n - 1 - root.index()]
    new_root.setDescription(ROOT)
    new_root.lock()
    return result, new_root


def validate_key(triangulation, root, key):
    rebuilt, rebuilt_root = from_key(key)
    assert key_of(rebuilt, rebuilt_root) == key
    assert rebuilt.isoSig() == triangulation.isoSig()
    other, other_root = relabel(triangulation, root, regina.Perm5())
    assert key_of(other, other_root) == key


def describe(face, dimension):
    embedding = face.embedding(0)
    local = embedding.vertices()
    return Step(dimension, embedding.simplex().index(),
                tuple(sorted(local[i] for i in range(dimension + 1))))


def face_at(triangulation, step):
    simplex = triangulation.simplex(step.simplex)
    for local_face in range((5, 10, 10)[step.dimension]):
        face = simplex.face(step.dimension, local_face)
        for embedding in face.embeddings():
            if embedding.simplex().index() == step.simplex:
                local = embedding.vertices()
                slots = tuple(sorted(local[i] for i in range(step.dimension + 1)))
                if step.slots == slots:
                    return face
    raise AssertionError(step)


def support(face):
    return {embedding.simplex().index() for embedding in face.embeddings()}


def apply_move(triangulation, root, face, dimension):
    assert root.index() not in support(face)
    assert triangulation.hasPachner(face)
    result = regina.Triangulation4(triangulation)
    same_root = result.simplex(root.index())
    assert result.pachner(result.translate(face))
    check_state(result, same_root, triangulation.size() + DELTAS[dimension])
    return result, same_root


def print_path(parents, finish):
    path = []
    key = finish
    while parents[key] is not None:
        previous, step = parents[key]
        path.append((previous, step, key))
        key = previous
    for index, (before, step, after) in enumerate(reversed(path), 1):
        triangulation, root = from_key(before)
        face = face_at(triangulation, step)
        result, retained = apply_move(triangulation, root, face, step.dimension)
        assert key_of(result, retained) == after
        print("path", index, "dimension", step.dimension, "cell", step.simplex,
              "slots", *step.slots, "rank", len(after) // 10,
              "key", hashlib.sha256(after).hexdigest(), flush=True)


def check_terminal(triangulation, root):
    assert triangulation.size() == 2
    assert len({root.adjacentGluing(i).permCode2() for i in SLOTS}) == 1
    other = root.adjacentSimplex(0)
    assert all(root.adjacentSimplex(i).index() == other.index() for i in SLOTS)
    print("terminal seam gluing", root.adjacentGluing(0), flush=True)


def search(start):
    pending = deque([start])
    parents = {start: None}
    discovered = Counter({len(start) // 10: 1})
    expanded = Counter()
    legal = Counter()
    minimum = start
    completed_expansions = 0
    halt = None
    while pending and completed_expansions < BOUND and halt is None:
        current = pending.popleft()
        triangulation, root = from_key(current)
        rank = len(current) // 10
        check_state(triangulation, root, rank)
        for dimension in DIMENSIONS:
            for face in triangulation.faces(dimension):
                if root.index() in support(face) or not triangulation.hasPachner(face):
                    continue
                legal[dimension] += 1
                result, retained = apply_move(triangulation, root, face, dimension)
                key = key_of(result, retained)
                if key in parents:
                    continue
                parents[key] = (current, describe(face, dimension))
                discovered[result.size()] += 1
                pending.append(key)
                if len(key) < len(minimum):
                    minimum = key
                    validate_key(result, retained, key)
                    print("new minimum", result.size(), "discovered", len(parents),
                          "complete expansions", completed_expansions, flush=True)
                if result.size() == 2:
                    check_terminal(result, retained)
                    halt = "two-cell witness"
                    break
            if halt is not None:
                break
        if halt is None:
            completed_expansions += 1
            expanded[rank] += 1
    if halt is None:
        halt = "state bound" if pending else "exhausted"
    print("halt", halt, "discovered", len(parents), "complete expansions",
          completed_expansions, "pending", len(pending),
          "partial expansion", int(halt == "two-cell witness"), flush=True)
    print("discovered per rank", sorted(discovered.items()), flush=True)
    print("expanded per rank", sorted(expanded.items()), flush=True)
    print("legal per face dimension", sorted(legal.items()), flush=True)
    print("minimum", len(minimum) // 10, flush=True)
    print_path(parents, minimum)


def main():
    if not __debug__:
        raise RuntimeError("Run the replay with Python assertions enabled.")
    triangulation, root = initial_state()
    key = key_of(triangulation, root)
    validate_key(triangulation, root, key)
    swapped, swapped_root = relabel(triangulation, root, regina.Perm5(0, 1))
    assert swapped.isoSig() == triangulation.isoSig()
    assert key_of(swapped, swapped_root) != key
    print("Regina", regina.versionString(), "start", triangulation.isoSig(),
          "root key", hashlib.sha256(key).hexdigest(), flush=True)
    search(key)


if __name__ == "__main__":
    main()
