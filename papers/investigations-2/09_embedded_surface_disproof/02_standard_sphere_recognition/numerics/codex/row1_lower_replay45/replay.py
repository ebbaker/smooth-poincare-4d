"""Independent signed-word and disk replay of lower packets SSR-E03r/s."""

from hashlib import sha256
import importlib.util
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
spec = importlib.util.spec_from_file_location(
    "lower_disk_check", BASE / "row1_lower_disk_check/replay.py")
checker = importlib.util.module_from_spec(spec)
spec.loader.exec_module(checker)
Diagram = checker.Diagram
rotate = checker.rotate


def read(path):
    return json.loads(path.read_bytes())


def edge_list(mate):
    return sorted((a, b) for a,b in mate.items() if a < b)


def as_word_chart(diagram):
    edges = edge_list(diagram.mate)
    name = {d: i for i, pair in enumerate(edges) for d in pair}
    labels = sorted(diagram.signs)
    return {"pd": [[name[c, i] for i in range(4)] for c in labels],
            "crossing_labels": labels,
            "crossing_signs": [diagram.signs[c] for c in labels],
            "component_entries_by_live_slot": diagram.words,
            "isolated_unknots": sum(not word for word in diagram.words)}


def visible_faces(diagram):
    return tuple(map(frozenset, diagram.faces(-1)))


def planar(diagram):
    assert len(visible_faces(diagram)) == len(diagram.signs)+2
    diagram.check_arrows()


def expected_pure(pure, stage):
    target = Diagram.read(stage["diagram"])
    indexed_words = dict(zip(stage["live_components"], target.words, strict=True))
    assert set(stage["isolated_components"]) == set(range(3)) - indexed_words.keys()
    expected = Diagram(target.mate, target.signs, tuple(indexed_words.get(i, ()) for i in range(3)))
    assert pure.mate == expected.mate and pure.signs == expected.signs
    assert all(len(a) == len(b) and (not a or any(a == b[i:] + b[:i] for i in range(len(b))))
               for a,b in zip(pure.words, expected.words, strict=True))
    assert [i for i, word in enumerate(pure.words) if not word] == stage["isolated_components"]
    return expected


def compare_pure(diagram, stage):
    pure, _ = diagram.project(3)
    expected_pure(pure, stage)
    return {"identity_crossing_labels_and_darts": True, "arrow_multipliers_on_live_slots":
            [[slot, 1] for slot in stage["live_components"]],
            "isolated_pure_slots": stage["isolated_components"],
            "slots_still_in_full_chart": [i for i, word in enumerate(diagram.words) if word]}


def cap_checks(diagram, records):
    return [{"cap_slot": record["cap_slot"], **checker.disk_audit(diagram, record["cap_slot"], record)}
            for record in records]


def inverse_two(diagram, first, second, new_labels):
    """Splice the two height-separated crossing pairs into oriented words."""
    a, b = tuple(new_labels)
    assert a != b and set(new_labels).isdisjoint(diagram.signs)
    assert first != second and diagram.mate[first] != second
    face, = [face for face in visible_faces(diagram) if {first, second}.issubset(face)]
    incoming = diagram.inwards()
    insertions = {}
    # Starting at the selected exterior dart, the over arc runs through A
    # then B, while the under arc runs through B then A.
    for port, visits in ((first, ((a, 1), (b, 3))), (second, ((b, 2), (a, 2)))):
        if port in incoming:
            port = diagram.mate[port]
            visits = tuple(rotate(d, 2) for d in reversed(visits))
        insertions[rotate(port, 2)] = visits
    new_entries = {d for visits in insertions.values() for d in visits}
    normalize = {c: 2 if (c, 2) in new_entries else 0 for c in (a,b)}
    words = [tuple(d for entry in word for d in (
         entry, *(rotate(v, normalize[v[0]]) for v in insertions.get(entry, ()))))
         for word in diagram.words]
    signs = {c: 1 if (over-under)%4 == 3 else -1 for c in (a,b)
             for under in (0,2) for over in (1,3)
             if (c,under) in new_entries and (c,over) in new_entries}
    assert signs[a] == -signs[b]
    return diagram.rebuild(words, diagram.signs | signs), {
        "face": sorted(face), "ports_over_then_under": [first,second],
        "inserted_labels": new_labels, "inserted_signs": signs}


def delete_two(diagram, labels):
    possible = [face for face in visible_faces(diagram) if len(face) == 2
                and {d[0] for d in face} == set(labels)
                and all(d[1]%2 == diagram.mate[d][1]%2 for d in face)]
    assert possible and diagram.signs[labels[0]] == -diagram.signs[labels[1]]
    quotient = checker.remove_bigon(diagram, possible[0])
    for face in possible[1:]:
        checker.check_identity(checker.remove_bigon(diagram, face), quotient)
    return quotient, {"literal_bigon_faces": [sorted(f) for f in possible],
                      "deleted_labels": labels}


