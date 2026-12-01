"""SSR-E03df: independent signed drilled diagram and exact longitude certificate."""

from collections import defaultdict, Counter
from hashlib import sha256
from pathlib import Path
import json
import runpy

BASE = Path(__file__).resolve().parent.parent
PARSER = BASE / 'row1_cap2_upper_disk/independent/replay.py'
CHART = BASE / 'row1_move4_face_replay/receipt.json'
DISK = BASE / 'row1_cap2_upper_disk/receipt.json'
REQUEST = BASE / '../../../research-progress/handoffs/REQUEST_SSR_E03_DRILLED_RIM_20261201.md'
CAP = 'I1'
UPPER = 'gamma_u'
K = 'K'
M = 'm'

def segment(cycle, start, end):
    i, j = cycle.index(start), cycle.index(end)
    return (cycle + cycle)[i:i + (j-i) % len(cycle) + 1]

def reverse(word):
    return [(g, -s) for g, s in reversed(word)]

def crossing_lists(keep_upper):
    parse = runpy.run_path(str(PARSER))
    chart = json.loads(CHART.read_text())['spherogram_endpoint']
    twin, arrow, printed = parse['chart_darts'](chart)
    rot = parse['rotate']
    _, _, _, lobe_edges = parse['lobe_geometry'](twin, arrow, printed)
    witness = json.loads(DISK.read_text())['full']['witnesses'][0]
    punctures = {j: tuple(map(tuple, witness['punctures'][j-1]['edge']))
                 for j in (2,3,6)}
    assert punctures == {2: ((6,0),(11,0)),3: ((4,3),(13,0)),6: ((20,3),(3,0))}
    heights = {tuple(d): h for d,h in witness['heights']}
    assert [lobe_edges[(a,b)][1] for a,b in punctures.values()] == [1,-1,-1]
    assert [(heights[a],heights[b]) for a,b in punctures.values()] == [(1,-1)]*3
    keep = {CAP, M, UPPER} if keep_upper else {CAP, M}

    def crossing_sign(label):
        return -arrow[label, 0][1] * arrow[label, 1][1]

    def other_visit(d):
        return next(e for e in (rot(d,1), rot(d,-1)) if arrow[e][1] == 1)

    cycles = {name: [] for name in sorted(keep)}
    sign_by_label = {}
    old, new, before, after = [], [], {}, {}

    def mixed(d, k_sign, k_under, ext_name, material=False):
        # Record the crossing label and whether the visit belongs to the understrand.
        label = 'k'+str(d[0])
        sign_by_label[label] = k_sign
        if material:
            after[other_visit(d)] = (label, not k_under)
        else:
            e = other_visit(d)
            inside_after = (e, twin[rot(e)]) in lobe_edges
            inside_before = (rot(twin[e]),e) in lobe_edges
            assert inside_before != inside_after
            add = after if inside_after else before
            add[e] = (label,not k_under)
        return label, k_under

    old_path = segment(printed['I0'], punctures[2][1], punctures[3][0])
    assert [d[0] for d in old_path] == [11,18,5,17,29,14,8,4]
    for d in old_path:
        other = arrow[other_visit(d)][0]
        if other in keep:
            # The alpha elbow stays on the I0 trace at the crossing with the rim
            # (the old I0 strand is deleted), so retain its original rim visit.
            old.append(mixed(d, crossing_sign(d[0]), d[1] % 2 == 0, other, material=True))

    collar = segment(printed[CAP][::-1], (4,0), (11,1))
    for d in collar[1:-1]:
        if d == (0,0):
            assert crossing_sign(0) == -1
            sign_by_label['0lo'] = -1
            sign_by_label['0hi'] = 1
            new += [('0lo',False),('0hi',True)]
            after[0,0] = ('0lo',True)
            after[0,1] = ('0hi',False)
            continue
        ext = arrow[other_visit(d)][0]
        if ext not in keep:
            continue
        sign, under = -crossing_sign(d[0]), d[1]%2==0
        if d == (3,3):
            assert ext == M and (sign,under) == (-1,False)
            sign, under = -sign, not under
        new.append(mixed(d,sign,under,ext))

    for name in sorted(keep):
        for d in printed[name]:
            if d in before:
                cycles[name].append(before[d])
            if arrow[other_visit(d)][0] in keep:
                label = str(d[0])
                sign_by_label[label] = crossing_sign(d[0])
                cycles[name].append((label,d[1]%2==0))
            if d in after:
                cycles[name].append(after[d])
    cycles[K] = old + new
    two_visits = defaultdict(list)
    for name, entries in cycles.items():
        for label, under in entries:
            two_visits[label].append((name,under))
    assert set(two_visits) == set(sign_by_label)
    assert all(sorted(under for name,under in entries) == [False,True]
               for entries in two_visits.values())
    assert all(sum(name == K for name,under in entries) < 2 for entries in two_visits.values())
    sums = Counter()
    for label, entries in two_visits.items():
        names = [name for name,under in entries]
        if K in names:
            sums[next(name for name in names if name != K)] += sign_by_label[label]
    assert sums == ({CAP:0,M:2,UPPER:0} if keep_upper else {CAP:0,M:2})
    return cycles,sign_by_label

def presentation(cycles,signs):
    # None is a split at a trivalent vertex, where a new over-arc
    # label starts without an undercrossing. Vertex relators are unused.
    arcs = {}
    comp = {}
    incoming = {}
    for name, entries in cycles.items():
        label = next(c for c, is_under in reversed(entries) if is_under is not False)
        for c, is_under in entries:
            if is_under is None:
                label = c
                comp[c] = name
            elif is_under:
                incoming[c] = label
                label = c
                comp[c] = name
            arcs[c, is_under] = label
    relations = {c:(incoming[c],arcs[c, False],sign)
                 for c,sign in signs.items()}
    longitude = [(arcs[c,False],signs[c]) for c,is_under in cycles[K] if is_under is True]
    meridian = arcs['k17',False]
    return comp,relations,longitude,meridian


