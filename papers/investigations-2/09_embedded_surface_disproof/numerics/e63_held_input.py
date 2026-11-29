#!/usr/bin/env python3
"""Total double-cover test of the relative output links with the E51 held input."""
from hashlib import sha256
import json

from e11_shortcut_determinants import dual_graph
from e45_two_switch_link import signed_pd
from e48_interval_sweep import fox_minor, sparse_determinant
from e48_region_replay import goeritz
from e61_remote_full_pair import linking, parallel_grid, theta_graph


def held_pair(short_sign, short_output):
    a, i, b, signed = theta_graph(short_sign)
    common = i if short_output else b
    separate_output = a[::-1] if short_output else a
    separate_input = b if short_output else i
    # In the short output explicitly reverse edge a in the theta graph.
    if short_output:
        for name, _ in separate_output:
            signed[name] *= -1
    # Look up the right blackboard copy for the cooriented shared interval.
    grid, signed = parallel_grid(signed, set(common))
    out_leg = [p for v in separate_output for p in grid[v, 0]]
    input_leg = [p for v in separate_input for p in grid[v, 0]]
    # At the feet the outgoing band lane lies on the +u side of the clean
    # strand. On either doubled interval the output uses the left socket.
    out_common = [p for v in common for p in grid[v, 0]]
    in_common = [p for v in common for p in grid[v, 1]]
    reference = linking((out_common + out_leg, in_common + input_leg), signed)
    target = (-1 + short_sign) * (1 if short_output else -1)
    turns = target - reference
    # Keep the held strand fixed in its tube and wind the output around it.
    # A two-strand pure full twist has the same relative tangle.
    for lane, path in enumerate((out_common, in_common)):
        braid = []
        for j in range(2 * abs(turns)):
            name = ('common framing', j)
            signed[name] = 1 if turns > 0 else -1
            under = bool((j + lane + (turns < 0)) % 2)
            braid.append((name, under))
        path[:0] = braid
    components = (out_common + out_leg, in_common + input_leg)
    assert linking(components, signed) == target
    return components, signed, reference


def evaluate(sign, short):
    components, hands, reference = held_pair(sign, short)
    pd = signed_pd(components, hands)
    dual_graph(pd)
    order = sparse_determinant(fox_minor(components, hands))
    region = goeritz(pd)
    assert sparse_determinant([{j: v for j, v in enumerate(row) if v} for row in region]) == order
    individual = []
    for word in components:
        visits = set(word)
        single = [v for v in word if (v[0], not v[1]) in visits]
        own = {name: hands[name] for name, _ in single}
        dual_graph(signed_pd([single], own))
        individual.append(sparse_determinant(fox_minor([single], own)))
    digest = sha256(json.dumps(pd, separators=(',', ':')).encode('ascii')).hexdigest()
    print(sign, 'short' if short else 'long', 'blackboard lk', reference,
          'target', linking(components, hands), 'crossings', len(pd),
          'knots', individual, 'order', order, 'PD', digest)
    return order


if __name__ == '__main__':
    for sign, orders in ((0, (18, 14)), (-1, (2124, 20)), (1, (2088, 24))):
        for short, expected in zip((True, False), orders):
            assert evaluate(sign, short) == expected
