"""Read the successful B46 lift on the physical movie, the endpoint and the original words."""
import argparse
import json
from hashlib import sha256
from pathlib import Path
import subprocess
import sys

from m2c_e73_joint_frontier import (GROUP, MARKED, action, block_action, family_products,
                                    invert, literal_readback, multiply, target)

from m2c_b46_orbits import S5, relabel

HERE = Path(__file__).resolve().parent


def check(marked, assignment):
    """Follow the actual tracks; accumulate signed conjugators even on a trivial hole."""
    roots, initial = assignment[:30], assignment[30:]
    assert len(roots) == 30 and len(initial) == 31
    h = roots[0]
    groups = [[0], [1], list(range(2, 5)), list(range(5, 31))]
    cut_labels = dict(enumerate(initial))
    labels = cut_labels.copy()
    early = [0, 0]
    late = [0] * 31
    station = m = first_a = turns = 0
    slots = []
    for kind, *args in marked['movie']:
        if kind == 'rename':
            old, new = args
            assert new not in labels
            labels[new] = labels.pop(old)
        elif kind == 'cup':
            left, right = args
            assert left not in labels and right not in labels
            q = h if left == 'L' else invert(roots[station + 1])
            labels[left], labels[right] = invert(q), q
        elif kind == 'cap':
            left, right = args
            assert multiply(labels.pop(left), labels.pop(right)) == 0
            turns += 1
        else:
            assert kind == 'crossings'
            name, events = args
            if name == 'slot 1':
                pre = family_products(groups, labels)
            labels, factors = action(labels, events)
            if name.startswith('station'):
                station += 1
                if station == 1:
                    first_a = multiply(multiply(roots[1], invert(h)), labels[0])
                else:
                    common, = {factors[j] for j in range(2, station+1)}
                    m = multiply(common, m)
                early = [multiply(factors[j], early[j]) for j in (0, 1)]
            else:
                slots.append(events)
                late = [multiply(factors[j], late[j]) for j in range(31)]
    assert labels == cut_labels and station == 29 and turns == 30
    cut = family_products(groups, labels)
    actual_late = [late[g[0]] for g in groups]
    assert all(all(late[j] == f for j in g) for g, f in zip(groups, actual_late))
    d1 = multiply(actual_late[2], m)
    row = target(cut, block_action(slots, groups), d1)
    assert row['pre_late'] == pre and row['late_factors'] == tuple(actual_late)
    assert row['m'] == m == multiply(pre[0], invert(first_a))
    assert row['early_factors'] == tuple(early) and row['d2'] == multiply(actual_late[3], m)
    seams, slopes = literal_readback(marked, roots, initial)
    assert seams == (0,) * 31 and slopes == (0, 0) and h != 0
    # Every root and section is an image of a generator or its inverse.
    generators = set(assignment)
    reached = {0}
    pending = [0]
    while pending:
        old = pending.pop()
        for c in generators:
            value = multiply(old, c)
            if value not in reached:
                reached.add(value)
                pending.append(value)
    return dict(assignment=assignment, roots_changed=sum(p != q for p, q in zip(roots, roots[1:])),
                marked_hash=MARKED, h_one_line=GROUP[h], generated_size=len(reached),
                cut_x_y_U_V=cut, pre_x_y_products=pre, late_Tx_Ty_T1_T2=actual_late,
                early_Fx_Fy=early, A1=first_a, M29=m, D1=d1, D2=row['d2'],
                normalized_products=row['normalized_products'], inverse_slopes=slopes,
                caps=turns, seams=len(seams), total_relators=len(marked['movie_relators'])+len(slopes))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--compare-lifts', action='store_true', help='also replay the independent E78 assignment')
    args = parser.parse_args()
    raw = subprocess.check_output([sys.executable, '-B', HERE / 'm2c_b44_exterior.py', '--export'])
    marked = json.loads(raw)['marked']
    assert sha256(json.dumps(marked, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == MARKED
    records = [json.loads(line) for line in (HERE / 'm2c_b46_search.ndjson').read_text().splitlines()]
    winner, = [r for r in records if 'witness' in r]
    result = check(marked, winner['witness'])
    assert winner['seed'] == [result['assignment'][i] for i in (0, 30, 31)]
    if not args.compare_lifts:
        print(json.dumps(result, indent=2))
        return
    independent = json.loads((HERE / 'm2c_e78_replay.json').read_text())
    alternate = independent['fresh_orbits'][1]['literal']['assignment']
    second = check(marked, alternate)
    assert result['generated_size'] == second['generated_size'] == 60
    for name in ('cut_x_y_U_V', 'pre_x_y_products', 'late_Tx_Ty_T1_T2',
                 'early_Fx_Fy', 'A1', 'M29', 'D1', 'D2', 'inverse_slopes'):
        assert second[name] == result[name]
    first = result['assignment']
    assert first[7] == first[0] and alternate[7] != alternate[0]
    relabelings = [relabel(s) for s in S5]
    orbits = [{tuple(r[c] for c in path) for r in relabelings} for path in (first, alternate)]
    assert len(orbits[0]) == len(orbits[1]) == 120 and orbits[0].isdisjoint(orbits[1])
    result['independent_lift'] = {'assignment': alternate, 'q7': alternate[7],
                                  'roots_changed': second['roots_changed'],
                                  'total_relators': second['total_relators'],
                                  'generated_size': second['generated_size']}
    result['distinct_relabelings_of_two_lifts'] = len(orbits[0] | orbits[1])
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
