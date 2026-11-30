"""Independent signed replay of the frozen row-1 move 3. Standard library only."""

from collections import defaultdict, deque
from dataclasses import dataclass
from fractions import Fraction
from functools import cmp_to_key
from itertools import combinations, pairwise
from pathlib import Path
import hashlib
import json

BASE = Path(__file__).resolve().parent.parent
PINS = ('row1_joint_band/receipt.json', 'row1_joint_band_check/receipt.json', 'row1_movie/stage_1.json')


def rotate(dart, amount):
    return dart[0], (dart[1] + amount) % 4


def cycles(sequence):
    values = tuple(sequence)
    return values[1:] + values[:1]


def cyclic_equal(first, second):
    if len(first) != len(second):
        return False
    if not first:
        return True
    return any(first == second[i:] + second[:i] for i, _ in enumerate(second))


def orbits(permutation):
    unseen = set(permutation)
    result = []
    while unseen:
        start = cursor = min(unseen)
        orbit = []
        while cursor in unseen:
            unseen.remove(cursor)
            orbit.append(cursor)
            cursor = permutation[cursor]
        assert cursor == start
        result.append(tuple(orbit))
    return result


@dataclass
class Diagram:
    mate: dict
    signs: dict
    words: tuple

    @classmethod
    def read(cls, record):
        labels = record.get('crossing_labels', record.get('labels'))
        signs = record.get('crossing_signs', record.get('signs'))
        lists = record.get('component_entries_by_live_slot', record.get('component_darts'))
        incident = defaultdict(list)
        for lab, row in zip(labels, record['pd'], strict=True):
            for slot, edge in enumerate(row):
                incident[edge].append((lab, slot))
        return cls.from_edges(incident.values(), dict(zip(labels, signs, strict=True)), lists)

    @classmethod
    def from_edges(cls, edges, signs, lists):
        mate = {}
        for a, b in edges:
            assert a not in mate and b not in mate and a != b
            mate[a] = b
            mate[b] = a
        words = tuple(tuple(map(tuple, word)) for word in lists)
        assert set(mate) == {(c, i) for c in signs for i in range(4)}
        assert set(mate) == set(mate.values())
        diagram = cls(mate, signs, words)
        diagram.check_arrows()
        return diagram

    def slots(self):
        return {d: i for i, word in enumerate(self.words)
                for e in word for d in (e, rotate(e, 2))}

    def inwards(self):
        return {e for word in self.words for e in word}

    def check_arrows(self):
        directed = [e for word in self.words for e in word]
        assert len(set(directed)) == len(directed) == len(self.mate) // 2
        assert set(directed).isdisjoint({rotate(e, 2) for e in directed})
        for word in self.words:
            for entry, successor in zip(word, cycles(word)):
                assert self.mate[rotate(entry, 2)] == successor
        for c, s in self.signs.items():
            under, = [i for i in (0, 2) if (c, i) in directed]
            over, = [i for i in (1, 3) if (c, i) in directed]
            assert s == (1 if (over - under) % 4 == 3 else -1), (c, s, over, under)

    def faces(self, turn):
        return orbits({dart: rotate(adjacent, turn) for dart, adjacent in self.mate.items()})

    def walk(self, start, retained):
        walk = []
        while True:
            assert start not in walk
            walk.append(start)
            arrive = self.mate[start]
            if arrive[0] in retained:
                return tuple(walk), arrive
            start = rotate(arrive, 2)

    def project(self, slot_limit):
        words = self.words[:slot_limit]
        retained = {d[0] for w in words for d in w}
        slots = self.slots()
        pure = {c for c in retained if all(slots[(c, s)] < slot_limit for s in range(4))}
        walks = {dart: self.walk(dart, pure) for dart in self.mate if dart[0] in pure}
        signs = {c: self.signs[c] for c in pure}
        edges = ((dart, v) for dart, (_, v) in walks.items() if dart < v)
        return Diagram.from_edges(edges, signs, [tuple(e for e in w if e[0] in pure) for w in words]), walks

    def match(self, target):
        if len(self.mate) != len(target.mate) or len(self.words) != len(target.words):
            return []
        root = min(self.mate)
        matches = []
        for cand in target.mate:
            if root[1] % 2 != cand[1] % 2:
                continue
            chart = {}
            used = set()
            frontier = [(root, cand)]
            while frontier:
                first, second = frontier.pop()
                if first in chart:
                    if chart[first] != second:
                        break
                    continue
                if second in used or first[1] % 2 != second[1] % 2 or self.signs[first[0]] != target.signs[second[0]]:
                    break
                chart[first] = second
                used.add(second)
                frontier.extend(((self.mate[first], target.mate[second]),
                                 (rotate(first, 1), rotate(second, 1))))
            else:
                if len(chart) != len(self.mate):
                    continue
                if not all(cyclic_equal(tuple(chart[d] for d in a), b)
                           for a, b in zip(self.words, target.words, strict=True)):
                    continue
                matches.append(chart)
        return matches

    def rebuild(self, words, signs=None):
        if signs is None:
            signs = self.signs
        edges = [(rotate(a, 2), b) for w in words for a,b in zip(w, cycles(w))]
        return Diagram.from_edges(edges, signs, words)

    def triangle(self, side_darts, turn):
        assert len(set(d[0] for d in side_darts)) == 3
        assert any(set(side_darts) == set(face) for face in self.faces(turn))
        incoming = self.inwards()
        swaps = {}
        height_ranks = []
        for a in side_darts:
            b = self.mate[a]
            enter, exit = (rotate(a, 2), b) if b in incoming else (rotate(b, 2), a)
            assert enter in incoming and exit in incoming
            assert self.mate[rotate(enter, 2)] == exit
            swaps[enter] = exit
            swaps[exit] = enter
            height_ranks.append(a[1] % 2 + b[1] % 2)
        assert sorted(height_ranks) == [0, 1, 2]
        return self.rebuild([tuple(swaps.get(d, d) for d in w) for w in self.words])


