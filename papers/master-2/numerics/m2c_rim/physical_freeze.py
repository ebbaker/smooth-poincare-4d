"""Freeze terminal access to the physical lower copy, without link measurements."""

import argparse
from fractions import Fraction as F
from hashlib import sha256
import json

from outgoing_chart import (
    AXES, BAND, E142, E144, ESD, FORWARD, OLD_BASINGS, RETURN, Station,
    attach_marks, check_chart, edge_subdivisions, framed_inverse, marked_edges,
    owner_linking, pin, remove, rotate, signs_of, words_from,
)
from e132_portal_replay import canonical_chart
from projected_joint_freeze import FAMILY_HASH, HERE, KEYS, PARENT_HASH


COPY = ((145, 3), (142, 0))
HELD = ((139, 3), (138, 0))
WINDOWS = ((F(1, 4), F(3, 8)), (F(5, 8), F(3, 4)))
NAMES = ('U0', 'R')


def digest(value):
    return sha256(json.dumps(value, separators=(',', ':')).encode()).hexdigest()


class PhysicalStation(Station):
    def regular_piece(self, axis):
        if axis != 4:
            return super().regular_piece(axis)
        points = self.subdivisions[COPY[0]]
        left, right = WINDOWS[self.index]
        start, = [d for (lo, d), (hi, _) in zip(points, points[1:])
                  if lo < left < right < hi]
        return start, ((left, right),)


def selected_portals(station, boxes):
    labels = []
    for box in boxes:
        path = station['gate_paths'][box['whisker_letter'] - 1]
        step = box['portal'] - 1
        assert list(path['portal_darts'][step]) == box['parent_face_dart']
        first_label = path['gate_crossings'][0][0][0] - 4 * len(path['portal_darts']) + 4 * step
        labels.extend(range(first_label, first_label + 4))
    return labels


def convert(dart, switches):
    return rotate(dart, 1) if dart[0] in switches else dart


def outward_lows(stage, switches, signs, contacts):
    """Read parent meridians on lane 3, including the cap's return on lane 0."""
    rows = []
    paths = stage['gate_paths']
    lane_darts = [{d[0]: d for d in walk} for walk in stage['walks']]
    for index, path in enumerate(paths):
        mouths = path['gate_crossings']
        cap = index == len(paths) - 1
        first_label = min(d[0] for d in (mouths if cap else mouths[0]))
        portals = len(path['portal_darts'])
        first_portal = first_label - 4 * portals
        visits = [lane_darts[3][first_portal + 4 * step + 3] for step in range(portals)]
        if cap:
            visits.extend((lane_darts[3][mouths[3][0]], rotate(lane_darts[0][mouths[0][0]], 2)))
        else:
            visits.extend(lane_darts[3][mouth[3][0]] for mouth in mouths)
        for visit in visits:
            label = visit[0]
            if convert(visit, switches)[1] % 2 == 0:
                rows.append([label, signs[label], contacts[label]])
    return rows


