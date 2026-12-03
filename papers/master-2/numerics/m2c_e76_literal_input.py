"""Export the frozen signed events for the independent E76 recurrence."""

from hashlib import sha256
import json
import sys

from m2c_e73_joint_frontier import (
    HERE, H, X, Y, MARKED, MATERIAL, TABLE, TRACKS, action, block_action,
    checked_bytes, conjugate, family_products, literal_readback, matches_guess, multiply,
    path_state, target,
)


def full_movie(state, slots, groups):
    before = dict(zip(TRACKS, (*state.holes, *(conjugate(state.m, z)
                                             for z in state.normalized)), strict=True))
    after, factors = action(before, [event for slot in slots for event in slot])
    actual = tuple(multiply(factors[group[0]], state.m) for group in groups[2:])
    return family_products(groups, before), family_products(groups, after), actual


def pilot_positive_control(marked, stations, slots, groups, tape):
    # First both-slopes-positive leaf of the frozen 5M-transition pilot.
    roots = (1, 1, 1, 1, 49, 28, 7, 1, 7, 1, 7, 40, 24, 28, 7, 24, 9, 24,
             6, 24, 29, 40, 6, 40, 9, 40, 9, 40, 7, 1)
    initial = (0, 16, 24, 15, 2, 52, 5, 28, 9, 7, 22, 24, 24, 19, 22, 52, 52,
               1, 49, 24, 51, 49, 37, 7, 7, 7, 24, 7, 24, 19, 15)
    guess = (0, 23)
    state = path_state(roots, stations)
    assert all(matches_guess(state, j - 2, d)
               for d, group in zip(guess, groups[2:], strict=True) for j in group)
    assert (X, Y, *state.initial) == initial
    seams, slopes = literal_readback(marked, roots, initial)
    assert slopes == (0, 0) and seams[:2] == (0, 0)
    assert sum(bool(z) for z in seams) == 26
    before, cut, actual = full_movie(state, slots, groups)
    assert actual == (49, 14) and cut == (0, 16, 6, 36)
    restored = target(cut, tape, actual[0])
    assert restored['pre_late'] == before
    assert restored['early_factors'] == state.ell and restored['m'] == state.m
    print('literal positive control, both slopes zero, both hole seams close, '
          '26 donor seams fail, actual guesses (49,14)', file=sys.stderr)


def joint_slope_control(marked, stations, slots, groups, tape):
    # The unique forward terminal matching both early factors of its target.
    roots = (1, 7, 9, 24, 40, 24, 40, 9, 39, 9, 24, 7, 6, 22, 40, 9, 24, 29,
             40, 7, 6, 24, 7, 24, 40, 9, 37, 9, 40, 1)
    guess = (10, 34)
    state = path_state(roots, stations)
    assert all(matches_guess(state, j - 2, d)
               for d, group in zip(guess, groups[2:], strict=True) for j in group)
    initial = (X, Y, *state.initial)
    u = family_products((groups[2],), dict(enumerate(initial)))[0]
    required = target((X, Y, u, 38), tape, guess[0])
    assert state.m == required['m'] == 4 and required['d2'] == guess[1]
    assert state.ell == required['early_factors'] == (19, 12)
    norm_v = family_products((groups[3],), dict(enumerate(state.normalized, 2)))[0]
    assert (required['normalized_products'][1], norm_v) == (16, 58)
    before, cut, actual = full_movie(state, slots, groups)
    assert before == (0, 26, 36, 48) and cut == (0, 23, 36, 35) and actual == (31, 1)
    seams, slopes = literal_readback(marked, roots, initial)
    assert sum(bool(z) for z in seams) == 30 and slopes == (21, 30)
    print('conjugator-matching control, wrong normalized product (required 16, actual 58), '
          'literal slopes (21,30), 30 seams fail', file=sys.stderr)


def main():
    marked = json.load(sys.stdin)['marked']
    assert sha256(json.dumps(marked, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == MARKED
    bands = json.loads(checked_bytes(HERE / 'm2c_b43_material.json', MATERIAL))['bands']
    assert [band['donor'] for band in bands] == [1] * 3 + [2] * 26
    assert [band['station'] for band in sorted(bands, key=lambda row: row['foot_xy'][0])] == list(range(1, 30))
    movie = marked['movie']
    assert movie[0] == ['cup', 'L', 'R'] and movie[146] == ['cap', 'L', 'R']
    stations = []
    for i, band in enumerate(bands, 1):
        rename, cup, run, cap, keep = movie[5*i - 4:5*i + 1]
        dead, live = ('B', 'A') if band['sign'] == 1 else ('A', 'B')
        assert rename == ['rename', 'R', 'A'] and cup == ['cup', 'R', 'B']
        assert run[:2] == ['crossings', f'station {i}']
        assert cap == ['cap', i + 1, dead] and keep == ['rename', live, i + 1]
        assert all(low not in range(2, 31) for _, low, _ in run[2])
        stations.append((band, run[2]))
    slots = [slot[2] for slot in movie[147:]]
    assert len(slots) == 7 and sum(map(len, slots)) == 874
    groups = ((0,), (1,), tuple(range(2, 5)), tuple(range(5, 31)))
    tape = block_action(slots, groups)
    pilot_positive_control(marked, stations, slots, groups, tape)
    joint_slope_control(marked, stations, slots, groups, tape)
    rails = {'L': 31, 'R': 32, 'A': 33, 'B': 34}
    for row in TABLE:
        print(*row)
    print(H, X, Y)
    for band, events in stations:
        print(band['sign'], len(events))
        for high, low, power in events:
            print(rails.get(high, high), rails.get(low, low), power)
    print(len(tape))
    for event in tape:
        print(*event)


if __name__ == '__main__':
    main()