def find_core_arcs(joint, subdivisions, turn):
    f = joint.faces(turn)
    lookup = {d: i for i, face in enumerate(f) for d in face}
    boundary = {d for side in subdivisions for d in side}
    assert len(boundary) == 9
    assert boundary.isdisjoint({joint.mate[d] for d in boundary})
    blocked = boundary | {joint.mate[d] for d in boundary}
    interior = {lookup[min(boundary)]}
    pending = deque(interior)
    while pending:
        for edge in f[pending.popleft()]:
            if edge not in blocked:
                neighbor = lookup[joint.mate[edge]]
                if neighbor not in interior:
                    interior.add(neighbor)
                    pending.append(neighbor)
    assert all(lookup[d] in interior and lookup[joint.mate[d]] not in interior for d in boundary)
    vertices = {d[0] for i in interior for d in f[i]}
    boundary_vertices = {d[0] for d in boundary}
    assert len(boundary_vertices) == 9
    interior_edges = {d: joint.mate[d] for d in joint.mate
                      if lookup[d] in interior and lookup[joint.mate[d]] in interior}
    return f, interior, interior_edges


def endpoint_map(chart):
    return {dart[0]: image[0] for dart, image in chart.items() if dart[1] == 0}


def check_input(a, b, stage):
    current = Diagram.read(a['first_blocked']['current_joint'])
    alternate = Diagram.read(b['first_two_interstage_moves']['twice_moved_link'])
    pure_before = Diagram.read(stage['search']['moves'][1]['diagram'])
    pure_after = Diagram.read(stage['search']['moves'][2]['diagram'])
    charts = current.match(alternate)
    assert len(charts) == 1 and all(d == e for d, e in charts[0].items())
    reduced, walks = current.project(2)
    forward = pure_before.match(reduced)
    assert len(forward) == 1
    pure_triangle = tuple(map(tuple, stage['search']['moves'][2]['move'][1]))
    possible_turns = [t for t in (-1, 1)
                      if any(set(pure_triangle) == set(face) for face in pure_before.faces(t))]
    turn, = possible_turns
    triangle = tuple(forward[0][d] for d in pure_triangle)
    source_sides = [walks[d] for d in triangle]
    subdivs = [d for d, _ in source_sides]
    assert list(map(len, subdivs)) == [3, 4, 2]
    for i, (d, arrive) in enumerate(source_sides):
        assert rotate(arrive, turn) == triangle[(i - 1) % 3]
    source_rank = [d[0][1] % 2 + arrive[1] % 2 for d, arrive in source_sides]
    assert sorted(source_rank) == [0, 1, 2]
    faces, interior, interior_edges = find_core_arcs(current, subdivs, turn)
    pure_candidate = reduced.triangle(triangle, turn)
    candidate_chart, = pure_candidate.match(pure_after)
    pure_replay = pure_before.triangle(pure_triangle, turn)
    literal_chart, = pure_replay.match(pure_after)
    assert all(d == e for d, e in literal_chart.items())
    data = {
        'source_chart_unique_and_identity_across_both_receipts': True,
        'source_component_visit_counts': list(map(len, current.words)),
        'face_turn': turn,
        'joint_face_count': len(faces),
        'pure_face_count': len(pure_before.faces(turn)),
        'source_sides': [{
            'boundary_darts': d,
            'arrive': arrive,
            'pure_side_rank_bottom_to_top': source_rank[i],
            'external_halves': (rotate(d[0], 2), rotate(arrive, 2)),
            'boundary_dart_is_inward': [x in current.inwards() for x in d],
            'mixed_crossings_and_arrows': [{
                'crossing': c,
                'crossing_sign': current.signs[c],
                'spectator_is_over': any(current.slots()[(c, s)] == 2 for s in (1, 3)),
                'inward_darts': sorted(e for e in current.inwards() if e[0] == c),
            } for c, _ in d[1:]],
        } for i, (d, arrive) in enumerate(source_sides)],
        'interior_crossing': 21,
        'interior_faces': [faces[i] for i in sorted(interior)],
        'interior_core_arcs_oriented': [(d, e) for d, e in sorted(interior_edges.items()) if e in current.inwards()],
        'pure_start_to_joint': [(c, *forward[0][(c, 0)]) for c in sorted(pure_before.signs)],
        'joint_pure_RIII_to_archived_endpoint': [(c, *candidate_chart[(c, 0)]) for c in sorted(reduced.signs)],
        'literal_RIII_to_archived_endpoint_uses_identity_chart': True,
        'core_self_signs': [(c, s) for c, s in current.signs.items()
                            if all(current.slots()[(c, i)] == 2 for i in range(4))],
    }
    return current, endpoint_map(forward[0]), data