def freeze(name, *, portal_keys=None, task='SP4-M2C B39'):
    source = pin(ESD / 'e142_trefoil_gate.json', E142)
    marked = pin(ESD / 'e144_marked_gate.json', E144)
    band = pin(HERE / 'exact_band.json', BAND)
    previous = pin(HERE / 'outgoing_chart.json', PARENT_HASH)
    family = pin(HERE / 'projected_lift_freeze.json', FAMILY_HASH)
    parent, = [r for r in source['turns'] if r['core_turn'] == 1]
    old = words_from(parent['full_chart']['component_entries_by_live_slot'])
    old_signs = signs_of(old)
    mates, _ = check_chart(old, old_signs)
    assert mates[COPY[0]] == COPY[1] and mates[HELD[0]] == HELD[1]
    subs = {rotate(d, 2): [(F(0), rotate(d, 2)), (F(1), mates[rotate(d, 2)])]
            for word in old for d in word}
    protected = set(AXES.values()) | set(OLD_BASINGS) | {FORWARD[0], RETURN[0], COPY[0]}
    protected.update(a if a in subs else b for a, b in marked_edges(marked))
    if portal_keys is None:
        portal_keys = KEYS[name]
    boxes = [b for b in family[name] if b['labels'][0] in portal_keys]
    assert tuple(b['labels'][0] for b in boxes) == tuple(portal_keys)
    words = old
    stages = []
    contacts = {}
    for i, original_factor in enumerate(band['optimal']['factors']):
        factor = original_factor.copy()
        if name == NAMES[i]:
            factor['whisker'] = [*factor['whisker'], 4]
        source_darts = (*FORWARD, *RETURN) if i == 0 else (
            subs[FORWARD[0]][-2][1], FORWARD[1], RETURN[0], rotate(subs[RETURN[0]][1][1], 2))
        station = PhysicalStation(words, subs, protected, i, source_darts, factor)
        words, stage = station.build()
        # The two smaller cap disks and their coordinates are fixed across this experiment.
        assert tuple(source_darts) == tuple(map(tuple, previous['stations'][i]['source_darts']))
        old_cap = previous['stations'][i]['gate_paths'][-1]
        cap = stage['gate_paths'][-1]
        assert cap['letter'] == old_cap['letter'] and digest(cap['gate_box']) == digest(old_cap['gate_box'])
        for parent_edge, groups in station.axis_events.items():
            for group in groups:
                for _, visit in group['events']:
                    root, t = station.positions[visit]
                    assert root in mates
                    contacts[visit[0]] = [[root, mates[root]], [t.numerator, t.denominator], parent_edge]
        stages.append(stage)

    tested = stages[NAMES.index(name)]
    old_low = selected_portals(tested, boxes)
    gate = tested['gate_paths'][-2]
    assert gate['letter'] == 4 and tuple(gate['axis_parent_dart']) == COPY[0]
    high, low = [[label for label, _ in mouth] for mouth in gate['gate_crossings']]
    baseline_mates, _ = check_chart(words, signs_of(words))
    subdivisions = edge_subdivisions(mates, baseline_mates, subs)
    for box, first in zip(boxes, old_low[::4], strict=True):
        assert all(digest(contacts[c][0]) == digest(box['E142_edge']) for c in range(first, first + 4))
    stages_digest = digest(stages)
    cases = {}
    for key, extra, winding in [('plus', [], 1), ('minus', high + low, -1), ('control', low, 0)]:
        switches = frozenset(old_low + extra)
        child = tuple(tuple(convert(d, switches) for d in w) for w in words)
        signs = signs_of(child)
        cm, faces = check_chart(child, signs)
        assert remove(child, signs.keys() - old_signs.keys()) == old
        assert owner_linking(child, signs) == owner_linking(old, old_signs)
        assert all(cm[d] == mates[d] for d in OLD_BASINGS)
        child_subs = {root: [(t, convert(d, switches)) for t, d in pts] for root, pts in subs.items()}
        marks = attach_marks(marked, mates, cm, child_subs)
        assert len(marks) == 21
        inv = framed_inverse(child, old_signs, marked)
        chart = canonical_chart(child, signs)
        all_lanes = [outward_lows(stage, switches, signs, contacts) for stage in stages]
        target_events = [(s, c) for c, s, _ in all_lanes[NAMES.index(name)] if c in high + low]
        assert sum(s for s, _ in target_events) == winding and len(target_events) == abs(winding)
        cases[key] = dict(full_chart=chart, full_chart_sha256=digest(chart), face_count=len(faces),
                          switches=sorted(switches), winding=winding, outward_low_visits=all_lanes,
                          marked_material=marks, inverse_sha256=digest(inv),
                          raw_crossings=inv['restored_raw_crossings'])
    # Store the geometric data once for the common projection. Slot rotations
    # prescribed in each case also transport every stored dart and both physical rails.
    return dict(task=task, projection=name, E142=E142, E144=E144,
                E31=PARENT_HASH, R35_family=FAMILY_HASH, exact_band=BAND,
                components=['U0','U1','R','K','upper','lower'], parallel=COPY, stationary=HELD,
                feet=[marked[k] for k in ('original_slide_foot','auxiliary_parallel_cut','stationary_lower_foot')],
                framings=[3,0,0], based_after=[[17,0],[10,0]], old_m_boxes=boxes,
                common_geometry_sha256=stages_digest, stations=stages,
                edge_subdivisions=subdivisions, cases=cases)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('projection', choices=('R','U0'))
    print(json.dumps(freeze(parser.parse_args().projection), separators=(',', ':')))
