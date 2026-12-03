"""CERT-E12a: primitive integer pants weights on the 22 native residuals."""

from collections import Counter, defaultdict
import json
from math import gcd
import resource
import sys
import time

from e01_rows import TERMINALS, sign_string
from e06_pants_weights import affine_weights, minimum_cost, row_schedules
from e11_exposed import collect_cuffs, components, make_pants, match_cuffs, reverse


ORDERS = {"ABAABA", "ABABAB", "BABABA"}
POSITIVE = (
    (1, ("+H", "+U", "-H", "-V")),
    (2, ("+U", "-V")),
    (2, ("+U", "+U", "-V", "-V")),
)
NEGATIVE = (
    (1, ("+U", "-V"), "E08"),
    (1, ("+U", "+U", "-V", "-V"), "E08"),
    (0, ("+H", "+U", "+U", "-H", "-U", "-V"), "E11"),
    (0, ("+H", "+U", "+V", "-H", "-V", "-V"), "E11"),
)
LIMITS = {"complete_pairings": 250_000, "pairing_nodes": 3_000_000}


def rss_bytes():
    rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    return rss if sys.platform == "darwin" else 1024 * rss


class PairingCounter(Counter):
    """Keep E11's per-weight counters while enforcing the global E12 limits."""

    def __init__(self, total, started):
        super().__init__()
        self.total = total
        self.started = started

    def __setitem__(self, key, value):
        count = self.total[key] + value - self[key]
        if count > LIMITS[key]:
            raise RuntimeError(f"E12 {key} cap")
        if key == "pairing_nodes" and count % 256 == 1:
            if time.monotonic() - self.started >= 60:
                raise RuntimeError("E12 time cap")
            if rss_bytes() > 96 * 1024**2:
                raise RuntimeError("E12 working-data cap")
        self.total[key] = count
        super().__setitem__(key, value)


def primitive_coefficients():
    for q in range(3):
        for p in range(-2, 3):
            if gcd(abs(p), q) == 1 and (q or p > 0):
                yield p, q


def all_inverse_pairs(counts):
    return all(counts["+" + name] == counts["-" + name] for name in "HUV")


def classify(genus, boundary):
    counts = Counter(boundary)
    if all_inverse_pairs(counts):
        return {"status": "automatic_inverse_pairs"}

    for known_genus, known_boundary in POSITIVE:
        if known_genus > genus:
            continue
        for orientation in (known_boundary, reverse(known_boundary)):
            subset = Counter(orientation)
            if subset <= counts and all_inverse_pairs(counts - subset):
                return {
                    "status": "positive_from_E08",
                    "certificate_genus": known_genus,
                    "certificate_boundary": orientation,
                }

    for known_genus, known_boundary, packet in NEGATIVE:
        if genus <= known_genus and boundary in (known_boundary, reverse(known_boundary)):
            return {"status": f"negative_from_{packet}", "certificate_genus": known_genus}
    return {"status": "new_test"}


def main():
    started = time.monotonic()
    counts = Counter()
    inventory = defaultdict(set)
    examples = {}
    rows = []
    for order, signs, mask in row_schedules(TERMINALS[1, 1]):
        if order not in ORDERS:
            continue
        forms = affine_weights(order, signs, mask)
        minimum, _, _, _ = minimum_cost(forms)
        if minimum < 3:
            continue
        row = (order, sign_string(signs), sign_string(mask))
        rows.append(row)
        for p, q in primitive_coefficients():
            counts["tested_weights"] += 1
            weights = [a * p + b * q for a, b in forms]
            if not 1 <= sum(map(abs, weights)) <= 8:
                continue
            counts["used_weights"] += 1
            pants, final = make_pants(order, signs, weights)
            exposed, groups = collect_cuffs(pants, final, mask)
            for matching in match_cuffs(groups, PairingCounter(counts, started)):
                for key, members in components(exposed, matching):
                    counts["components"] += 1
                    genus, boundary = key
                    if not boundary or genus > 2 or len(boundary) > 8:
                        counts["omitted_occurrences"] += 1
                        counts["omitted_closed"] += not boundary
                        counts["omitted_genus"] += genus > 2
                        counts["omitted_cuffs"] += len(boundary) > 8
                        continue
                    inventory[key].add(row)
                    examples.setdefault(key, (row, p, q, weights, matching, members))

    assert Counter(row[0] for row in rows) == {"ABAABA": 6, "ABABAB": 8, "BABABA": 8}
    assert counts["tested_weights"] == 176
    assert set().union(*inventory.values()) == set(rows)
    result = {
        "counts": dict(sorted(counts.items())),
        "rows": sorted(rows),
        "components": [
            {"genus": g, "boundary": boundary, "rows": sorted(members),
             "example": examples[g, boundary], **classify(g, boundary)}
            for (g, boundary), members in sorted(inventory.items())
        ],
    }
    output = json.dumps(result, separators=(",", ":"))
    if time.monotonic() - started >= 60 or rss_bytes() > 96 * 1024**2:
        raise RuntimeError("E12 final time or working-data cap")
    if len(output.encode()) + 1 > 1024**2:
        raise RuntimeError("E12 output cap")
    print(output)
    print(f"elapsed_s={time.monotonic() - started:.4f} peak_rss_bytes={rss_bytes()}", file=sys.stderr)


if __name__ == "__main__":
    main()
