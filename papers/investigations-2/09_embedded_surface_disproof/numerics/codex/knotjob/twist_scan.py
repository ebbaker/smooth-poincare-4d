"""Pack twist regions with KnotJob and choose an order for its even scan."""
import argparse
import heapq
import json
from pathlib import Path

import jpype


def scan_order(rows, beam):
    # A strand occurs twice. A self-loop contributes no edge to a cut.
    masks = []
    for row in rows:
        mask = 0
        for edge in row:
            mask ^= 1 << edge
        masks.append(mask)
    states = {0: (0, 0, (), 0)}
    for _ in rows:
        next_states = {}
        for used, (peak, cost, path, cut) in states.items():
            for index, mask in enumerate(masks):
                bit = 1 << index
                if used & bit or (used and not cut & mask):
                    continue
                edge_cut = cut ^ mask
                width = edge_cut.bit_count()
                score = max(peak, width), cost + 3 ** width
                key = used | bit
                if key not in next_states or score < next_states[key][:2]:
                    next_states[key] = (*score, path + (index,), edge_cut)
        states = dict(heapq.nsmallest(beam, next_states.items(), key=lambda entry: entry[1][:2]))
    peak, _, order, _ = next(iter(states.values()))
    return peak, order


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('pd', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--jar', type=Path, required=True)
    parser.add_argument('--jvm', required=True)
    parser.add_argument('--beam', type=int, default=400)
    parser.add_argument('--reverse', action='store_true', help='scan the selected regions from the opposite end')
    args = parser.parse_args()
    pd = json.loads(args.pd.read_text())
    jpype.startJVM(args.jvm, '-Xmx512m', '-Djava.awt.headless=true', classpath=[str(args.jar)])
    creator = jpype.JClass('knotjob.links.LinkCreator')
    moves = jpype.JClass('knotjob.links.Reidemeister')
    link = creator.enterPDCode(json.dumps(pd), 'K', True, None, None).chosenLink()
    packed = moves.combineCrossings(moves.freeOfOne(link))
    rows = [list(packed.getPath(i)) for i in range(packed.crossingLength())]
    twists = list(packed.getCrossings())
    peak, order = scan_order(rows, args.beam)
    if args.reverse:
        order = order[::-1]
    node, strand = packed.orientation(0)
    if link.components() != 1 or packed.components() != 1 or packed.unComponents() != 0:
        raise ValueError('this exporter handles connected knot diagrams')
    if list(link.crossingSigns()) != list(packed.crossingSigns()):
        raise ValueError('compression changed signed crossing counts')
    def csv(seq):
        return ','.join(map(str, seq))
    args.output.write_text('0:K\n2:0,' + csv(twists[i] for i in order) + '\n3:'
                           + csv(p for i in order for p in rows[i]) + '\n9:'
                           + csv((order.index(node), strand)) + '\n')
    print(len(pd), len(rows), peak, list(link.crossingSigns()), flush=True)


if __name__ == '__main__':
    main()