def sub(a, b):
    return tuple(x-y for x,y in zip(a,b))


def cross(a, b):
    return a[0]*b[1] - a[1]*b[0]


def point_plus(a, t, v):
    return tuple(x+t*y for x,y in zip(a,v))


def intersection(a, b, c, d):
    u, v, gap = sub(b,a), sub(d,c), sub(c,a)
    det = cross(u,v)
    if not det:
        assert cross(gap,u) or cross(gap,v)
        return None
    t, w = Fraction(cross(gap,v),det), Fraction(cross(gap,u),det)
    if 0 <= t <= 1 and 0 <= w <= 1:
        assert 0 < t < 1 and 0 < w < 1
        return point_plus(a,t,u), (u,v)
    return None


def ray_cmp(a, b):
    def half(v):
        x,y = v
        return y < 0 or y == 0 and x < 0
    ah, bh = half(a[0]), half(b[0])
    if ah != bh:
        return 1 if ah else -1
    det = cross(a[0],b[0])
    assert det
    return -1 if det > 0 else 1


def boundary_coordinate(point):
    x,y = point
    if y == -8:
        return x + 10
    if x == 10:
        return 20 + y + 8
    if y == 8:
        return 36 + 10 - x
    assert x == -10
    return 56 + 8 - y


def height(s, p):
    x, _ = p
    if s == 'Q':
        return -3 if x <= 2 else 1 if x >= 4 else 2*(x-2)-3
    return {'L':-2,'R':0,'H':3,'P':1,'T':-1}[s]


