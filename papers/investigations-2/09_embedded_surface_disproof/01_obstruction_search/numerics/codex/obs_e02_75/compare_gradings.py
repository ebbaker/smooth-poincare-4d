"""Reconcile saved raw khoca and KnotJob polynomials, with no new calculation."""

from collections import Counter
import hashlib
import json
from pathlib import Path
import re


HERE = Path(__file__).resolve().parent
TERMS = re.compile(r"(?:(\d+) ?)?(?:t(?:\^(-?\d+))? ?)?(?:q(?:\^(-?\d+))?)?")


def parse_knotjob(stdout):
    groups = Counter()
    observed_orders = set()
    for line in stdout.splitlines():
        title, _, polynomial = line.partition(" : ")
        if title == "Integral reduced Khovanov Homology":
            order = 0
        elif match := re.fullmatch(r"Torsion of order (\d+)", title):
            order = int(match[1])
        else:
            continue
        assert order not in observed_orders
        observed_orders.add(order)
        for term in polynomial.split(" + "):
            match = TERMS.fullmatch(term)
            assert match and term
            multiplicity = int(match[1] or 1)
            h = int(match[2] or ("1" if "t" in term else "0"))
            q = int(match[3] or ("1" if "q" in term else "0"))
            groups[h, q, order] += multiplicity
    assert 0 in observed_orders and 2 in observed_orders
    return groups


def digest(data):
    return hashlib.sha256(data).hexdigest()


def main():
    khoca = (HERE / "signed_75.json").read_bytes()
    knotjob = (HERE.parent / "obs_e05_75/independent/results.json").read_bytes()
    khoca_result = json.loads(khoca)["result"]
    knotjob_result = json.loads(knotjob)["runs"]["redraw_75_kr0"]
    assert knotjob_result["status"] == "completed"

    raw = Counter()
    for t, q, order, multiplicity in khoca_result["raw_reduced_groups"]:
        raw[t, q, order] += multiplicity
    assert min(raw.values()) >= 0
    terminal = Counter()
    for m, t, q, order in re.findall(
        r"(\d*)t\^(-?\d+)q\^(-?\d+)(?:\[(\d+)\])?",
        json.loads(khoca)["terminal_output"],
    ):
        terminal[int(t), int(q), int(order or 0)] += int(m or 1)
    assert +raw == terminal

    confirmed = parse_knotjob(knotjob_result["stdout"])
    differences = {}
    for shift in (-1, 0, 1, 2):
        normalized = Counter({
            (-t + (shift if order else 0), q, order): m
            for (t, q, order), m in terminal.items()
        })
        differences[str(shift)] = {
            "above_knotjob_count": len(normalized - confirmed),
            "below_knotjob_count": len(confirmed - normalized),
        }
        assert (normalized == confirmed) == (shift == 1)

    mirror = Counter({
        ((1 if order else 0) - h, -q, order): m
        for (h, q, order), m in confirmed.items()
    })
    print(json.dumps({
        "khoca_receipt_sha256": digest(khoca),
        "knotjob_receipt_sha256": digest(knotjob),
        "free_grades": sum(order == 0 for _, _, order in confirmed),
        "torsion_grades": sum(order != 0 for _, _, order in confirmed),
        "torsion_summands": sum(m for (_, _, order), m in confirmed.items() if order),
        "differences_by_torsion_degree_offset": differences,
        "signed_groups_h_q_d_m": sorted([*grade, m] for grade, m in confirmed.items()),
        "mirror_groups_in_requested_gradings_h_q_d_m": sorted(
            [*grade, m] for grade, m in mirror.items() if grade[:2] in {(0, 0), (0, -2)}
        ),
    }, indent=2))


if __name__ == "__main__":
    main()
