"""Small Fox 3-coloring witness for the three-component lower saddle sublink."""
import json

from count import SOURCE


def sublink_arcs(full):
    """Use the label of the preceding underpass to name each oriented arc."""
    visits = full['component_entries_by_live_slot']
    remove = {c for c,_ in visits[2]}
    words = [[(c,slot) for c,slot in visits[k] if c not in remove] for k in [0,1,3]]
    incoming, over = {},{}
    for word in words:
        current = next(c for c,slot in reversed(word) if not slot%2)
        for c,slot in word:
            if slot%2:
                over[c] = current
            else:
                incoming[c] = current
                current = c
    assert incoming.keys() == over.keys()
    return sorted(incoming),[(incoming[c],over[c],c) for c in sorted(incoming)]


def row_reduce(rows):
    pivots = []
    for column in range(len(rows[0])):
        k = len(pivots)
        i = next((i for i in range(k,len(rows)) if rows[i][column]),None)
        if i is None:
            continue
        rows[k],rows[i] = rows[i],rows[k]
        rows[k] = [(v*pow(rows[k][column],-1,3))%3 for v in rows[k]]
        for i,row in enumerate(rows):
            if i!=k:
                factor = row[column]
                rows[i] = [(v-factor*w)%3 for v,w in zip(row,rows[k])]
        pivots.append(column)
    return pivots


def main():
    full = json.loads(SOURCE.read_text())['lower_saddle']['projection_of_disk_boundary']
    labels, relations = sublink_arcs(full)
    rows = []
    for before,over,after in relations:
        row = [0]*len(labels)
        for variable,weight in ((before,1),(over,-2),(after,1)):
            index = labels.index(variable)
            row[index] = (row[index]+weight)%3
        rows.append(row)
    reduced = [r[:] for r in rows]
    pivots = row_reduce(reduced)
    free = [j for j in range(len(labels)) if j not in pivots]
    color = [0]*len(labels)
    color[free[-1]] = 1
    for i,j in enumerate(pivots):
        color[j] = -sum(reduced[i][k]*color[k] for k in free)%3
    assert set(color)=={0,1,2}
    assert all(sum(a*b for a,b in zip(r,color))%3==0 for r in rows)
    print(json.dumps(dict(arc_labels=labels, crossing_triples_in_over_out=relations,
                          pivot_arcs=[labels[j] for j in pivots],
                          free_arcs=[labels[j] for j in free],
                          witness=color, count=3**len(free)),indent=1))


if __name__=='__main__':
    main()
