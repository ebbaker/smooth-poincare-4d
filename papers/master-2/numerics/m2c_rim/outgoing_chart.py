"""Build the M2C-E31 rotation by routing and cabling the two R26 whiskers."""

from collections import defaultdict, deque
from fractions import Fraction as F
from hashlib import sha256
import json
from pathlib import Path
import sys

from build_charts import E142, E144, E145, ESD, FORWARD, RETURN, marked_edges, retain

from e111_joint_replay import check_chart, pin, remove, rotate, words_from
from e123_both_dots import input_chart
from e132_portal_replay import canonical_chart, owner_linking, shift, signs_of
from e142_trefoil_gate import INPUT_DIGEST

BAND = "8a1701c59370eafb9a15e9c3dbafd1a808c344c4548dd504aaf85ccf96049590"
AXES = {1: (19, 2), 2: (29, 2), 3: (4, 2)}
OLD_BASINGS = ((17, 2), (10, 2))
STUBS = ((-4, 0), (-3, 0), (-2, 0), (-1, 0))
LANES = range(4)


def fraction(value):
    return (value.numerator, value.denominator)


def reduced(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == -letter:
            stack.pop()
        else:
            stack.append(letter)
    return tuple(stack)


def opposite(word):
    return tuple(rotate(visit, 2) for visit in reversed(word))


def boundary(mates):
    remaining = set(mates)
    faces = []
    while remaining:
        start = dart = min(remaining)
        face = []
        while dart in remaining:
            remaining.remove(dart)
            face.append(dart)
            twin = mates[dart]
            dart = twin if twin in STUBS else rotate(twin, -1)
        assert dart == start
        faces.append(tuple(face))
    return faces


def route(faces, face_of, mates, forbidden, source, target, launch=None):
    """Use the lexicographically first shortest old-dart dual path."""
    if launch is None:
        previous = {source: ()}
        queue = deque([source])
    else:
        previous = {}
        queue = deque()
        for dart in sorted(set(launch) - forbidden):
            neighbor = face_of[mates[dart]]
            if neighbor not in previous:
                previous[neighbor] = (dart,)
                queue.append(neighbor)
    while target not in previous:
        if not queue:
            raise ValueError(f"No high dual route from face {source} to face {target}")
        current = queue.popleft()
        for dart in sorted(faces[current]):
            if dart in forbidden:
                continue
            neighbor = face_of[mates[dart]]
            if neighbor not in previous:
                previous[neighbor] = previous[current] + (dart,)
                queue.append(neighbor)
    return previous[target]


def det(a, b):
    return a[0] * b[1] - a[1] * b[0]


def difference(a, b):
    return (a[0] - b[0], a[1] - b[1])


def between(first, second, count):
    return [first + (second - first) * F(i, count + 1) for i in range(1, count + 1)]


class Station:
    """One cap with its four solid-collar tracks on a parent rotation."""

    def __init__(self, words, subdivisions, protected, index, source, factors):
        self.words = words
        self.old_mates, _ = check_chart(words, signs_of(words))
        self.mates = self.old_mates.copy()
        self.outgoing = {rotate(d, 2) for w in words for d in w}
        self.source = source
        self.subdivisions = subdivisions
        self.protected = protected
        self.index = index
        self.factors = factors
        self.axis_events = defaultdict(list)
        self.steps = []
        self.pockets = []
        self.positions = {}
        self.footprint_count = defaultdict(int)
        self.next_label = max(signs_of(words)) + 1
        fs, fe, rs, re = source
        for stub, dart in zip(STUBS, (fs, re, rs, fe), strict=True):
            self.mates[stub] = dart
            self.mates[dart] = stub
        self.faces = boundary(self.mates)
        self.face_of = {dart: i for i, face in enumerate(self.faces) for dart in face}
        self.source_face = self.face_of[STUBS[0]]
        opened = shift(self.faces[self.source_face], STUBS[0])
        assert tuple(d for d in opened if d in STUBS) == STUBS

    def regular_piece(self, axis):
        # Different station windows leave the other cap and whisker boxes fixed.
        windows = ({1: (F(1, 4), F(1, 2)), 2: (F(1, 6), F(1, 4)),
                    3: (F(1, 3), F(5, 12))},
                   {1: (F(1, 2), F(3, 4)), 2: (F(1, 4), F(1, 3)),
                    3: (F(1, 2), F(2, 3))})
        low, high = windows[self.index][axis]
        root = AXES[axis]
        points = self.subdivisions[root]
        available = []
        for (a, start), (b, _) in zip(points, points[1:]):
            left = max(low, a)
            right = min(high, b)
            if left < right:
                available.append((right - left, left, start, right))
        _, left, start, right = max(available)
        expected = len([a for a in self.factors["whisker"] if abs(a) == axis])
        expected += int(abs(self.factors["meridian"]) == axis)
        boxes = between(left, right, 2 * expected)
        return start, tuple(zip(boxes[::2], boxes[1::2], strict=True))

    def add_port(self, from_dart, under, locations=None, lanes=LANES):
        """Cross once from a specified face, keeping the four guide lanes ordered."""
        edge = self.edge(from_dart)
        from_positive = edge == from_dart
        lanes = tuple(lanes)
        old_slot = 1 if under else 0
        guide_slot = (old_slot + (-1 if from_positive else 1)) % 4
        new = []
        for lane in lanes:
            label = self.next_label
            self.next_label += 1
            new.append((lane, (label, guide_slot)))
        visits = dict(new)
        events = [(lane, (visits[lane][0], old_slot)) for lane in
                  (lanes if from_positive else reversed(lanes))]
        group = {"events": events, "locations": locations, "type": "portal" if locations is None else "gate"}
        self.axis_events[edge].append(group)
        return visits

    def edge(self, dart):
        return dart if dart in self.outgoing else self.mates[dart]

    def gates(self):
        forbidden = {d for d in self.mates if d in STUBS or self.mates[d] in STUBS}
        origins = {start: original for original, points in self.subdivisions.items()
                   for _, start in points[:-1]}
        for d in self.mates:
            if d not in forbidden:
                old = origins.get(self.edge(d))
                if old in self.protected and old not in (FORWARD[0], RETURN[0]):
                    forbidden.add(d)

        opened = shift(self.faces[self.source_face], STUBS[0])
        launch = opened[opened.index(STUBS[-1]) + 1:]
        current = self.source_face
        start = {lane: STUBS[3 - lane] for lane in LANES}
        route_data = []
        for i, letter in enumerate((*self.factors["whisker"], self.factors["meridian"])):
            last = i == len(self.factors["whisker"])
            axis = abs(letter)
            edge, boxes = self.regular_piece(axis)
            left, right = boxes[self.footprint_count[axis]]
            self.footprint_count[axis] += 1
            # Boundaries use the old positive dart on the left-hand access side.
            access = edge
            access_face = self.face_of[access]
            travel = route(self.faces, self.face_of, self.mates, forbidden, current, access_face,
                           launch if i == 0 and not (current == access_face and access in launch) else None)
            for portal in travel:
                visits = self.add_port(portal, False)
                self.steps.append((current, start, visits, "high"))
                current = self.face_of[self.mates[portal]]
                start = visits
            assert current == access_face
            other = self.mates[access]
            across_face = self.face_of[other]
            assert current != across_face
            low, high = between(left, right, 2)
            if last:
                # Forward uses lane 3 out at the high mouth and lane 0 back
                # at the low mouth. These signs follow the E142 slot rule.
                low_under = letter > 0
                first = self.add_port(access, low_under, (left, low), (0, 1))
                second = self.add_port(access, not low_under, (high, right), (2, 3))
                ends = first | second
                self.steps.append((current, start, ends, "high"))
                self.pockets.append((across_face, ((ends[3], ends[0]), (ends[1], ends[2]))))
                self.cap = ends
                status = [(ends[k][0], k) for k in LANES]
            else:
                first = self.add_port(access, letter < 0, (left, low))
                second = self.add_port(other, letter > 0, (high, right))
                self.steps.append((current, start, first, "high"))
                self.steps.append((across_face, first, second, "gate pocket"))
                start = second
                status = [list(first.values()), list(second.values())]
            route_data.append({"letter": letter, "portal_darts": travel, "axis_parent_dart": edge,
                               "access_face": current, "gate_box": [fraction(left), fraction(right)],
                               "gate_crossings": status})
        return route_data

    def fill_axis_positions(self):
        origins = {start: (root, a, next_point[0])
                   for root, points in self.subdivisions.items()
                   for (a, start), next_point in zip(points, points[1:])}
        for edge, groups in self.axis_events.items():
            root, lo, hi = origins.get(edge, (None, F(0), F(1)))
            fixed = [group for group in groups if group["locations"] is not None]
            loose = [group for group in groups if group["locations"] is None]
            assert not (fixed and loose)
            if fixed:
                groups.sort(key=lambda group: group["locations"])
            flat = []
            for group in groups:
                locations = group["locations"]
                if locations is None:
                    flat.extend(dart for _, dart in group["events"])
                else:
                    for where, (_, dart) in zip(between(*locations, len(group["events"])),
                                                 group["events"], strict=True):
                        assert lo < where < hi
                        self.positions[dart] = (root, where)
            for where, dart in zip(between(lo, hi, len(flat)), flat, strict=True):
                self.positions[dart] = (root, where)

    def face_points(self):
        result = []
        for face in self.faces:
            points = []
            for dart in face:
                if dart in STUBS:
                    points.append(dart)
                elif self.mates[dart] not in STUBS:
                    edge = self.edge(dart)
                    visits = [visit for group in self.axis_events[edge] for _, visit in group["events"]]
                    visits = sorted(visits, key=lambda d: self.positions[d][1])
                    points.extend((label, 0) for label, _ in
                                  (visits if edge == dart else reversed(visits)))
            result.append(points)
        return result

    def chord_crossings(self):
        """Expand high guide chords and their narrow collars in convex face disks."""
        pieces = defaultdict(list)
        result = defaultdict(list)
        reference = lambda v: (v[0], 0)
        for step, (face, first, second, kind) in enumerate(self.steps):
            for lane in LANES:
                pieces[face].append((step, lane, reference(first[lane]), reference(second[lane]), kind))
        for face, pocket in self.pockets:
            for a, b in pocket:
                pieces[face].append((len(self.steps), -1, reference(a), reference(b), "cap pocket"))

        projections = []
        for face, keys in enumerate(self.face_points()):
            if not pieces[face]:
                continue
            assert len(keys) == len(set(keys))
            for attempt in range(1, 24):
                # Fixed perturbations preserve the CCW endpoint order. Reject triples.
                t = [F(i) + F(((i + 2) ** (attempt + 2)) % 97, 199)
                     for i in range(len(keys))]
                points = {key: (x, x * x) for key, x in zip(keys, t, strict=True)}
                found = self.face_crossings(pieces[face], points)
                if found is not None:
                    break
            else:
                raise ValueError(f"No generic rational chord chart on face {face}")
            projections.append({"face": face, "boundary_slots": keys,
                                "parabola_parameters": [fraction(x) for x in t],
                                "chords": pieces[face], "face_darts": self.faces[face]})
            for (s, lane, p), (j, other_lane, q), handedness in found:
                assert s < j
                label = self.next_label
                self.next_label += 1
                result[s, lane].append((p, (label, 0)))
                result[j, other_lane].append((q, (label, (0 + handedness) % 4)))
        return result, projections

    @staticmethod
    def face_crossings(chords, points):
        hits = defaultdict(set)
        found = []
        for i, (a, lane, x, y, kind) in enumerate(chords):
            p = points[x]
            r = difference(points[y], p)
            for j in range(i + 1, len(chords)):
                b, other_lane, u, v, second_kind = chords[j]
                q = points[u]
                s = difference(points[v], q)
                d = det(r, s)
                if not d:
                    continue
                offset = difference(q, p)
                t, w = det(offset, s) / d, det(offset, r) / d
                if not (0 < t < 1 and 0 < w < 1):
                    continue
                assert kind == second_kind == "high" and a != b, (a, lane, x, y, kind, b, other_lane, u, v, second_kind)
                if t in hits[i] or w in hits[j]:
                    return None
                hits[i].add(t)
                hits[j].add(w)
                assert a < b
                found.append(((a, lane, t), (b, other_lane, w), 1 if d > 0 else -1))
        return found

    def material(self, new_rails):
        fs, _, rs, _ = self.source
        sources = dict(zip((fs, rs), new_rails, strict=True))
        insertions = defaultdict(list)
        for edge, groups in self.axis_events.items():
            flattened = [d for g in groups for _, d in g["events"]]
            insertions[edge].extend(sorted(flattened, key=lambda d: self.positions[d][1]))
        insertions.update(sources)
        for root, points in self.subdivisions.items():
            new = []
            for (a, start), (b, _) in zip(points, points[1:]):
                new.append((a, start))
                visits = insertions.get(start, [])
                if start in sources:
                    params = between(a, b, len(visits))
                else:
                    params = [self.positions[visit][1] for visit in visits]
                new.extend((where, rotate(visit, 2)) for where, visit in zip(params, visits, strict=True))
            new.append(points[-1])
            self.subdivisions[root] = new
        words = tuple(tuple(visit for old in word
                            for visit in (old, *insertions[rotate(old, 2)]))
                      for word in self.words)
        return words

    def build(self):
        paths = self.gates()
        self.fill_axis_positions()
        crossing_chords, projections = self.chord_crossings()
        walks = {lane: [] for lane in LANES}
        for s, (_, _, second, _) in enumerate(self.steps):
            for lane in LANES:
                walks[lane].extend(d for _, d in sorted(crossing_chords[s, lane]))
                walks[lane].append(second[lane])
        forward = tuple(walks[3]) + opposite(walks[0])
        reverse = tuple(walks[1]) + opposite(walks[2])
        child = self.material((forward, reverse))
        signs = signs_of(child)
        check_chart(child, signs)
        for lane in LANES:
            word = []
            for r in paths[:-1]:
                first, second = r["gate_crossings"]
                under, = [d for d in (*first, *second) if d in walks[lane] and d[1] % 2 == 0]
                # Reference orientation is outward on every lane even on the
                # two physically reversed lanes.
                orientation = 1 if lane in (1, 3) else -1
                word.append(orientation * signs[under[0]] * abs(r["letter"]))
            assert tuple(word) == tuple(self.factors["whisker"])
        out_cap, in_cap = self.cap[3], self.cap[0]
        under, = [d for d in (out_cap, in_cap) if d[1] % 2 == 0]
        assert signs[under[0]] == (1 if self.factors["meridian"] > 0 else -1)
        return child, {"source_darts": self.source, "opened_face": self.faces[self.source_face],
                       "whisker": self.factors["whisker"], "cap_letter": self.factors["meridian"],
                       "walks": [walks[k] for k in LANES], "rails": [forward, reverse],
                       "gate_paths": paths, "projection_faces": projections,
                       "source_order_along_forward": self.index + 1,
                       "high_over_parent": True,
                       "high_chord_height_order": "larger step is above smaller step",
                       "width_lane_order": [3, 2, 1, 0],
                       "station_crossings": len(signs) - len(signs_of(self.words))}


def edge_subdivisions(source_mates, child_mates, subdiv):
    result = []
    for old_out, points in sorted(subdiv.items()):
        out_darts = [dart for _, dart in points[:-1]]
        in_darts = [rotate(dart, 2) for _, dart in points[1:-1]] + [points[-1][1]]
        assert all(child_mates[x] == y for x, y in zip(out_darts, in_darts, strict=True))
        if len(points) > 2:
            result.append({"old_edge": [old_out, source_mates[old_out]], "segments":
                           [[fraction(a[0]), fraction(b[0]), [x, y]]
                            for a, b, x, y in zip(points, points[1:], out_darts, in_darts)]})
    return result


def attach_marks(marked, source_mates, child_mates, subdiv):
    result = {}
    for name, row in marked["marked_material"].items():
        if "raw_edge" not in row:
            result[name] = row
            continue
        a, b = map(tuple, row["raw_edge"])
        t = F(*row["parameter"])
        if a not in subdiv:
            a, b = b, a
            t = 1 - t
        assert source_mates[a] == b
        points = subdiv[a]
        i, = [i for i, ((lo, _), (hi, _)) in enumerate(zip(points, points[1:])) if lo < t < hi]
        lo, start = points[i]
        hi, end = points[i + 1]
        end = rotate(end, 2) if i + 1 < len(points) - 1 else end
        assert child_mates[start] == end
        result[name] = {**row, "outgoing_edge": [start, end], "outgoing_parameter": fraction((t - lo) / (hi - lo))}
    return result



def framed_inverse(words, original_signs, marked):
    """Cut the complete band and match the physical E139 lower parallel."""
    original = tuple(map(tuple, marked["original_slide_foot"]))
    parallel = tuple(map(tuple, marked["auxiliary_parallel_cut"]))
    slide = shift(words[3], original[1])
    forward_start = slide.index(rotate(original[0], 2)) + 1
    parallel_start = slide.index(parallel[1])
    return_start = slide.index(rotate(parallel[0], 2)) + 1
    assert 0 < forward_start < parallel_start < return_start < len(slide)
    band_labels = {label for label, _ in slide[forward_start:parallel_start] + slide[return_start:]}
    assert band_labels == (signs_of(words).keys() - original_signs.keys()) | {146, 147, 148, 149}
    detached = (*words[:3], slide[:forward_start], *words[4:], slide[parallel_start:return_start])
    detached = remove(detached, band_labels)
    detached_mates, _ = check_chart(detached, signs_of(detached))
    assert detached_mates[original[0]] == original[1]
    assert detached_mates[parallel[0]] == parallel[1]

    raw, raw_signs = input_chart()
    raw_words = words_from(raw.values())
    raw_mates, _ = check_chart(raw_words, raw_signs)
    lower_foot = tuple(map(tuple, marked["stationary_lower_foot"]))
    assert raw_mates[lower_foot[0]] == lower_foot[1]
    e139 = pin(ESD / "e139_survivor_replay.json", INPUT_DIGEST)
    copies = {int(label): copy for label, copy in e139["full_lower_copy_map"].items()}
    lower = shift(raw_words[5], lower_foot[1])
    assert detached[-1] == tuple((copies[label], slot) for label, slot in lower)
    restored = remove(detached[:-1], set(copies.values()))
    assert tuple(shift(w, old[0]) for w, old in zip(restored, raw_words, strict=True)) == raw_words
    assert signs_of(restored) == raw_signs
    assert owner_linking(raw_words, raw_signs)[0][3][5] == 0
    check_chart(restored, raw_signs)
    return {"raw_trefoil_reclosure": original, "parallel_reclosure": parallel,
            "stationary_lower_foot": lower_foot, "removed_band_labels": sorted(band_labels),
            "removed_parallel_labels": sorted(copies.values()), "restored_raw_crossings": len(raw_signs)}


def deleted_pair_control(old):
    pair = pin(ESD / "e145_positive_pair.json", E145)
    old_pair = retain(old, (1, 3))
    chart = canonical_chart(old_pair, signs_of(old_pair))
    assert json.loads(json.dumps(chart)) == pair["initial"]
    return {"pair_crossings": len(chart["crossing_labels"]),
            "comparison": "Exact E145 initial chart after the two normal-product retractions",
            "retraction_order": [2, 1], "retained_slots_during_retraction": [1, 3, 4, 5],
            "old_foot_collar_retractions": "Keep width and endpoint collars fixed",
            "e145_initial_chart_sha256": sha256(json.dumps(chart, separators=(",", ":")).encode()).hexdigest()}

def main():
    e142 = pin(ESD / "e142_trefoil_gate.json", E142)
    marked = pin(ESD / "e144_marked_gate.json", E144)
    band = pin(Path(__file__).with_name("exact_band.json"), BAND)
    parent, = [turn["full_chart"] for turn in e142["turns"] if turn["core_turn"] == 1]
    old = words_from(parent["component_entries_by_live_slot"])
    old_signs = signs_of(old)
    old_mates, _ = check_chart(old, old_signs)
    outgoing = {rotate(d, 2) for w in old for d in w}
    protected = set(AXES.values()) | set(OLD_BASINGS)
    protected.update(a if a in outgoing else b for a, b in marked_edges(marked))
    protected.update({FORWARD[0], RETURN[0]})
    subdiv = {start: [(F(0), start), (F(1), old_mates[start])] for start in outgoing}
    words = old
    stations = []
    for i, factor in enumerate(band["optimal"]["factors"]):
        forward_points = subdiv[FORWARD[0]]
        return_points = subdiv[RETURN[0]]
        if i == 0:
            source = (*FORWARD, *RETURN)
        else:
            source = (forward_points[-2][1], FORWARD[1],
                      RETURN[0], rotate(return_points[1][1], 2))
        station = Station(words, subdiv, protected, i, source, factor)
        words, receipt = station.build()
        stations.append(receipt)

    signs = signs_of(words)
    mates, faces = check_chart(words, signs)
    assert all(signs[c] == old_signs[c] for c in old_signs)
    assert remove(words, signs.keys() - old_signs.keys()) == old
    linking, writhe = owner_linking(words, signs)
    assert (linking, writhe) == owner_linking(old, old_signs)
    assert len(words) == 6
    assert all(mates[dart] == old_mates[dart] for dart in OLD_BASINGS)
    chart = canonical_chart(words, signs)
    digest = sha256(json.dumps(chart, separators=(",", ":")).encode()).hexdigest()
    forward_word = [letter for row in stations for letter in
                    (*row["whisker"], row["cap_letter"], *[-a for a in reversed(row["whisker"])])]
    assert reduced(forward_word) == tuple(band["adjusted_basing"])
    marks = attach_marks(marked, old_mates, mates, subdiv)
    receipts = dict(task="M2C-E31", e142_sha256=E142, e144_sha256=E144,
                    e145_sha256=E145, exact_band_sha256=BAND,
                    ordered_components=e142["ordered_components"], full_chart_sha256=digest,
                    full_chart=chart, crossing_count=len(signs), face_count=len(faces),
                    original_crossing_count=len(old_signs), stations=stations, linking=linking,
                    self_writhe=writhe, framed_attachings={"slide": 3, "gamma_u": 0, "gamma_l": 0},
                    marked_material=marks, edge_subdivisions=edge_subdivisions(old_mates, mates, subdiv),
                    original_rail_edges=[FORWARD, RETURN], start_U1_just_after=(17, 0),
                    positive_K_meridian_just_after=(10, 0), forward_whisker_and_cap_word=forward_word,
                    framed_inverse=framed_inverse(words, old_signs, marked),
                    deleted_pair_control=deleted_pair_control(old),
                    reduced_two_detour_word=reduced(forward_word))
    print(json.dumps(receipts, separators=(",", ":")))


if __name__ == "__main__":
    main()