def local_region(diagram, pure_step):
    """Exterior faces touch an edge of the opened pure face region."""
    faces, face_of = checker.face_data(diagram)
    gamma = diagram.slots()
    accepted = set()
    for support in pure_step["supporting_faces"]:
        seed = face_of[tuple(support[0])]
        inner = {seed}
        waiting = [seed]
        for face in waiting:
            for d in face:
                new = face_of[diagram.mate[d]]
                if gamma[d] == 3 and new not in inner:
                    inner.add(new)
                    waiting.append(new)
        assert all(face_of[tuple(d)] in inner for d in support)
        accepted |= {frozenset(f) for f in inner}
        accepted |= {frozenset(face_of[diagram.mate[d]]) for face in inner for d in face}
    assert accepted
    return accepted


def event_choice(event):
    if "support" in event:
        return [frozenset(event["support"])]
    if "face" in event:
        return [frozenset(event["face"])]
    return [frozenset(face) for face in event["literal_bigon_faces"]]


def source_r(receipt, common, stage):
    start = Diagram.read(receipt["initial_chart"])
    own_source = Diagram.read(common["repaired_trace"][-1]["diagram"])
    checker.check_identity(start, own_source)
    planar(start)
    compare_pure(start, stage[1])
    return start


def triangle(diagram, ports):
    face = tuple(map(tuple, ports))
    ranks = [(d[1] % 2) + (diagram.mate[d][1] % 2) for d in face]
    assert sorted(ranks) == [0, 1, 2]
    return diagram.triangle(face, -1), {"support": face, "side_heights": ranks}


def replay_r(receipt, common, stage):
    diagram = start = source_r(receipt, common, stage)
    steps = []
    for row in receipt["preparatory_trace"]:
        kind, ports = row["move"]
        assert kind == "RIII"
        admissible = local_region(diagram, stage[2])
        diagram, event = triangle(diagram, ports)
        assert set(event_choice(event)) <= admissible
        planar(diagram)
        checker.check_identity(diagram, Diagram.read(row["diagram"]))
        event["pure"] = compare_pure(diagram, stage[1])
        steps.append(event)
    kind, ports = receipt["fixed_move_3"]["move"]
    assert kind == "RIII" and [kind, ports] == stage[2]["move"]
    diagram, event = triangle(diagram, ports)
    planar(diagram)
    checker.check_identity(diagram, Diagram.read(receipt["fixed_move_3"]["endpoint"]))
    event["pure"] = compare_pure(diagram, stage[2])
    steps.append(event)
    blocked = receipt["fixed_move_4"]
    corners = frozenset(map(tuple, stage[3]["supporting_faces"][0]))
    face, = [f for f in visible_faces(diagram) if corners.issubset(f)]
    assert len(face) == 4 and face == frozenset(map(tuple, blocked["actual_face"]))
    return diagram, {"steps": steps, "initial_disk_checks": cap_checks(
        start, common["disk_tests"]["repaired"]), "endpoint_disk_checks": cap_checks(
        diagram, receipt["disk_tests"]), "move_4_blocked_face": sorted(face),
        "endpoint": as_word_chart(diagram)}


def disk_minima(audits):
    def counts_by_disk(audit):
        rows = [disk["unsigned_counts"] for disk in audit["disk_choices"]]
        return {"cap_slot": audit["cap_slot"],
                "one_passage_minima": [min((x for x in row if x[3] == 1),
                                          key=lambda x:(sum(x),x), default=None) for row in rows],
                "other_dots_clear": sorted({x for row in rows for x in row if not any(x[:3])}),
                "lids": {key: row["counts"] for key,row in audit.get("walled_lids",{}).items()}}
    return [counts_by_disk(audit) for audit in audits]


def optional_disk_checks(diagram, row):
    if "disk_tests" not in row:
        return {}
    audits = cap_checks(diagram, row["disk_tests"])
    return {"disk_audits": audits, "disk_minima": disk_minima(audits)}


def replay_s_trace(diagram, rows, prior, upcoming):
    events, completed = [], False
    for row in rows:
        move = row["move"]
        kind = move[0]
        allowed = local_region(diagram, upcoming)
        if kind == "RIII":
            diagram, event = triangle(diagram, move[1])
        elif kind == "inverse_RII":
            diagram, event = inverse_two(diagram, tuple(move[1]), tuple(move[2]), move[3])
        else:
            assert kind == "RII"
            diagram, event = delete_two(diagram, move[2])
        reported = frozenset(map(tuple, row["supporting_face"]))
        assert reported in allowed and reported in event_choice(event)
        planar(diagram)
        checker.check_identity(diagram, Diagram.read(row["diagram"]))
        fixed = move == upcoming["move"]
        assert not completed
        completed |= fixed
        events.append({"move": move, **event,
                       "pure": compare_pure(diagram, upcoming if completed else prior),
                       **optional_disk_checks(diagram, row)})
    return diagram, completed, events


