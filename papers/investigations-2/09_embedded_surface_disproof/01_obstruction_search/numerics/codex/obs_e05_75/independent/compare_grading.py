"""Compare the two saved integral outputs without running either engine."""
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re

from replay import group_polynomial


HERE = Path(__file__).resolve().parent
EARLIER = HERE.parents[1] / "obs_e02_75/signed_75.json"
INDEPENDENT = HERE / "results.json"


def main():
    older_receipt, redraw_receipt = EARLIER.read_bytes(), INDEPENDENT.read_bytes()
    older = json.loads(older_receipt)
    newer = json.loads(redraw_receipt)
    kjob = newer["runs"]["redraw_75_kr0"]
    assert older["status"] == "computed" and kjob["status"] == "completed"
    output = kjob["stdout"]
    free_poly, = re.findall(r"^Integral reduced Khovanov Homology\s*:\s*(.+)$", output, re.M)
    knotjob = {(h, q, 0): n for (h, q), n in group_polynomial(free_poly).items() if n}
    for order, poly in re.findall(r"^Torsion of order (\d+)\s*:\s*(.+)$", output, re.M):
        knotjob.update({(h, q, int(order)): n for (h, q), n in group_polynomial(poly).items() if n})
    raw_khoca = older["result"]["raw_reduced_groups"]
    shifts = {}
    for shift in (-1, 0, 1):
        collected = Counter()
        for t, q, order, multiplicity in raw_khoca:
            h = (shift if order else 0) - t
            collected[h, q, order] += multiplicity
        khoca = {key: n for key, n in collected.items() if n}
        disagreements = [
            [*key, knotjob.get(key, 0), khoca.get(key, 0)]
            for key in sorted(knotjob.keys() | khoca.keys())
            if knotjob.get(key, 0) != khoca.get(key, 0)
        ]
        shifts[shift] = {
            "nonzero_khoca_entries": len(khoca),
            "different_entries": len(disagreements),
            "first_eight_differences_h_q_order_knotjob_khoca": disagreements[:8],
        }
    assert shifts[1]["different_entries"] == 0

    def multiplicities(h, q, mirror=False):
        return {
            order: n for (i, j, order), n in sorted(knotjob.items())
            if (i, j) == ((bool(order) - h, -q) if mirror else (h, q))
        }

    result = {
        "khoca_receipt_sha256": sha256(older_receipt).hexdigest(),
        "knotjob_receipt_sha256": sha256(redraw_receipt).hexdigest(),
        "nonzero_knotjob_entries": len(knotjob),
        "nonzero_free_entries": sum(order == 0 for h, q, order in knotjob),
        "nonzero_torsion_entries": sum(order != 0 for h, q, order in knotjob),
        "tested_torsion_shifts": shifts,
        "corrected_conversion_h": {"free": "-t", "torsion": "1-t"},
        "signed_orders_to_multiplicities": [
            {"h": h, "q": q, "groups": multiplicities(h, q)}
            for h, q in ((0, 0), (0, -2), (0, 2), (1, 0), (1, 2))
        ],
        "mirror_orders_to_multiplicities": [
            {"h": 0, "q": q, "groups": multiplicities(0, q, mirror=True)} for q in (0, -2)
        ],
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()

