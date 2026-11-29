#!/usr/bin/env python3
"""Exact long-output diagrams for the two E51 returning-edge placements."""

import json
from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
from itertools import combinations
from math import isqrt

from e11_shortcut_determinants import WEX, fox
from e37_region_determinants import dehn_determinant
from e45_two_switch_link import signed_pd


SOURCE_SHA256 = "f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348"
CORE, DEPARTING, RETURNING, OUTBOUND, INBOUND = "X", "D", "R", "O", "I"
DIRECTION = {CORE: 1, DEPARTING: -1, RETURNING: 1, OUTBOUND: -1, INBOUND: 1}
UPPER_LANES = (CORE, DEPARTING, RETURNING)

# Upper-foot chart, displayed in (s,u,v) with +v above the page. At the west
# sockets D and R have u=-20,-40. The two wires spiral around the top edge
# of Y, then rise to the two sides of the retained core foot at u=0.
# The east sockets join the two feet of the short missing interval of Y by
# flat disjoint arcs (no projected crossing). D is read backward.
UPPER_CHART = {
    RETURNING: [
        (-200, -40, 0), (-142, -40, 0), (-135, -66, 0), (-115, -76, 0),
        (-44, -76, 0), (-38, -73, 0), (-38, -70, 0), (-23, -79, -15),
        (-38, -100, 0), (-63, -81, 25), (-38, -50, 0), (-38, 0, 0),
    ],
    DEPARTING: [
        (-200, -20, 0), (-138, -20, 0), (-123, -59, 0), (-112, -72, 0),
        (-46, -72, 0), (-42, -71, 0), (-42, -70, 0), (-27, -79, -15),
        (-42, -100, 0), (-67, -81, 25), (-42, -50, 0), (-42, 0, 0),
    ],
    "Y": [(48, -80, 0), (-90, -80, 0), (-90, -135, 0),
          (90, -135, 0), (90, -80, 0), (52, -80, 0)],
}


def subtract(left, right):
    return tuple(a - b for a, b in zip(left, right))


def page_cross(left, right):
    return left[0] * right[1] - left[1] * right[0]


def upper_chart_visits(hands):
    """Intersect the rational projections and order visits along each wire."""
    segments = [
        (lane, index, start, subtract(end, start))
        for lane, vertices in UPPER_CHART.items()
        for index, (start, end) in enumerate(zip(vertices, vertices[1:]))
    ]
    visits = defaultdict(list)
    for left, right in combinations(segments, 2):
        a, i, start_a, tangent_a = left
        b, j, start_b, tangent_b = right
        projected_cross = page_cross(tangent_a, tangent_b)
        if not projected_cross or (a == b and abs(i - j) == 1):
            continue
        between = subtract(start_b, start_a)
        p = Fraction(page_cross(between, tangent_b), projected_cross)
        q = Fraction(page_cross(between, tangent_a), projected_cross)
        if not (0 <= p <= 1 and 0 <= q <= 1):
            continue
        assert 0 < p < 1 and 0 < q < 1
        height_a = start_a[2] + p * tangent_a[2]
        height_b = start_b[2] + q * tangent_b[2]
        assert height_a != height_b
        a_under = height_a < height_b
        crossing = ("birth", len(hands))
        hand = 1 if projected_cross > 0 else -1
        hand *= DIRECTION.get(a, 1) * DIRECTION.get(b, 1)
        hands[crossing] = -hand if a_under else hand
        visits[a].append((i + p, (crossing, a_under)))
        visits[b].append((j + q, (crossing, not a_under)))
    assert all(len({parameter for parameter, _ in v}) == len(v) for v in visits.values())
    assert sum(map(len, visits.values())) == 20
    return {lane: [visit for _, visit in sorted(v)] for lane, v in visits.items()}