def free_reduce(word):
    ans = []
    for generator, sign in word:
        if ans and ans[-1] == (generator, -sign):
            ans.pop()
        else:
            ans.append((generator, sign))
    return ans


def audit_tether_windows(cycles, relation):
    # The face tether hits a clean point between the (47, 34) rim
    # visits in the printed direction. The two B occurrences precede it.
    rim = [label for label, _ in cycles[CAP]]
    assert rim.index('46') < rim.index('k11') < rim.index('47') < rim.index('34')
    return_visits = [label for label, _ in cycles[K]]
    assert return_visits.index('k2') < return_visits.index('k34') < return_visits.index('k47')
    assert relation['k11'][1] == relation['46'][1]

    # The P tunnel goes to the preceding part of the over-arc at k17.
    # The positive marked meridian and the exact λ undercrossing then
    # use its same unsplit tail. No used relation relies on k17 itself.
    trefoil = [label for label, _ in cycles[M]]
    original = [label for label in trefoil if label != 'target_m']
    assert original[original.index('k17') - 1:original.index('k17') + 2] == ['48', 'k17', '21']
    return {
        "face_tether_on_I1": "47.1 to 34.3",
        "face_tether_on_K_in_reverse_collar": "between k34 and k47, after k2",
        "target_tunnel_on_K": "before its undercrossing k17",
        "target_tunnel_on_m": "before its overcrossing k17, on P",
        "target_meridian_after_tunnel": True,
    }


def insert_graph_vertices(cycles):
    # Each tunnel foot sits on the open edge immediately before
    # the designated visit on its component.
    inserts = {
        (CAP, '34'): 'face_rim',
        (K, 'k47'): 'face_k',
        (K, 'k17'): 'target_k',
        (M, 'k17'): 'target_m',
    }
    split = {}
    for name, visits in cycles.items():
        seq = []
        for label, is_under in visits:
            if (name, label) in inserts:
                seq.append((inserts.pop((name, label)), None))
            seq.append((label, is_under))
        split[name] = seq
    assert not inserts
    return split


def prove(keep_upper, tethered=False):
    cycles, signs = crossing_lists(keep_upper)
    if tethered:
        cycles = insert_graph_vertices(cycles)
    comp, relations, longitude, meridian = presentation(cycles, signs)
    a = 'k4'
    b = '42' if keep_upper else a
    assert len(relations) == (36 if keep_upper else 30)
    assert meridian == ('target_m' if tethered else '48')
    assert longitude == [(b,-1), ('46',-1), (meridian,1), ('k8',-1),
                         ('k8',1), (a,1), ('22',1)]
    assert relations['46'] == ('22', b, -1)
    if tethered:
        assert relations['k17'][0] == 'target_k'
        assert relations['k11'][0] == 'face_k'
        assert relations['2'][0] == 'face_rim'
        assert relations['21'][0] == 'target_m'
    upper_walk = []
    if keep_upper:
        c = [label for label, _ in cycles[UPPER]]
        walk = segment(c, '41', '43')[1:]
        assert walk == ['44', 'k44', 'k43', '43']
        for prev, item in zip(['41'] + walk[:-1], walk):
            incoming, over, sign = relations[item]
            assert incoming == prev
            upper_walk.append((over, sign))
        assert upper_walk == [('0lo',-1), ('k3',1), ('k3',-1), ('0lo',1)]
        assert not free_reduce(upper_walk)
        assert relations['41'] == ('43', a, -1)
        assert relations['42'] == (a, '43', -1)
    # Substitution uses 46 and, with the upper retained, the exact
    # upper walk to replace A by B. This computes the actual prefix
    # of K from immediately before k11 to immediately before k17.
    inv_46 = [(b,1), ('22',-1), (b,-1)]
    prefix = free_reduce(longitude[:1] + inv_46)
    assert prefix == [('22',-1), (b,-1)]
    expanded = longitude[:1] + inv_46 + [
        (b if g == a else g, s) for g, s in longitude[2:]]
    assert free_reduce(expanded) == prefix + [(meridian,1)] + reverse(prefix)
    assert sum(s for g,s in longitude if comp[g] == K) == 0
    linking = {name:sum(s for g,s in longitude if comp[g] == name)
               for name in cycles}
    assert linking == ({CAP:0,M:1,K:0,UPPER:0} if keep_upper else {CAP:0,M:1,K:0})
    return {
        "oriented_crossing_visits_label_and_is_under": cycles,
        "crossing_signs": signs,
        "relations_incoming_over_sign_by_outgoing": relations,
        "longitude": longitude,
        "longitude_linking_coefficients": linking,
        "positive_target_meridian": meridian,
        "upper_walk_from_41_to_43": upper_walk,
        "reduced_conjugating_prefix": prefix,
        "local_tunnel_windows": audit_tether_windows(cycles, relations),
    }


def main():
    return {
        "task": "SSR-E03df",
        "date": "2026-12-01 America/New_York",
        "baseline": "6945e9e9c890",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "input_sha256": {str(p.relative_to(BASE)):sha256(p.read_bytes()).hexdigest()
                         for p in (PARSER, CHART, DISK, REQUEST)},
        "drilled_triple": prove(False),
        "drilled_quadruple": prove(True),
        "quadruple_with_both_graph_tunnels": prove(True, tethered=True),
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
