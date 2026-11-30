"""Count meridian-class-preserving Wirtinger representations on the signed lower link."""
from hashlib import sha256
from itertools import permutations, product
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent/'row1_belts/receipt.json'
LIMIT = 5_000_000


def arc_presentation(diagram):
    """One generator after each underpass; read signed conjugation at a crossing."""
    signs = dict(zip(diagram['crossing_labels'],diagram['crossing_signs']))
    incoming, over, components = {},{},{}
    for slot, word in enumerate(diagram['component_entries_by_live_slot']):
        under = [crossing for crossing,i in word if i%2==0]
        current = under[-1] if under else -slot-1
        components[current] = slot
        for crossing,i in word:
            if i%2==0:
                incoming[crossing] = current
                current = crossing
                components[current] = slot
            else:
                over[crossing] = current
    assert set(incoming)==set(over)==set(signs)
    generators = sorted(components)
    indices = {c:i for i,c in enumerate(generators)}
    rows = [(indices[incoming[c]],indices[over[c]],indices[c],signs[c]) for c in sorted(signs)]
    return [components[c] for c in generators],rows


class Permutations:
    def __init__(self,n):
        self.elements = list(permutations(range(n)))
        position = {p:i for i,p in enumerate(self.elements)}
        self.mul = [[position[tuple(p[q[k]] for k in range(n))] for q in self.elements]
                    for p in self.elements]
        self.inv = [row.index(0) for row in self.mul]
        self.classes = {}
        for i,p in enumerate(self.elements):
            lengths = []
            unseen = set(range(n))
            while unseen:
                j = min(unseen)
                length = 0
                while j in unseen:
                    unseen.remove(j)
                    j = p[j]
                    length += 1
                lengths.append(length)
            key = ''.join(map(str,sorted(lengths,reverse=True)))
            self.classes.setdefault(key,[]).append(i)

    def conjugate(self,under,over,sign):
        g = over if sign==1 else self.inv[over]
        return self.mul[self.mul[g][under]][self.inv[g]]

    def keychain(self,colors):
        a,b,c,h = [self.classes[t] for t in colors]
        def commuting(x,y):
            return self.mul[x][y] == self.mul[y][x]
        return len(c)*sum(sum(commuting(x,z) for x in a)*sum(commuting(y,z) for y in b)
                          for z in h)


def actual_count(group,presentation,colors,budget):
    owners, rows = presentation
    initial = [set(group.classes[colors[slot]]) for slot in owners]
    nodes = 0
    relations = []
    for a,b,c,sign in rows:
        triples = []
        for x,y in product(initial[a],initial[b]):
            z = group.conjugate(x,y,sign)
            if z not in initial[c]:
                continue
            triple = (x,y,z)
            # The two (or three) occurrences of one generator must agree.
            if len(set(zip((a,b,c),triple)))==len({a,b,c}):
                triples.append(triple)
        relations.append(((a,b,c),triples))

    def solve(domains):
        nonlocal nodes
        nodes += 1
        if nodes > budget:
            raise RuntimeError('frozen partial-assignment bound')
        changed = True
        while changed:
            changed = False
            for ids,triples in relations:
                feasible = [t for t in triples if all(v in domains[j] for j,v in zip(ids,t))]
                if not feasible:
                    return 0
                for i,j in enumerate(ids):
                    values = {t[i] for t in feasible}
                    if values != domains[j]:
                        domains[j] = values
                        changed = True
        undecided = [i for i,d in enumerate(domains) if len(d)>1]
        if not undecided:
            return 1
        j = min(undecided,key=lambda k:(len(domains[k]),k))
        total = 0
        for v in sorted(domains[j]):
            child = domains.copy()
            child[j] = {v}
            total += solve(child)
        return total

    return solve(initial), nodes


def main():
    diagram = json.loads(SOURCE.read_text())['lower_saddle']['projection_of_disk_boundary']
    pres = arc_presentation(diagram)
    tests = []
    distinguished = False
    for n in (3,4):
        group = Permutations(n)
        trans = '21' if n==3 else '211'
        uniform = (trans,)*4
        # The S4 fallback changes only the axis class to a 4-cycle.
        rest = (product(sorted(group.classes),repeat=4) if n==3 else [(trans,trans,trans,'4')])
        tests_for_group = [uniform]+[t for t in rest if t!=uniform]
        nodes = 0
        for classes in tests_for_group:
            actual,cost = actual_count(group,pres,classes,LIMIT-nodes)
            nodes += cost
            necessary = group.keychain(classes)
            tests.append(dict(n=n,classes=classes,actual=actual,keychain_and_split=necessary,
                              nodes=cost))
            if actual!=necessary:
                distinguished = True
                break
        if distinguished:
            break
    print(json.dumps(dict(date='2026-11-30',baseline='797cedb6ec4a',
          source_sha256=sha256(SOURCE.read_bytes()).hexdigest(),input_crossings=len(diagram['pd']),
          slot_order=['U0','U1','U2','lower saddle'],generators_by_slot=pres[0],
          relations_in_over_out_sign=pres[1],tests=tests,distinguished=distinguished),indent=1))


if __name__=='__main__':
    main()
