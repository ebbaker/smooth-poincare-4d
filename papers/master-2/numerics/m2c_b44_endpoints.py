"""B44 closure look-ahead for the opening E70 branch. 3 Dec 2026, for Edward B. Baker III."""
from collections import Counter
from m2c_b43_saddle import a5_tables
from m2c_b44_exterior import movie, read_charts
from m2c_b44_intervals import late_blocks
import json


def main():
    charts = read_charts()
    runs = [e[2] for e in movie(charts) if e[0] == 'crossings']
    late = late_blocks(runs[29:],charts['bands'])
    group, multiply, inv, conjugate, _ = a5_tables()
    h = group.index((0,1,3,4,2))
    y = group.index((1,2,3,4,0))
    # q0=q1=q2=q3=h on this pilot prefix. The E65 saddle formula
    # determines the three cut meridians, retaining the literal basings.
    labels = {'x':0, 'X':0, 'y':y, 'Y':inv[y]}
    first_product = 0
    for r in charts['bands'][:3]:
        w = 0
        for letter in r['basing']:
            w = multiply[w][labels[letter]]
        m = conjugate[inv[w]][h if r['sign'] > 0 else inv[h]]
        first_product = multiply[m][first_product]

    all_ratios, prefix_ratios = Counter(), Counter()
    for u in range(60):
        for v in range(60):
            cut = [0,y,u,v]
            colors = cut.copy()
            for hi,lo,sign in reversed(late):
                by = inv[colors[lo]] if sign > 0 else colors[lo]
                colors[hi] = conjugate[by][colors[hi]]
            factors = [0]*4
            for hi,lo,sign in late:
                by = colors[lo] if sign > 0 else inv[colors[lo]]
                colors[hi] = conjugate[by][colors[hi]]
                factors[hi] = multiply[by][factors[hi]]
            assert colors == cut
            ratio = multiply[factors[3]][inv[factors[2]]]
            all_ratios[ratio] += 1
            if u == first_product:
                prefix_ratios[ratio] += 1
    print(json.dumps({'first_cut_product_index':first_product,
                      'first_cut_product':group[first_product],
                      'unconditioned_ratio_count':len(all_ratios),
                      'prefix_ratio_multiplicities':dict(sorted(prefix_ratios.items())),
                      'prefix_ratio_count':len(prefix_ratios)},indent=2))


if __name__ == '__main__':
    main()
