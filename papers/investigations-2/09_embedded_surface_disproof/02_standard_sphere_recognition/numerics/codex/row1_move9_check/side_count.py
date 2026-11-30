"""Count signed I0–gamma_u visits on the fixed second side of move 9."""

from hashlib import sha256
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
PRODUCER = BASE / "row1_move9_faces/word.json"
INDEPENDENT = HERE / "receipt.json"
START_ENTRY = (35, 0)  # The visit leaving by 35.2 along I0.
END_ENTRY = (25, 1)    # The visit reached at 25.1 along I0.


def chart_records(chart):
    labels = chart["crossing_labels"]
    visits = [list(map(tuple, row)) for row in chart["component_entries_by_live_slot"]]
    pd = dict(zip(labels, chart["pd"], strict=True))
    entries = {c: {} for c in labels}
    for i, component in enumerate(visits):
        for entry, following in zip(component, component[1:] + component[:1], strict=True):
            c, slot = entry
            d, next_slot = following
            assert pd[c][(slot + 2) % 4] == pd[d][next_slot]
            assert slot not in entries[c]
            entries[c][slot] = i
    signs = {}
    for c, strands in entries.items():
        assert set(strands) in ({0, 1}, {0, 3})
        signs[c] = 1 if 3 in strands else -1
    assert [signs[c] for c in labels] == chart["crossing_signs"]
    return visits, entries, signs


def trace(chart, projection):
    visits, entries, signs = chart_records(chart)
    assert (15, 35, 0) in projection and (1, 25, 0) in projection
    i0 = visits[0]
    start, end = i0.index(START_ENTRY), i0.index(END_ENTRY)
    interior = (i0 + i0)[start + 1:start + (end - start) % len(i0)]
    assert {c for _, c, _ in projection}.isdisjoint(c for c, _ in interior)
    assert set(entries[35].values()) <= {0, 1} and set(entries[25].values()) <= {0, 1}
    mixed = [(c, signs[c], "over" if slot % 2 else "under") for c, slot in i0
             if set(entries[c].values()) == {0, 3}]
    by_crossing = {row[0]: row for row in mixed}
    arc = [by_crossing[c] for c, _ in interior if c in by_crossing]
    over, under = (sum(sign for _, sign, height in arc if height == side) for side in ("over", "under"))
    return dict(interior_i0_visits=interior, signed_side_crossings=arc, side_sum=over + under,
                i0_over_gamma_sum=over, i0_under_gamma_sum=under,
                all_i0_gamma_crossings=sorted(mixed), whole_link_sum=sum(sign for _, sign, _ in mixed))


def main():
    word_bytes, replay_bytes = PRODUCER.read_bytes(), INDEPENDENT.read_bytes()
    prod = json.loads(word_bytes)["certificate"]["levels"]
    checked = json.loads(replay_bytes)["levels"]
    levels = []
    for i, (produced, independent) in enumerate(zip(prod, checked, strict=True)):
        proj = [tuple(row) for row in independent["stage_to_normalized_chart"]]
        assert proj == [tuple(row) for row in produced["pure_projection"]["stage_to_normalized_chart"]]
        assert independent["saved_pure_move"] == 8
        report = trace(independent["normalized_chart"], proj)
        assert report == trace(produced["endpoint_normalized"], proj)
        assert report["whole_link_sum"] == 2
        levels.append(dict(level=i, **report))
    assert len(levels) == 8 and levels[-1]["signed_side_crossings"] == [
        (40, 1, "under"), (39, 1, "over")]
    return dict(task="SSR-E03an", input_sha256={
        str(p.relative_to(BASE)): sha256(b).hexdigest()
        for p, b in [(PRODUCER, word_bytes), (INDEPENDENT, replay_bytes)]}, levels=levels)


if __name__ == "__main__":
    print(json.dumps(main(), indent=1))
