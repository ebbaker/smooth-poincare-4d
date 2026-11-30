"""Insert and transport the upper saddle disk boundary through move 3."""

from collections import defaultdict
from hashlib import sha256
import heapq
import importlib.util
from itertools import count, permutations
import json
from pathlib import Path
from time import monotonic

from spherogram import Link


HERE = Path(__file__).resolve().parent
UPPER = 4


def load(folder, filename, module_name):
    path = HERE.parent / folder / filename
    spec = importlib.util.spec_from_file_location(module_name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


raw = load("row1_move3_search", "search.py", "raw")
belts = load("row1_belts", "replay.py", "belts")


def decode(record):
    link = Link(record["pd"])
    for c, label, sign in zip(link.crossings, record["crossing_labels"], record["crossing_signs"]):
        c.label = label
        assert c.sign == sign
    expected, expected_arrows = raw.initial(record)
    found, found_arrows = raw.initial(belts.movie.diagram(link))
    assert (found, found_arrows) == (expected, expected_arrows)
    return link


def insert(record):
    source = decode(record)
    section = []
    for slot in (1, 2):
        d = belts.dart(belts.by_label(source)[38], slot)
        section.append({"port": belts.dart_label(d), "old_far_end": belts.dart_label(d.opposite()),
                        "slot": d.crossing.strand_components[d.strand_index]})
    assert [entry["slot"] for entry in section] == [0, 1]
    link, added = belts.insert_transverse_circle(source, 38, 1)
    result = belts.movie.diagram(link)
    twins, arrows = raw.initial(result)
    old_twins, old_arrows = raw.initial(record)
    old_bases = {d & ~3 for d in old_twins}
    assert raw.pure_key(twins, arrows, old_bases) == raw.pure_key(old_twins, old_arrows, old_bases)
    assert new_circle_writhe(arrows) == 0
    signs = [raw.crossing_sign(arrows, 4*label) for label in added]
    assert signs == [1, 1, -1, -1]
    visits = [(c.label, slot, c.strand_components[slot ^ 1])
              for c, slot in link.link_components[3]]
    assert sorted((slot & 1, opposite_color) for _, slot, opposite_color in visits) == [
        (0, 0), (0, 1), (1, 0), (1, 1)]
    return twins, arrows, {"disk_section": section, "added_labels": added,
                           "local_crossing_signs": signs, "upper_entries_and_crossed_slots": visits,
                           "intersection_vector": list(link.linking_matrix()[3][:-1]),
                           "circle_framing": 0, "initial_marked_chart": result}


def new_circle_writhe(arrows):
    return sum(raw.crossing_sign(arrows, d) for d in arrows if d % 4 == 0 and
               abs(arrows[d]) == abs(arrows[d+1]) == UPPER)


def diagram(twins, arrows):
    labels = sorted(d for d in twins if d % 4 == 0)
    entries = {d for d in arrows if arrows[d] > 0}
    edges = {}
    components = []
    for color in range(1, 5):
        start = dart = min(d for d in entries if arrows[d] == color)
        component = []
        while dart in entries:
            entries.remove(dart)
            component.append(raw.display(dart))
            edges[dart] = edges[twins[dart]] = len(edges) // 2
            dart = twins[dart ^ 2]
        assert dart == start
        components.append(component)
    assert not entries
    return {"pd": [[edges[b + i] for i in range(4)] for b in labels],
            "crossing_labels": [b // 4 for b in labels],
            "crossing_signs": [raw.crossing_sign(arrows, b) for b in labels],
            "component_entries_by_live_slot": components,
            "isolated_unknots": 0}


def find_face(twins, corner):
    return next(face for face in raw.walk_faces(twins) if corner in face)


def raw_ports(face):
    return [raw.display(dart) for dart in face]


def upper_mixed(arrows, base):
    return (abs(arrows[base]) == UPPER) != (abs(arrows[base + 1]) == UPPER)


def old_slot(before, after, dart):
    return raw.normalized_slot(after, raw.normalized_slot(before, dart))


def repair(twins, arrows, old_bases, corners):
    start = monotonic()
    input_arrows = arrows
    shadow = raw.pure_key(twins, arrows, old_bases)
    counter = count()
    queue = []
    seen = {}
    stats = defaultdict(int)

    def offer(child, marks, path, limit):
        key = raw.state_key(child, marks, old_bases)
        previous = seen.setdefault(key, [])
        if any(all(p <= v for p, v in zip(old, limit)) for old in previous):
            return
        if raw.pure_key(child, marks, old_bases) != shadow:
            stats["changed_shadow"] += 1
            return
        previous.append(limit)
        position = tuple(old_slot(input_arrows, marks, d) for d in corners)
        sides = [raw.side(child, d, old_bases)[0] for d in position]
        hits = sum(len(s) - 1 for s in sides)
        cost = len(path) + 2 * hits
        heapq.heappush(queue, (cost, hits, len(path), next(counter),
                               child, marks, position, sides, path, limit))
        stats["queued_states"] += 1

    offer(twins, arrows, (), (0, 0, 0))
    best = None
    while queue and stats["tested_states"] < 2500 and monotonic() - start < 75:
        _, hits, depth, _, twins, arrows, position, sides, path, used = heapq.heappop(queue)
        stats["tested_states"] += 1
        if best is None or (hits, depth) < (best["hits"], len(best["moves"])):
            best = {"hits": hits, "moves": path, "sides": [raw_ports(s) for s in sides],
                    "chart": diagram(twins, arrows)}
        faces = tuple(raw.walk_faces(twins))
        if hits == 0:
            canonical = tuple(sorted(position))
            legal, = [f for f in faces if tuple(sorted(f)) == canonical]
            return (twins, arrows, legal), {"stats": dict(stats), "repair": best}
        borders = {d for s in sides for d in s}
        borders |= {twins[d] for d in borders}
        direct_faces = [face for face in faces if borders.intersection(face)]
        collar = {twins[d] for f in direct_faces for d in f}
        local_faces = [face for face in faces if collar.intersection(face) or face in direct_faces]
        insertions, threes, deletions = used
        for face in local_faces:
            triangle = raw.normalize_triangle(face)
            if threes < 4 and triangle and any(upper_mixed(arrows, d & ~3) for d in face):
                child, marks = raw.type_three(twins, arrows, triangle)
                raw.check_arrows(child, marks)
                offer(child, marks, (*path, ["mixed RIII", raw_ports(triangle)]),
                      (insertions, threes+1, deletions))
            if (deletions < 2 and len(face) == 2 and (face[0] & 1) != (face[1] & 1)
                and face[0] // 4 != face[1] // 4
                and all(upper_mixed(arrows, d & ~3) for d in face)
                and abs(arrows[face[0]]) == abs(arrows[face[1]^1])):
                child, marks = raw.delete_two(twins, arrows, face)
                raw.check_arrows(child, marks)
                offer(child, marks, (*path, ["mixed RII deletion", raw_ports(face)]),
                      (insertions, threes, deletions+1))
            if insertions == 0:
                first = max(twins) + 1
                for c, d in permutations(face, 2):
                    if twins[c] == d or (abs(arrows[c]) == UPPER) == (abs(arrows[d]) == UPPER):
                        continue
                    child, marks = raw.insert_two(twins, arrows, c, d, first, first+4)
                    raw.check_arrows(child, marks)
                    offer(child, marks, (*path, ["inverse mixed RII", {
                        "face": raw_ports(face), "ports": raw_ports((c,d)),
                        "new_labels": [first//4, first//4+1]}]), (1, threes, deletions))
    return None, {"stats": dict(stats), "repair": best}


def checked_faces(twins):
    # Both input and output have a connected rotation graph on the sphere.
    faces = tuple(raw.walk_faces(twins))
    assert len(faces) == len(twins) // 4 + 2
    return faces


def signed_data(arrows):
    writhe = [0] * 4
    mixed = [[0] * 4 for _ in range(4)]
    for base in sorted(dart for dart in arrows if dart % 4 == 0):
        a, b = abs(arrows[base])-1, abs(arrows[base + 1])-1
        sign = raw.crossing_sign(arrows, base)
        if a == b:
            writhe[a] += sign
        else:
            mixed[a][b] += sign
            mixed[b][a] += sign
    assert all(value % 2 == 0 for row in mixed for value in row)
    return {"self_writhes": writhe, "linking_matrix": [[value//2 for value in row] for row in mixed]}


def glue_patch(twins, arrows, old_twins, old_marks, k):
    before_labels = set(map(int, k["initial_xy"]))
    old_labels = {dart // 4 for dart in old_twins}
    after_labels = set(map(int, k["final_xy"]))
    k_twins, k_marks = raw.initial(k["joint_after_move3"])
    next_label = max(max(twins)//4, 42) + 1
    new_labels = dict(zip(sorted(after_labels - before_labels),
                          range(next_label, next_label + len(after_labels - before_labels))))

    def old_position(dart):
        return old_slot(old_marks, arrows, dart)

    def new_position(dart):
        label, slot = divmod(dart, 4)
        return 4 * new_labels.get(label, label) + slot

    def old_replaced(dart):
        return dart//4 in before_labels

    discrepancies = []
    for dart, twin in old_twins.items():
        if old_replaced(dart) and old_replaced(twin):
            actual = twins[old_position(dart)]
            if actual != old_position(twin):
                discrepancies.append({"inside_port": raw.display(dart),
                    "expected": raw.display(old_position(twin)), "actual": raw.display(actual)})
    full_faces = checked_faces(twins)
    full_face_set = {frozenset(face) for face in full_faces}
    inner_faces = [face for face in checked_faces(old_twins) if all(map(old_replaced, face))]
    for face in inner_faces:
        transported = frozenset(map(old_position, face))
        if transported not in full_face_set:
            discrepancies.append({"altered_inner_face": raw_ports(face)})

    result = {d:n for d,n in twins.items() if not old_replaced(d) and not old_replaced(n)}
    marks = {d:v for d,v in arrows.items() if not old_replaced(d)}
    for dart, twin in k_twins.items():
        if dart//4 in after_labels and twin//4 in after_labels:
            raw.connect(result, new_position(dart), new_position(twin))
            marks[new_position(dart)] = k_marks[dart]

    ports = []
    for name, arc in k["arcs"].items():
        for end, (label, slot) in enumerate(arc["exterior_darts"]):
            old_exterior = 4*label + slot
            old_inside = old_twins[old_exterior]
            assert old_replaced(old_inside)
            current_inside = old_position(old_inside)
            current_exterior = old_position(old_exterior)
            near = twins[current_inside]
            far = near
            intervening = []
            while far//4 not in old_labels:
                intervening.append(raw.display(far))
                far = twins[far ^ 2]
            if far != current_exterior:
                discrepancies.append({"port": [name, end],
                    "expected": raw.display(current_exterior), "actual": raw.display(far)})
            new_inside = k_twins[old_exterior]
            assert new_inside//4 in after_labels
            actual_inside = new_position(new_inside)
            if arrows[near] != -k_marks[new_inside]:
                discrepancies.append({"port": [name,end], "arrow": arrows[near],
                                      "expected": -k_marks[new_inside]})
            raw.connect(result, near, actual_inside)
            marks[actual_inside] = k_marks[new_inside]
            ports.append({"arc": name, "end": ["minus", "plus"][end],
                "source_exterior": raw.display(old_exterior), "current_far": raw.display(far),
                "old_inside": raw.display(current_inside), "actual_near": raw.display(near),
                "endpoint_inside": raw.display(actual_inside), "subdivisions": intervening,
                "near_signed_entry": arrows[near]})
    assert len(ports) == 12 and len({tuple(p["actual_near"]) for p in ports}) == 12
    record = {"ports": ports, "inside_faces": [raw_ports(face) for face in inner_faces],
              "source_rotations": [[base//4, (old_position(base)-base)%4]
                  for base in sorted(d for d in old_twins if d % 4 == 0)],
              "patch_relabel": [[k,v] for k,v in sorted(new_labels.items())],
              "discrepancies": discrepancies}
    if discrepancies:
        return record
    raw.check_arrows(result, marks)
    checked_faces(result)
    replaced_at_endpoint = (before_labels & after_labels) | set(new_labels.values())
    assert {d:n for d,n in result.items()
            if d//4 not in replaced_at_endpoint and n//4 not in replaced_at_endpoint} == {
                d:n for d,n in twins.items() if not old_replaced(d) and not old_replaced(n)}
    k_renamed, k_renamed_marks = raw.initial(k["joint_after_move3"], rename=new_labels)
    k_bases = {d & ~3 for d in k_renamed}
    assert raw.pure_key(result, marks, k_bases) == raw.pure_key(k_renamed, k_renamed_marks, k_bases)
    assert signed_data(marks) == signed_data(arrows)
    assert new_circle_writhe(marks) == 0
    record.update(endpoint=diagram(result, marks), signed_data=signed_data(marks),
                  chart_from_k=[[d//4, new_position(d)//4,
                    (old_slot(k_renamed_marks, marks, new_position(d))-new_position(d))%4]
                    for d in sorted(port for port in k_twins if port % 4 == 0)],
                  component_map=[[0,1],[1,1],[2,1],[3,1]])
    return record


def main():
    bandpath = HERE.parent / "row1_joint_band/receipt.json"
    kpath = HERE.parent / "row1_move3_isotopy/receipt.json"
    band = raw.read(bandpath)
    twins, arrows, record = insert(band["postband"])
    record["date"] = "2026-11-30"
    record["baseline"] = "2369602547e4"
    record["input_sha256"] = {str(p.relative_to(HERE.parent)): sha256(p.read_bytes()).hexdigest()
                              for p in (bandpath, kpath, belts.HERE / "replay.py")}
    initial_signed = signed_data(arrows)
    assert initial_signed["linking_matrix"][3] == record["intersection_vector"] + [0]
    assert initial_signed["self_writhes"][2:] == [3, 0]
    record["initial_signed_data"] = initial_signed
    old_twins, old_marks = raw.initial(band["postband"])
    old_bases = {d & ~3 for d in old_twins}
    first_triangle = tuple(4*c+i for c,i in band["interstage"][0]["full"][1])
    assert first_triangle in [raw.normalize_triangle(f) for f in raw.walk_faces(twins)]
    twins, arrows = raw.type_three(twins, arrows, first_triangle)
    raw.check_arrows(twins, arrows)
    after_one, after_one_marks = raw.type_three(old_twins, old_marks, first_triangle)
    assert raw.pure_key(twins, arrows, old_bases) == raw.pure_key(after_one, after_one_marks, old_bases)
    checked_faces(twins)
    assert signed_data(arrows) == initial_signed
    record["move1"] = {"face": raw_ports(first_triangle), "endpoint": diagram(twins, arrows)}
    bigon = (4*24+2, 4*32+3)
    record["blocked_move2_face"] = raw_ports(find_face(twins, bigon[0]))
    result, result_record = repair(twins, arrows, old_bases, bigon)
    record.update(result_record)
    if result:
        twins, arrows, face = result
        assert {d//4 for d in face} == {24,32}
        assert (face[0] & 1) != (face[1] & 1)
        twins, arrows = raw.delete_two(twins, arrows, face)
        raw.check_arrows(twins, arrows)
        old_twins, old_marks = raw.initial(band["first_blocked"]["current_joint"])
        old_bases = {d & ~3 for d in old_twins}
        assert raw.pure_key(twins, arrows, old_bases) == raw.pure_key(old_twins, old_marks, old_bases)
        checked_faces(twins)
        assert signed_data(arrows) == initial_signed
        record["move2"] = {"face": raw_ports(face), "endpoint": diagram(twins, arrows)}
        record["move3"] = glue_patch(twins, arrows, old_twins, old_marks, raw.read(kpath))
    print(json.dumps(record, indent=1))


if __name__ == "__main__":
    main()
