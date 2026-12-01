"""Close the two material arcs on opposite faces of the move-4 disk."""
from hashlib import sha256
import json
from pathlib import Path
import runpy

BASE = Path(__file__).resolve().parents[1]
source = BASE / "row1_move4_face_replay/receipt.json"
disk_source = BASE / "row1_cap2_upper_disk/receipt.json"
between = runpy.run_path(str(BASE / "row1_dot_collars/replay.py"))["between"]


def main():
    chart = json.loads(source.read_bytes())["spherogram_endpoint"]
    dot, rim, trefoil, _ = [list(map(tuple, cycle)) for cycle in chart["component_entries_by_live_slot"]]
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    dome = json.loads(disk_source.read_bytes())["full"]["witnesses"][0]
    assert [p["sign"] for p in dome["punctures"]] == [-1,-1,1,1,-1,1,-1]
    # Open edges, so include the impending visit at the initial point and
    # the preceding visit at the terminal point.
    alpha = between(dot, (6,0), (13,0))
    positive_m = between(trefoil, (20,3), (46,0))
    collar_a = between(rim, (4,0), (11,1))
    collar_m = between(rim, (46,1), (3,3))
    contacts = []
    for label_a, path_a in [("material", alpha), ("collar", collar_a)]:
        for label_m, path_m in [("material", positive_m), ("collar", collar_m)]:
            for a in path_a:
                for b in path_m:
                    if a[0] == b[0]:
                        assert a != b
                        contacts.append([label_a, label_m, a, b, signs[a[0]]])
    assert {a[0] for _, _, a, _, _ in contacts} == {5, 17, 45, 0, 11}
    # At 11 the m collar is further inside the +normal lobe. Both alpha
    # traversals go underneath it, first along the strand, then back on D^-.
    spoke_correction = -signs[11]
    under = sum(e for _,_,a,_,e in contacts if a[1] % 2 == 0) + spoke_correction
    over = sum(e for _,_,a,_,e in contacts if a[1] % 2)
    assert under == over == 1
    return dict(task="SSR-E03cn", baseline="31ec30b9b93e",
                sources={p.parent.name:sha256(p.read_bytes()).hexdigest() for p in (source,disk_source)},
                negative_dot_material=alpha, positive_trefoil_material=positive_m,
                dot_collar_intermediate_entries=collar_a, trefoil_collar_intermediate_entries=collar_m,
                distinct_branch_contacts=contacts, crossing_11_spoke_sign=spoke_correction,
                oriented_linking=under)


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))

