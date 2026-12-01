"""SSR-E03ce. Independent signed-dart audit of the two access collars."""

from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parents[1]
CHECK = BASE / "row1_lower_foot_access/replay.py"
WORD = runpy.run_path(str(CHECK))
RAW, read, pack = (WORD[key] for key in ("RAW", "read", "pack"))
COMPONENTS = ("I0", "I1", "m", "gamma_u")
GERMS = [(27, 1), (17, 1), (17, 2), (52, 0)]

TRANSFERS = {
    ("7", 2): [
        ("edge", (17, 2), (56, 1)),
        ("edge", (17, 1), (56, 2)),
        ("under", (56, 2), (56, 0), (56, 1)),
    ],
    ("13", 1): [
        ("edge", (56, 0), (51, 3)),
        ("edge", (52, 0), (51, 2)),
        ("under", (51, 2), (51, 0), (51, 3)),
    ],
    ("13", 2): [
        ("edge", (51, 0), (70, 1)),
        ("over", (70, 1), (70, 3)),
    ],
    ("13", 17): [
        ("edge", (70, 3), (4, 1)),
        ("over", (4, 1), (4, 3)),
        ("edge", (4, 3), (36, 2)),
    ],
    ("16 preparation", 3): [
        ("edge", (36, 2), (70, 3)),
    ],
}

RETAIN = {
    ("7", 2): [(27, 1), (56, 0), (52, 0)],
    ("13", 1): [(27, 1), (51, 0)],
    ("13", 2): [(27, 1), (70, 3)],
    ("13", 17): [(27, 1), (36, 2)],
    ("16 preparation", 3): [(27, 1), (70, 3)],
}


def name(arrows, d):
    return COMPONENTS[abs(arrows[d]) - 1]


def verify_initial(chart, normalized, disk):
    twins, arrows = chart
    normal_twins, _ = RAW["initial"](normalized)
    height = {pack(row): h for row, h in disk["witnesses"][0]["heights"]}
    lobes = [{pack(d) for f in lobe["faces"] for d in f} for lobe in disk["lobes"]]
    result = []
    for germ in GERMS:
        d = pack(germ)
        nd = RAW["normalized_slot"](arrows, d)
        mate = normal_twins[nd]
        incident = [i for i, lobe in enumerate(lobes) if nd in lobe or mate in lobe]
        row = {"germ": germ, "mate": RAW["display"](twins[d]),
               "component": name(arrows, d), "incident_lobes": incident}
        assert name(arrows, d) != "I1" and germ[0] != 0
        if germ == (27, 1):
            assert incident == [1] and nd in lobes[1] and mate in lobes[1]
            assert height[nd ^ 2] == 2 and height[mate] == 1
            row["endpoint_heights"] = [2, 1]
        else:
            assert incident == []
        result.append(row)
    return result


def check_fixed(chart, move, kept):
    twins, _ = chart
    kind, support = move
    if "birth" not in kind and "inverse" not in kind:
        assert {d // 4 for d in kept}.isdisjoint(c for c, _ in support)
        return []
    ports = support["ports"] if isinstance(support, dict) else support[:2]
    ports = set(map(pack, ports))
    contacts = []
    for d in kept:
        assert d not in ports
        if twins[d] in ports:
            contacts.append({"germ": RAW["display"](d),
                             "kind": "birth at far end of retained germ's edge",
                             "selected_port": RAW["display"](twins[d])})
        elif any(p // 4 == d // 4 for p in ports):
            contacts.append({"germ": RAW["display"](d),
                             "kind": "different birth port at retained crossing",
                             "selected_ports": [RAW["display"](p) for p in sorted(ports)]})
    return contacts


def verify_transfers(chart, punctures, instructions, kept):
    twins, arrows = chart
    available = set(kept)
    rows = []
    for kind, source, destination, *upper in instructions:
        d, e = pack(source), pack(destination)
        assert d in available
        assert abs(arrows[d]) == abs(arrows[e])
        row = {"kind": kind, "source": source, "target": destination,
               "component": name(arrows, d)}
        if kind == "edge":
            assert twins[d] == e and d not in punctures and e not in punctures
        else:
            assert d ^ 2 == e
            if kind == "over":
                assert d % 2 == 1 and not upper
                row["lower_component"] = name(arrows, (d & ~3))
            else:
                assert kind == "under" and d % 2 == 0
                a = pack(upper[0])
                assert a in available and a // 4 == d // 4 and a % 2 == 1
                assert name(arrows, a) != "I1"
                row.update(upper_stem=upper[0], upper_component=name(arrows, a))
        available.add(e)
        rows.append(row)
    return available, rows


def recorded_punctures(marked):
    return {m["mark"]: set(map(pack, (m["dart_raw"], m["mate_raw"])))
            for m in marked if m["kind"] == "puncture"}


def main():
    chart, feet = WORD["initial_state"]()
    normalized = read("row1_move4_face_replay/receipt.json")["spherogram_endpoint"]
    disk = read("row1_cap2_upper_disk/receipt.json")["full"]
    initial = verify_initial(chart, normalized, disk)
    prepare = read("row1_move16_preparation/word.json")["steps"]
    kept = set(map(pack, GERMS))
    contacts = []
    transfers = []
    total = 0
    for stage, operations in WORD["lineage"]().items():
        for index, (move, marked, signed) in enumerate(operations, 1):
            key = stage, index
            contacts.extend({"level": key, **row} for row in check_fixed(chart, move, kept))
            chart, feet, _ = WORD["advance"](chart, feet, move)
            total += 1
            if signed is not None:
                assert chart == RAW["initial"](signed)
            if marked:
                punctures = recorded_punctures(marked)
                assert len(punctures) == 7
            if stage == "16 preparation" and index <= 3:
                for mark, old, new in prepare[index - 1]["moving_names"]:
                    if mark.startswith("disk-"):
                        assert punctures[mark] == set(map(pack, old))
                        punctures[mark] = set(map(pack, new))
            if key not in TRANSFERS:
                continue
            occupied = set.union(*punctures.values())
            available, rows = verify_transfers(chart, occupied, TRANSFERS[key], kept)
            kept = set(map(pack, RETAIN[key]))
            assert kept <= available
            transfers.append({"level": key, "checked": rows,
                              "retained_germs": RETAIN[key],
                              "puncture_edges": {mark: list(map(RAW["display"], sorted(edge)))
                                                 for mark, edge in sorted(punctures.items())}})
    twins, arrows = chart
    for germ in kept:
        assert name(arrows, germ) == "I0"
    occupied = set.union(*punctures.values())
    assert all(d not in occupied and twins[d] not in occupied for d in kept)
    assert {min(germ, twins[germ]) for germ in kept} == {
        min(d, twins[d]) for d, *_ in feet
    }
    assert total == 132 and len(transfers) == len(TRANSFERS)
    return {
        "task": "SSR-E03ce",
        "initial": initial,
        "operations_checked": total,
        "retained_germ_birth_contacts": contacts,
        "transfers": transfers,
        "terminal_clear_edges": [WORD["show_edge"](twins, d) for d, *_ in feet],
        "input_sha256": WORD["HASHES"] | {
            str(CHECK.relative_to(BASE)): sha256(CHECK.read_bytes()).hexdigest(),
        },
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=1))
