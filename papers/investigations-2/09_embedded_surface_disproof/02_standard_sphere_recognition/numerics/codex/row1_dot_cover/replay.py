"""Lift the closed trefoil word in the meridians of the projected unlink U1,U2."""
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path

SOURCE = Path(__file__).resolve().parents[1] / "row1_lower_strip/receipt.json"


def evaluate(chart):
    cycles = chart["component_entries_by_live_slot"]
    dots = {}
    for component in (1, 2):
        for label, _ in cycles[component]:
            assert label not in dots  # includes self crossings and mutual ones
            dots[label] = component
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    level = 0
    polynomial = Counter()
    visits, reduced = [], []
    for label, slot in cycles[3]:
        if label not in dots or slot % 2:
            continue
        component, sign = dots[label], signs[label]
        visits.append([label, slot, component, sign, level])
        letter = component * sign
        if reduced and reduced[-1] == -letter:
            reduced.pop()
        else:
            reduced.append(letter)
        if component == 2:
            level += sign
        else:
            polynomial[level] += sign
    while len(reduced) > 1 and reduced[0] == -reduced[-1]:
        reduced = reduced[1:-1]
    assert level == 0 and sum(polynomial.values()) == 0
    support = sorted(k for k,v in polynomial.items() if v)
    return dict(start=cycles[3][0], visits=visits, reduced_cyclic_word=reduced,
                coefficients=sorted(polynomial.items()), support_span=support[-1]-support[0])


if __name__ == "__main__":
    endpoint = json.loads(SOURCE.read_bytes())
    records = [evaluate(endpoint[key]) for key in
               ("chart_in_raw_slots_and_inherited_printed_arrows",
                "chart_in_normalized_slots_and_inherited_printed_arrows")]
    for record in records:
        assert record["coefficients"] == [(-1,-1),(0,0),(1,1)]
        assert record["support_span"] == 2
    print(json.dumps(dict(task="SSR-E03co", baseline="31ec30b9b93e",
                          source_sha256=sha256(SOURCE.read_bytes()).hexdigest(),
                          raw=records[0], normalized=records[1]), indent=2))