def build(long_sign, *, keep_upper=True):
    """Return the signed visit word of C1. E51's short sign is -long_sign."""
    assert long_sign in (-1, 0, 1) and (keep_upper or long_sign == 0)
    base = UPPER_LANES if keep_upper else (CORE,)
    remote = (OUTBOUND, INBOUND) if long_sign else ()
    before = defaultdict(list)
    terminal = defaultdict(list)
    hands = {}

    def crossing(name, hand):
        assert name not in hands and hand in (-1, 1)
        hands[name] = hand
        return (name, False), (name, True)

    def lanes_at_crossing(arc):
        # The tilted E28 disk comes before the remote tip on arc 3.
        return base + (remote if 3 <= arc < 13 else ())

    # Cable the source crossings in the order given by right-displaced lanes.
    # In the under chart the old under tangent is +s and the old over
    # tangent is tau*u. The x-coordinates of over lanes increase with
    # right displacement when tau=1. Along over lanes the order is dual.
    writhe = 0
    for row, (under, b, _, d) in enumerate(WEX, 1):
        tau = 1 if d == b % 32 + 1 else -1
        writhe -= tau
        over = b if tau == 1 else d
        over_order = lanes_at_crossing(over)[::tau]
        under_order = lanes_at_crossing(under)[::-tau]
        for i in under_order:
            for j in over_order:
                hand = -tau * DIRECTION[i] * DIRECTION[j]
                over_visit, under_visit = crossing(("source", row, j, i), hand)
                terminal[j, over].append(over_visit)
                terminal[i, under].append(under_visit)

    # The arc-1 throat goes above the upper lanes on both passages. At
    # arc 9 the overhead outbound moves right to left, while its parallel
    # return moves left to right and meets each lane earlier in +s.
    exterior_out = []
    exterior_in = []
    for lane in base[1:]:
        out_over, out_under = crossing(("mouth-out", lane), DIRECTION[lane])
        in_over, in_under = crossing(("mouth-in", lane), -DIRECTION[lane])
        before[lane, 1].extend((out_under, in_under))
        exterior_out.append(out_over)
        exterior_in.insert(0, in_over)
    for lane in reversed(lanes_at_crossing(9)):
        out_over, out_under = crossing(("exterior-out", lane), -DIRECTION[lane])
        in_over, in_under = crossing(("exterior-in", lane), DIRECTION[lane])
        before[lane, 9].extend((in_under, out_under))
        exterior_out.append(out_over)
        exterior_in.insert(0, in_over)

    # E28 goes around the original disk from its page-left (+u) side.
    # Its upper semicircle goes rightwards and its lower one leftwards.
    meridian_high, meridian_low = [], []
    for lane in base:
        high_over, high_under = crossing(("E28-high", lane), DIRECTION[lane])
        low_over, low_under = crossing(("E28-low", lane), DIRECTION[lane])
        before[lane, 3].extend((high_under, low_over))
        meridian_high.append(high_over)
        meridian_low.insert(0, low_under)
    before[CORE, 1] = exterior_out + meridian_high + meridian_low + exterior_in

    remote_out, remote_in, remote_tip = [], [], []
    if remote:
        # The original core through the bridge belongs to C0. C1 sees
        # only the two upper edges crossed underneath by the two lanes.
        for lane in base[1:]:
            out_over, out_under = crossing(("bridge-out", lane), -DIRECTION[lane])
            in_over, in_under = crossing(("bridge-in", lane), DIRECTION[lane])
            before[lane, 13].extend((out_over, in_over))
            remote_out.append(out_under)
            remote_in.insert(0, in_under)
        # Target only R. The upper meridian crossing is earlier along R
        # by the negative-v tilt. No extra crossing involves D or X.
        tip_over, returning_under = crossing(("target-high",), long_sign)
        returning_over, tip_under = crossing(("target-low",), long_sign)
        before[RETURNING, 3].extend((returning_under, returning_over))
        if long_sign == 1:
            remote_tip = [tip_under, tip_over]
        else:
            roll_over, roll_under = crossing(("half-roll",), 1)
            remote_tip = [roll_over, tip_over, tip_under, roll_under]

    if keep_upper:
        # Correct the blackboard framing to preferred framing on arc 20.
        # Each sign of a full rotation gives six crossings of three lanes.
        order = list(base)
        correction_sign = 1 if writhe < 0 else -1
        for index in range(abs(writhe) * 6):
            slot = index % 2
            left, right = order[slot:slot + 2]
            hi, lo = (left, right) if correction_sign == 1 else (right, left)
            hand = correction_sign * DIRECTION[hi] * DIRECTION[lo]
            over_visit, under_visit = crossing(("preferred-frame", index), hand)
            before[hi, 20].append(over_visit)
            before[lo, 20].append(under_visit)
            order[slot:slot + 2] = [right, left]
        assert order == list(base)
        assert writhe == -2

    def follow(lane, arc_sequence):
        return [visit for arc in arc_sequence for visit in before[lane, arc] + terminal[lane, arc]]

    core_first = follow(CORE, range(1, 13))
    core_last = follow(CORE, range(13, 33))
    if not keep_upper:
        return core_first + core_last, hands
    remote_word = (
        remote_out + follow(OUTBOUND, range(3, 13))[::-1]
        + remote_tip + follow(INBOUND, range(3, 13)) + remote_in
    )

    def longitude(lane):
        # The cut at the upper foot follows the remote bridge on arc 13.
        return (terminal[lane, 13] + follow(lane, (*range(14, 33), *range(1, 13)))
                + before[lane, 13])

    local = upper_chart_visits(hands)
    upper_word = (local[DEPARTING][::-1] + longitude(DEPARTING)[::-1]
                  + local["Y"] + longitude(RETURNING) + local[RETURNING])
    return core_first + remote_word + upper_word + core_last, hands


def main():
    source = json.dumps(WEX, separators=(",", ":")).encode("ascii")
    assert sha256(source).hexdigest() == SOURCE_SHA256
    assert dehn_determinant(WEX) == (18, 1)
    cases = (
        ("E32 bare control", 0, False, 20, 121),
        ("E32 upper control", 0, True, 182, 1089),
        ("remote short sign -1, no roll", 1, True, 256, 379),
        ("remote short sign +1, rolled", -1, True, 257, 2557),
    )
    for name, long_sign, upper, count, expected in cases:
        word, hands = build(long_sign, keep_upper=upper)
        diagram = signed_pd([word], hands)
        assert len(diagram) == count
        assert len({visit for visit in word}) == len(word) == 2 * count
        assert dehn_determinant(diagram) == (count + 2, expected)
        assert fox(word) == expected
        if long_sign:
            assert isqrt(expected) ** 2 != expected
        digest = sha256(json.dumps(diagram, separators=(",", ":")).encode("ascii")).hexdigest()
        print(f"{name}: {count} crossings, {count + 2} faces, determinant {expected}, PD SHA-256 {digest}")


if __name__ == "__main__":
    main()