def geometry(moved):
    fixed = {
        'L':[(-8,-8),(8,8)],
        'R':[(-8,8),(8,-8)],
        'P':[(-10,-1),(10,-1)],
        'Q':[(10,-4),(-10,-4)],
        'T':[(-2,-8),(Fraction(13,4),Fraction(-11,4)),(10,Fraction(-11,4))],
    }
    fixed['H'] = [(-10,-6),(-9,-6),(0,2),(9,-6),(10,-6)] if moved else [(-10,-6),(10,-6)]
    labels = {
        ('H','L'):[33], ('H','R'):[11], ('H','T'):[34],
        ('L','P'):[15], ('L','Q'):[23], ('L','R'):[14],
        ('P','R'):[18], ('Q','R'):[17], ('Q','T'):[21], ('R','T'):[5],
    }
    if moved:
        labels[('H','P')] = [40,41]
        labels[('H','Q')] = [39,42]
    hit = {}
    for s1, s2 in combinations(sorted(fixed),2):
        identified = []
        for a,b in pairwise(fixed[s1]):
            for c,d in pairwise(fixed[s2]):
                found = intersection(a,b,c,d)
                if found is not None:
                    identified.append(found)
        xlabels = labels.get((s1,s2), [])
        assert len(identified) == len(xlabels), (s1,s2,identified,xlabels)
        for lab, (p, (u,v)) in zip(xlabels, sorted(identified), strict=True):
            h1, h2 = height(s1,p), height(s2,p)
            assert h1 != h2
            rays = [(u,(s1,False,h1)), (tuple(-x for x in u),(s1,True,h1)),
                    (v,(s2,False,h2)), (tuple(-x for x in v),(s2,True,h2))]
            rays.sort(key=cmp_to_key(ray_cmp))
            hit[lab] = p, tuple(x[1] for x in rays)
    assert len(set(p for p, _ in hit.values())) == len(hit)
    order = {s: tuple(sorted((c for c, (_,rs) in hit.items() if any(r[0] == s for r in rs)),
                             key=lambda c: hit[c][0][0], reverse=s == 'Q'))
             for s in fixed}
    endpoint_order = [e for _, e in sorted((boundary_coordinate(p),(s,i))
                      for s, vertices in fixed.items() for i,p in enumerate((vertices[0],vertices[-1])))]
    return hit, order, endpoint_order


def local_diagram(current, hit, order, boundary, old_slots=None):
    entry_map = {}
    all_rays = {}
    signs = {}
    for c, (_, rays) in hit.items():
        heights = sorted(set(h for _, _, h in rays))
        canonical = next(i for i, (_, inside, h) in enumerate(rays) if inside and h == heights[0])
        canonical_rays = rays[canonical:] + rays[:canonical]
        if old_slots is not None and c in old_slots:
            old_rays = old_slots[c]
            offset, = (s for s, (strand, inward) in enumerate(old_rays)
                       if inward and strand == canonical_rays[0][0])
            assert offset % 2 == 0
        elif c in current.signs:
            offset, = (i for i in (0,2) if (c,i) in current.inwards())
        else:
            offset = 0
        signs[c] = 1 if canonical_rays[3][1] else -1
        all_rays[c] = [None]*4
        for i, (s, inward, _) in enumerate(canonical_rays):
            dart = c, (i+offset)%4
            entry_map[s,c,inward] = dart
            all_rays[c][dart[1]] = s,inward
    local_edges = []
    endpoint_darts = {}
    for s, crossings in order.items():
        endpoint_darts[s,0] = entry_map[s,crossings[0],True]
        endpoint_darts[s,1] = entry_map[s,crossings[-1],False]
        for c,d in pairwise(crossings):
            local_edges.append((entry_map[s,c,False],entry_map[s,d,True]))
    edges_by_dart = dict(local_edges)
    edges_by_dart.update((b,a) for a,b in local_edges)
    darts_to_end = {d: end for end,d in endpoint_darts.items()}
    tail_sequence = []
    start = x = endpoint_darts[boundary[0]]
    while True:
        if x in darts_to_end:
            tail_sequence.append(darts_to_end[x])
            x = rotate(x,-1)
        else:
            x = rotate(edges_by_dart[x],-1)
        if x == start:
            break
    assert tail_sequence == boundary[:1] + list(reversed(boundary[1:])), (tail_sequence,boundary)
    return local_edges, endpoint_darts, signs, all_rays


