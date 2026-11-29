#!/usr/bin/env python3
"""Reinsert the clean arc into the remote theta graph and test both outputs."""

from hashlib import sha256
import json

from e11_shortcut_determinants import WEX, dual_graph
from e45_two_switch_link import signed_pd
from e48_interval_sweep import fox_minor, sparse_determinant
from e48_region_replay import goeritz
from e52_remote_link import CORE, DEPARTING, build as long_diagram


def parallel_grid(hands, double):
    """Add a right blackboard parallel on each indicated oriented passage."""
    table = {}
    new_hands = {}
    for name, hand in hands.items():
        over = (0, 1) if (name, False) in double else (0,)
        under = (0, 1) if (name, True) in double else (0,)
        for i in over:
            table[(name, False), i] = [((name, i, j), False) for j in under[::hand]]
        for j in under:
            table[(name, True), j] = [((name, i, j), True) for i in over[::-hand]]
        for i in over:
            for j in under:
                new_hands[name, i, j] = hand
    return table, new_hands


def clean_passage(visit):
    """Is this E52 visit on the old longitudinal route to the arc-13 foot?"""
    name, under = visit
    place = name[0]
    if place == 'source':
        _, row, over_lane, under_lane = name
        a, b, _, d = WEX[row - 1]
        over = b if d == b % 32 + 1 else d
        return (under_lane == CORE and a < 13) if under else (over_lane == CORE and over < 13)
    if place in ('E28-high', 'E28-low'):
        return name[1] == CORE and under == (place == 'E28-high')
    return place in ('exterior-out', 'exterior-in') and name[1] == CORE and under


def theta_graph(short_sign):
    """Oriented paths from foot 1 to 13 (band, clean) and 13 to 1 (upper)."""
    word, original_hands = long_diagram(-short_sign)
    # The birth chart is entered just after reaching foot 13 on the long edge.
    cut = next(i for i, (name, _) in enumerate(word) if name[0] == 'birth')
    band, upper = word[:cut], word[cut:]
    original = [visit for visit in band if clean_passage(visit)]
    grid, hands = parallel_grid(original_hands, set(original))
    clean = [p for visit in original for p in grid[visit, 1]]
    upper = [p for visit in upper for p in grid[visit, 0]]
    expanded = []

    # I(0) lies just to the right of the old lower track (+.20), before
    # the departing edge (-.20). The mouth goes over I and the bridge under.
    mouth_out, mouth_in = ('clean-mouth-out',), ('clean-mouth-in',)
    bridge_out, bridge_in = ('clean-bridge-out',), ('clean-bridge-in',)
    hands[mouth_out], hands[mouth_in] = 1, -1
    clean[:0] = [(mouth_out, True), (mouth_in, True)]
    if short_sign:
        hands[bridge_out], hands[bridge_in] = -1, 1
        clean.extend(((bridge_out, False), (bridge_in, False)))
    for visit in band:
        name, under = visit
        if name == ('mouth-out', DEPARTING) and not under:
            expanded.append((mouth_out, False))
        if name == ('bridge-out', DEPARTING) and under:
            expanded.append((bridge_out, True))
        expanded.extend(grid[visit, 0])
        if name == ('mouth-in', DEPARTING) and not under:
            expanded.append((mouth_in, False))
        if name == ('bridge-in', DEPARTING) and under:
            expanded.append((bridge_in, True))
    assert len(clean) + len(upper) + len(expanded) == 2 * len(hands)
    return expanded, clean, upper, hands


def linking(components, hands):
    short, long = ({name for name, _ in word} for word in components)
    twice = sum(hands[name] for name in short & long)
    assert twice % 2 == 0
    return twice // 2


def build(short_sign, *, zero=True):
    band, clean, upper, theta_hands = theta_graph(short_sign)
    grid, hands = parallel_grid(theta_hands, set(band))
    clean = [p for visit in clean for p in grid[visit, 0]]
    upper = [p for visit in upper for p in grid[visit, 0]]
    # The near edge is the right push as the lower track is read 1 -> 13.
    # Reverse just that copy for the boundary orientation of the short output.
    for name, i, j in hands:
        if i != j:
            hands[name, i, j] *= -1
    far = [p for visit in band for p in grid[visit, 0]]
    near = [p for visit in band for p in grid[visit, 1]]
    reference = linking((clean + near[::-1], far + upper), hands)
    if zero and reference:
        # Insert on an open regular segment of the common exterior stem.
        # A positive geometrical twist of parallel forward wires subtracts
        # one from mutual linking when the near wire is read in reverse.
        start = next(i for i, (name, _) in enumerate(band)
                     if isinstance(name[0], tuple) and name[0][0] == 'exterior-out')
        twist_hands = -1 if reference > 0 else 1
        for lane, wire in ((0, far), (1, near)):
            offset = sum(len(grid[visit, lane]) for visit in band[:start])
            inserts = []
            for index in range(2 * abs(reference)):
                name = ('exterior full twist', index)
                hands[name] = twist_hands
                under = bool((index + lane + (reference < 0)) % 2)
                inserts.append((name, under))
            wire[offset:offset] = inserts
    components = clean + near[::-1], far + upper
    assert linking(components, hands) == (0 if zero else reference)
    return components, hands, reference


def report(short_sign):
    components, hands, reference = build(short_sign)
    pd = signed_pd(components, hands)
    dual_graph(pd)
    component_dets = []
    for word in components:
        passages = set(word)
        single = [visit for visit in word if (visit[0], not visit[1]) in passages]
        own = {name: hands[name] for name, _ in single}
        single_pd = signed_pd([single], own)
        dual_graph(single_pd)
        component_dets.append(sparse_determinant(fox_minor([single], own)))
    region_order = sparse_determinant([{i: entry for i, entry in enumerate(row) if entry}
                                      for row in goeritz(pd)])
    fox_order = sparse_determinant(fox_minor(components, hands))
    assert region_order == fox_order
    digest = sha256(json.dumps(pd, separators=(',', ':')).encode('ascii')).hexdigest()
    print(f'short sign {short_sign:+d}: reference lk {reference:+d}, zero lk 0, '
          f'crossings {len(pd)}, components {component_dets}, '
          f'branched order {region_order}, PD {digest}')
    return reference, len(pd), component_dets, region_order


if __name__ == '__main__':
    expected = {
        0: (-1, 304, [1, 1089], 240),
        -1: (-2, 506, [1, 379], 232),
        1: (-1, 508, [1, 2557], 232),
    }
    for sign, result in expected.items():
        assert report(sign) == result