def pure_move5_target(stage):
    before = Diagram.read(stage[3]["diagram"])
    after, event = delete_two(before, stage[4]["move"][2])
    expected_pure(after, stage[4])
    return {**event, "newly_isolated_slots": stage[4]["isolated_components"],
            "remaining_live_slots": stage[4]["live_components"]}


def obstructed_move5(diagram, step):
    actual = []
    retained = set(diagram.project(3)[0].signs)
    for marked in step["supporting_faces"]:
        labeled = tuple(map(tuple, marked))
        sides = [diagram.walk(d, retained) for d in labeled]
        actual.append({"pure_corners": labeled,
                       "subdivided_sides": [side for side,_ in sides],
                       "literal_faces_through_each_corner": [
                            next(sorted(face) for face in visible_faces(diagram) if d in face)
                            for d in labeled]})
    assert not any(len(face)==2 and {d[0] for d in face} == set(step["move"][2])
                   for face in visible_faces(diagram))
    return actual


def replay_s(diagram, packet, stage):
    checker.check_identity(diagram, Diagram.read(packet["source_chart"]))
    diagram, passed4, stage4 = replay_s_trace(diagram, packet["move4_trace"], stage[2], stage[3])
    assert passed4
    before5 = as_word_chart(diagram)
    start_discrepancies = obstructed_move5(diagram, stage[4])
    fifth = packet["move5"]
    fifth_rows = list(fifth["best_trace"])
    if fifth["fixed_trace"] is not None:
        fifth_rows.append(fifth["fixed_trace"])
    diagram, passed5, stage5 = replay_s_trace(diagram, fifth_rows, stage[3], stage[4])
    cyclic = tuple(map(tuple, fifth["cyclic_triangle"])) if fifth["cyclic_triangle"] else ()
    cyclic_ranks = [(d[1] % 2) + (diagram.mate[d][1] % 2) for d in cyclic]
    if cyclic:
        assert frozenset(cyclic) in visible_faces(diagram)
        assert cyclic_ranks == [1, 1, 1]
    assert checker.linking(diagram, 1)[3] == fifth["retained_lower_linking_with_u1"]
    word1 = tuple(map(tuple, fifth["retained_u1_entries"]))
    assert len(word1) == len(diagram.words[1]) and any(
        diagram.words[1] == word1[i:] + word1[:i] for i in range(len(word1)))
    return {"move4_replayed": passed4, "move5_replayed": passed5,
            "move4_steps": stage4, "move5_steps": stage5,
            "move4_endpoint": before5, "stage5_last_chart": as_word_chart(diagram),
            "move5_subedges_before_preparation": start_discrepancies,
            "remaining_move5_subedges": [] if passed5 else obstructed_move5(diagram, stage[4]),
            "cyclic_triangle": {"face": cyclic, "side_height_ranks": cyclic_ranks},
            "U1_word_in_full_diagram": diagram.words[1],
            "U1_linking_with_lower_saddle": checker.linking(diagram, 1)[3],
            "isolated_slot_at_archived_pure_move5": pure_move5_target(stage)}


def main():
    paths = {
        "archive": BASE / "row1_movie/stage_2.json",
        "repaired": BASE / "row1_lower_common/receipt.json",
        "r": BASE / "row1_lower_move3/receipt.json",
        "s": BASE / "row1_lower_bigons45/receipt.json",
    }
    stage = read(paths["archive"])["search"]["moves"]
    r = read(paths["r"])
    common = read(paths["repaired"])
    diagram, result_r = replay_r(r, common, stage)
    packet = {"task": "SSR-E03t", "date": "2026-11-30", "baseline": "797cedb6ec4a",
              "hashes": {name: sha256(p.read_bytes()).hexdigest()
                         for name, p in paths.items()},
              "reviewer_code_sha256": {
                  str(p.relative_to(BASE)): sha256(p.read_bytes()).hexdigest() for p in (
                      BASE / "row1_lower_disk_check/replay.py", BASE / "row1_move3_check/replay.py")},
              "r": result_r,
              "missing_marks": [{"name": "m", "framing": 3},
                                {"name": "upper_saddle", "framing": 0}],
              "full_cancellation": "missing both upper attaching curves in this lower chart"}
    packet["s"] = replay_s(diagram, read(paths["s"]), stage)
    total_moves = len(result_r["steps"]) + len(packet["s"]["move4_steps"]) + len(packet["s"]["move5_steps"])
    assert total_moves <= 32
    packet["moves_independently_replayed"] = total_moves
    print(json.dumps(packet, indent=1))


if __name__ == "__main__":
    main()