def oriented_after(old, local_old, local_new):
    old_edges, old_ends, old_signs, _ = local_old
    new_edges, new_ends, new_signs, new_rays = local_new
    assert all(old.mate[a] == b for a,b in old_edges)
    assert all(old.signs[c] == s for c,s in old_signs.items())
    assert all(old.mate[a][0] not in old_signs for a in old_ends.values())
    edges = [(a, b) for a, b in old.mate.items()
             if a < b and a[0] not in old_signs and b[0] not in old_signs]
    exterior_mates = {tag:old.mate[a] for tag,a in old_ends.items()}
    edges.extend((old.mate[a], new_ends[tag]) for tag,a in old_ends.items())
    edges.extend(new_edges)
    mate = {a:b for edge in edges for a,b in [edge,tuple(reversed(edge))]}
    signs = {c:s for c,s in old.signs.items() if c not in old_signs} | new_signs
    words = []
    for old_word in old.words:
        start = x = next(d for d in old_word if d[0] not in old_signs)
        word = []
        while not word or x != start:
            assert x not in word
            word.append(x)
            if x[0] in new_rays:
                assert new_rays[x[0]][x[1]][1]
            else:
                assert x in old_word
            x = mate[rotate(x,2)]
        words.append(word)
    return Diagram.from_edges(edges, signs, words), exterior_mates


def export(diagram):
    rows = {}
    edge_number = {e:i for i,e in enumerate(sorted({min(a,b) for a,b in diagram.mate.items()}))}
    for a,b in diagram.mate.items():
        rows.setdefault(a[0],[None]*4)[a[1]] = edge_number[min(a,b)]
    labels = sorted(rows)
    return {
        'pd':[rows[c] for c in labels],
        'crossing_labels':labels,
        'crossing_signs':[diagram.signs[c] for c in labels],
        'component_entries_by_live_slot':diagram.words,
        'isolated_unknots':0,
    }


def check_geometry(start, source_crossings, stage, proposed):
    start_hit, start_order, boundary = geometry(False)
    target_hit, target_order, target_boundary = geometry(True)
    assert boundary == target_boundary and len(boundary) == 12
    source = local_diagram(start, start_hit, start_order, boundary)
    target = local_diagram(start, target_hit, target_order, boundary, old_slots=source[3])
    result, exterior = oriented_after(start, source, target)
    assert all(inside == ((c,i) in start.inwards()) for c,r in source[3].items() for i,(_,inside) in enumerate(r))
    assert len(result.faces(-1)) == len(result.signs) + 2 == 43
    pure_end, _ = result.project(2)
    endpoint = Diagram.read(stage['search']['moves'][2]['diagram'])
    final_chart, = pure_end.match(endpoint)
    assert all(final_chart[(current, 0)] == (archived, 0)
               for archived, current in source_crossings.items())
    core = result.slots()
    self_crossings = [(c,s) for c,s in sorted(result.signs.items()) if core[c,0] == core[c,1] == 2]
    assert self_crossings == [(10,1),(16,1),(21,1)]
    result_record = export(result)
    report = {
        'source_orders': start_order, 'target_orders': target_order,
        'source_local_slots': source[3], 'target_local_slots': target[3],
        'source_crossing_coordinates': {c: tuple(map(str, p)) for c,(p,_) in start_hit.items()},
        'target_crossing_coordinates': {c: tuple(map(str, p)) for c,(p,_) in target_hit.items()},
        'source_local_signs': source[2], 'target_local_signs': target[2],
        'boundary_counterclockwise':[{'end': tag, 'source': source[1][tag], 'target': target[1][tag],
                                      'fixed_exterior_mate': exterior[tag]} for tag in boundary],
        'source_crossings':len(start.signs),
        'target_crossings':len(result.signs),
        'target_faces':len(result.faces(-1)),
        'target_source_independent_replay': result_record,
        'signed_target_pure_chart':[(c,*final_chart[(c,0)]) for c in sorted(pure_end.signs)],
        'core_self_signs': self_crossings,
    }
    exact, = result.match(Diagram.read(proposed))
    assert all(d == e for d, e in exact.items())
    report['proposal_matches_all_labels_slots_signs_and_arrows'] = True
    return report

def main():
    proposed_path = 'row1_move3_isotopy/receipt.json'
    files = (*PINS, proposed_path)
    raw = {file: (BASE / file).read_bytes() for file in files}
    first, second, stage, proposed = (json.loads(raw[file]) for file in files)
    diagram, source_chart, input_check = check_input(first, second, stage)
    geometry_check = check_geometry(diagram, source_chart, stage, proposed['joint_after_move3'])
    receipt = {
        'sha256': {file: hashlib.sha256(raw[file]).hexdigest() for file in files},
        'input_check': input_check,
        'explicit_lift_check': geometry_check,
    }
    print(json.dumps(receipt, indent=2))


if __name__ == '__main__':
    main()
