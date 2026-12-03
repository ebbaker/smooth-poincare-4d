"""B41. Freeze the second outside m portal and lifted R access before link tests."""

from fractions import Fraction
import json

from physical_freeze import HERE, convert, freeze, pin, rotate


PARENT = "541f32ad3784c65f53a1b332c4d1c04b8c9e2b1bddab355f4cc4f0b1e5c6e486"
M_EDGE = [[112, 1], [146, 1]]


def build():
    previous = pin(HERE / "physical_R_freeze.json", PARENT)
    record = freeze("R", portal_keys=(1522,), task="SP4-M2C B41")
    for key in ("stations", "edge_subdivisions", "based_after", "feet", "framings",
                "common_geometry_sha256", "parallel", "stationary"):
        # The pin is JSON. The freshly constructed record also contains tuples.
        assert json.loads(json.dumps(record[key])) == previous[key]
    edge, = [row for row in previous["edge_subdivisions"] if row["old_edge"] == M_EDGE]
    visits = [(Fraction(*hi), dart) for _, hi, (_, dart) in edge["segments"][:-1]]
    assert [v for _, (v, _) in visits] == [153, 152, 151, 150, 1521, 1520, 1519,
                                           1518, 1522, 1523, 1524, 1525]
    assert [x for x, _ in visits] == ([Fraction(i, 5) for i in range(1, 5)] +
                                      [Fraction(i, 45) for i in range(37, 45)])
    # Compare both incident darts of every visit with their common high reference.
    # Undo the old selected switch first. Two successive quarter turns would
    # reverse the attaching slots even at a crossing with the correct writhe.
    for name, case in record["cases"].items():
        old = previous["cases"][name]
        old_switches = set(old["switches"])
        new_switches = set(case["switches"])
        assert old_switches - new_switches == set(range(1518, 1522))
        assert new_switches - old_switches == set(range(1522, 1526))
        words = case["full_chart"]["component_entries_by_live_slot"]
        for old_word, word in zip(old["full_chart"]["component_entries_by_live_slot"], words, strict=True):
            for dart, current in zip(old_word, word, strict=True):
                high = rotate(tuple(dart), -1) if dart[0] in old_switches else tuple(dart)
                assert tuple(current) == convert(high, new_switches)
        wh = case["outward_low_visits"]
        assert json.loads(json.dumps(wh[0])) == old["outward_low_visits"][0]
        assert [row[0] for row in wh[1] if row[2][0][0] == (112, 1)] == [1525]
    return dict(**record, R39_file_sha256=PARENT, outside_m_edge=M_EDGE,
                ordered_m_arrivals=[dict(label=dart[0], parameter=str(t)) for t, dart in visits],
                support_intervals_over_180=[[147, 161], [163, 177]])


if __name__ == "__main__":
    print(json.dumps(build(), separators=(",", ":")))
