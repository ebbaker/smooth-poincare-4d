"""Resolve the rectangle sweep into its two bigon births and seven triangular moves."""
import argparse
from fractions import Fraction as F
import json

from spherogram.links import simplify
from spherogram.links.links_base import CrossingStrand

from replay import HERE, INPUT, STAGE, movie, old_check


def head(link, left_edge, right_edge):
    """Find the two directed edge heads facing each other across the common face."""
    def matches(dart, labels):
        return {dart.crossing.label, dart.opposite().crossing.label} == set(labels)
    return [(f, a, b) for f in link.faces()
            for a in f if matches(a, left_edge)
            for b in f if matches(b, right_edge)]


def pair_birth(link, over, under, new):
    (face, a, b), = head(link, over, under)
    # The first crossing in reverse_type_II is closer to the chosen over-edge head.
    numbered = new if a.crossing.label == over[0] else new[::-1]
    def labels(darts):
        return [[c.label, s] for c, s in darts]

    record = dict(move='inverse mixed II', face=labels(face), edge_heads=labels([a,b]),
                  new_labels=numbered)
    starts = [next((d.crossing, d.strand_index) for d in comp
                   if d.crossing.label not in {5, 11, 14, 15, 17, 18, 21, 23, 33, 34, 39, 40, 41, 42}) for comp in link.link_components]
    simplify.reverse_type_II(link, a, b, *numbered, rebuild=False)
    for c in link.crossings:
        c._clear()
    link._orient_crossings([(c, (i+2) % 4) for c, i in starts])
    link._build_components([CrossingStrand(c,i) for c,i in starts])
    link._check_crossing_orientations()
    return record


def triangle(link, labels):
    face, = [face for face in simplify.possible_type_III_moves(link)
             if {c.label for c, _ in face} == set(labels)]
    darts = [[c.label, i] for c,i in face]
    movie.type_three(link, face)
    return dict(move='III', darts=darts)


def main(upper_circle=False):
    start = json.loads(INPUT.read_text())['first_blocked']['current_joint']
    target = json.loads((HERE / 'receipt.json').read_text())['joint_after_move3']
    renumber = {}
    if upper_circle:
        upper = json.loads((HERE.parent / 'row1_upper_common/receipt.json').read_text())
        start = upper['move2']['endpoint']
        target = upper['move3']['endpoint']
        renumber = dict(upper['move3']['patch_relabel'])
    link = old_check.diagram(start)
    expected_arrows = [[i,1] for i in range(len(link.link_components))]
    # For each stationary crossing (x,y) the passage is at (y+6)/(8*(1-|x|/9)).
    events = [
        (F(1,4), pair_birth, ([33,34], [23,21], [39,42])),
        (F(9,28), triangle, ([21,34,42],)),
        (F(9,20), triangle, ([23,33,39],)),
        (F(9,20), triangle, ([17,11,42],)),
        (F(9,16), triangle, ([5,11,34],)),
        (F(5,8), pair_birth, ([33,11], [15,18], [40,41])),
        (F(45,64), triangle, ([15,33,40],)),
        (F(45,64), triangle, ([18,11,41],)),
        (F(3,4), triangle, ([14,11,33],)),
    ]
    stages = json.loads(STAGE.read_text())['search']['moves']
    rows = []
    for index, (time, perform, support) in enumerate(events, 1):
        current_support = [[renumber.get(c,c) for c in edge] for edge in support]
        row = perform(link, *current_support)
        expected = stages[2 if index == len(events) else 1]['diagram']
        pure = old_check.retain(link, [0,1])
        mapping = old_check.match(pure, old_check.diagram(expected), same_labels=False)
        assert old_check.compare_arrows(pure, mapping) == [[0,1],[1,1]]
        assert all(c.sign == b.sign for c,(b,_) in mapping.items())
        assert link.is_planar()
        rows.append(dict(time=str(time), **row, joint_crossings=len(link.crossings)))
    correspondence = old_check.match(link, old_check.diagram(target), same_labels=True)
    assert all(shift == 0 for _, shift in correspondence.values())
    assert old_check.compare_arrows(link, correspondence) == expected_arrows
    print(json.dumps(dict(baseline='2369602547e4', events=rows,
        endpoint_identity_on_all_labels_slots_and_arrows=True),indent=1))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--upper-circle', action='store_true',
                        help='Replay the identical sweep on the chart carrying the upper saddle.')
    main(parser.parse_args().upper_circle)
