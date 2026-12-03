"""Compile the marked B44 crossing list into finite station maps, for Edward B. Baker III.

3 December 2026. Writes the text input to m2c_b44_intervals.cpp on stdout.
Inputs to each station are the two hole colors and the two root colors. For
a donor the table records a left conjugator until its only foot imposes its
incoming color. An ordinary crossing never reads a donor as the low strand
during the stationary quarter. No equations from that quarter are discarded.
"""
from itertools import permutations

from m2c_b44_exterior import HOLES, LEFT, RIGHT, LOWER, UPPER, movie, read_charts


class Expressions:
    """Signed IDs in a small multiplication circuit, with elementary free reductions."""

    def __init__(self):
        self.nodes = [None] * 5  # 0=identity; 1,2=h,k; 3,4=initial hole colors
        self.ids = {}

    def product(self, a, b):
        if not a or not b or a == -b:
            return b if not a else a if not b else 0
        if a > 4 and self.nodes[a][1] == -b:
            return self.nodes[a][0]
        if b > 4 and self.nodes[b][0] == -a:
            return self.nodes[b][1]
        if (a,b) not in self.ids:
            i = len(self.nodes)
            self.nodes.append((a,b))
            self.ids[a,b], self.ids[-b,-a] = i, -i
        return self.ids[a,b]

    def conjugate(self, c, g):
        if not c or not g or abs(c) == abs(g):
            return g
        return self.product(c, self.product(g,-c))

    def compile(self, outputs):
        needed = {abs(n) for n in outputs}
        for i in range(len(self.nodes)-1, 4, -1):
            if i in needed:
                needed.update(abs(n) for n in self.nodes[i])
        used = [i for i in range(5,len(self.nodes)) if i in needed]
        ids = {i:i for i in range(5)}
        ids.update({i:j for j,i in enumerate(used,5)})
        def name(n):
            return ids[abs(n)] if n >= 0 else -ids[-n]
        return ([(name(a),name(b)) for a,b in (self.nodes[i] for i in used)],
                [name(n) for n in outputs])


def station(events, target, sign, old, new):
    expr = Expressions()
    c = [0] * 31
    color = {0:3, 1:4, LEFT:-1, RIGHT:new, LOWER:old, UPPER:-new}
    for high, low, power in events:
        assert low in color and low not in range(2,31)
        by = power * color[low]
        if isinstance(high,int):
            c[high] = expr.product(by,c[high])
            if high in HOLES:
                color[high] = expr.conjugate(c[high],3+high)
        else:
            color[high] = expr.conjugate(by,color[high])
    incoming, outgoing = (UPPER,LOWER) if sign > 0 else (LOWER,UPPER)
    required = expr.conjugate(-c[target],-color[incoming])
    c[target] = 0
    return expr.compile([required,color[outgoing],*c])


def conj_by(p, q):
    inv = tuple(p.index(i) for i in range(5))
    return tuple(p[q[inv[i]]] for i in range(5))


def group_data():
    symmetric = list(permutations(range(5)))
    group = [p for p in symmetric if sum(p[i]>p[j] for j in range(5) for i in range(j))%2 == 0]
    index = {p:i for i,p in enumerate(group)}
    product = [[index[tuple(p[i] for i in q)] for q in group] for p in group]
    action = [[index[conj_by(p,q)] for q in group] for p in symmetric]
    even = [a for p,a in zip(symmetric,action) if p in index]
    # All oriented right-root meridians are conjugate by an element of the image.
    # S5 simultaneously conjugates every color and permutes the two A5 5-cycle classes.
    reps = []
    for h in range(1,60):
        if h != min(a[h] for a in action):
            continue
        centralizer = [a for a in action if a[h] == h]
        for k in sorted({a[h] for a in even}):
            if k == h or min(a[k] for a in centralizer) != k:
                continue
            stabilizer = [a for a in centralizer if a[k] == k]
            pairs = [(x,y) for x in range(60) for y in range(60)
                     if (x,y) == min((a[x],a[y]) for a in stabilizer)]
            weighted = [(x,y,120//sum(a[x]==x and a[y]==y for a in stabilizer)) for x,y in pairs]
            reps.append((h,k,weighted))
    return product,reps


def reduced(*words):
    result = []
    for word in words:
        for letter in word:
            if result and result[-1] == -letter:
                result.pop()
            else:
                result.append(letter)
    return result


def inverse(word):
    return [-letter for letter in reversed(word)]


def late_blocks(slots, rows):
    # Restrict the literal crossings to one representative per rigid family.
    # Prove its action on arbitrary meridians by free words afresh on each slot.
    blocks = [[0], [1]] + [[r['station']+1 for r in rows if r['donor']==d] for d in (1,2)]
    representatives = {b[0]:i for i,b in enumerate(blocks)}
    tape = []
    for slot in slots:
        colors = [[i+1] for i in range(31)]
        longitudes = [[],[]]
        for high,low,power in slot:
            by = colors[low] if power>0 else inverse(colors[low])
            colors[high] = reduced(by,colors[high],inverse(by))
            if high in HOLES:
                longitudes[high] = reduced(by,longitudes[high])
        small = [(representatives[a],representatives[b],p) for a,b,p in slot
                 if a in representatives and b in representatives]
        totals = [[i+1 for i in reversed(block)] for block in blocks]
        conjugators = [[] for _ in blocks]
        for a,b,p in small:
            by = totals[b] if p>0 else inverse(totals[b])
            conjugators[a] = reduced(by,conjugators[a])
            totals[a] = reduced(by,totals[a],inverse(by))
        for block,c in zip(blocks,conjugators):
            assert all(reduced(c,[i+1],inverse(c)) == colors[i] for i in block)
        assert conjugators[:2] == longitudes
        tape.extend(small)
    return tape


def main():
    charts = read_charts()
    runs = [entry[2] for entry in movie(charts) if entry[0] == 'crossings']
    product,reps = group_data()
    for line in product:
        print(*line)
    print(len(reps))
    for h,k,holes in reps:
        print(h,k,len(holes))
        for row in holes:
            print(*row)
    for j,band in enumerate(charts['bands']):
        for old,new in ((1,1),(1,2),(2,2),(2,1)):
            nodes,outputs = station(runs[j],j+2,band['sign'],old,new)
            print(len(nodes))
            for a,b in nodes:
                print(a,b)
            print(*outputs)
    late = late_blocks(runs[29:],charts['bands'])
    print(len(late))
    for row in late:
        print(*row)


if __name__ == '__main__':
    main()
