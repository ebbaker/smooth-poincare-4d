#!/usr/bin/env python3
"""Replay one-variable torsion from a UV=0 differential or curve record."""
import argparse
from collections import Counter, defaultdict
from hashlib import sha256
import importlib.metadata
from itertools import pairwise
import json
from pathlib import Path
import re

from e05_table_row import extract_row
from e07_kh_comparison import WEX_SHA256, source_pd


TABLE_SHA256 = "eaccf7cc9a8fdb7d27d8907a3a8a03c41175fd42ef30a48dd676927e41c22bfa"
ROW_SHA256 = "b51ebe87def552e283e528f093e02d9a11c8b5742e3e10c7ca6a9f107d4a682f"
ROW = Path(__file__).with_name("e34_hanselman_16n68278.txt")


# The three PD rows have positive crossings in the frozen convention.
RIGHT_TREFOIL = [[4, 2, 5, 1], [2, 6, 3, 5], [6, 4, 1, 3]]
# Switching the first crossing of RIGHT_TREFOIL gives a Reidemeister II
# cancellation followed by Reidemeister I. The input has no monogon.
UNKNOT_PD = [[1, 4, 2, 5], *RIGHT_TREFOIL[1:]]
# The closure of (sigma_1 sigma_2)^4 with consistent braid orientation.
TORUS_34 = [
    [16, 12, 1, 11], [1, 7, 2, 6], [12, 8, 13, 7], [13, 3, 14, 2],
    [8, 4, 9, 3], [9, 15, 10, 14], [4, 16, 5, 15], [5, 11, 6, 10],
]


def binary_rank(columns):
    pivots = {}
    for vector in columns:
        while vector:
            high_bit = vector.bit_length() - 1
            if high_bit not in pivots:
                pivots[high_bit] = vector
                break
            vector ^= pivots[high_bit]
    return len(pivots)


def finite_homology(size, differential, modulus):
    """Dimension over F2 of the complex after reduction by U**modulus."""
    if modulus == 0:
        return 0
    columns = [0] * (size * modulus)
    for source, target, power in differential:
        for degree in range(modulus - power):
            row = modulus * target + degree + power
            columns[modulus * source + degree] ^= 1 << row
    return len(columns) - 2 * binary_rank(columns)


def parity_toggle(terms, item):
    if item in terms:
        terms.remove(item)
    else:
        terms.add(item)


def check_uv_square(size, differential):
    outgoing = [[] for _ in range(size)]
    for source, target, u_power, v_power in differential:
        outgoing[source].append((target, u_power, v_power))
    for first in outgoing:
        square = set()
        for middle, u_first, v_first in first:
            for target, u_second, v_second in outgoing[middle]:
                u_power, v_power = u_first + u_second, v_first + v_second
                if not (u_power and v_power):
                    parity_toggle(square, (target, u_power, v_power))
        if square:
            raise ValueError("The reported differential does not square to zero over UV=0")


def normalize_package_result(data):
    """Preserve the package generator names and F2 UV=0 coefficients in JSON."""
    if data["modulus"] != 2:
        raise ValueError("This replay expects characteristic two")
    differential = data.get("differentials", data.get("differential"))
    if not isinstance(differential, dict):
        raise ValueError("Missing the calculator's UV=0 differential")
    return {
        "generators": [[name, *grading] for name, grading in sorted(data["generators"].items())],
        "differentials": [[*ends, coefficient] for ends, coefficient in sorted(differential.items())],
        "hat_ranks": [[*grading, rank] for grading, rank in sorted(data["ranks"].items())],
        "reported_genus": data["seifert_genus"],
    }


def summarize_complex(raw, bound):
    if bound < 0:
        raise ValueError("The torsion bound must be nonnegative")
    names = [name for name, _, _ in raw["generators"]]
    gradings = [(a, m) for _, a, m in raw["generators"]]
    if not names or len(set(names)) != len(names):
        raise ValueError("Expected a nonempty basis of distinct generators")
    number = {name: i for i, name in enumerate(names)}
    terms = set()
    for source_name, target_name, coefficient in raw["differentials"]:
        if coefficient % 2 == 0:
            continue
        source, target = number[source_name], number[target_name]
        a_source, m_source = gradings[source]
        a_target, m_target = gradings[target]
        u_power = max(a_target - a_source, 0)
        v_power = max(a_source - a_target, 0)
        if m_source - m_target != 1 - 2 * u_power:
            raise ValueError("A differential term violates the (Alexander, Maslov) grading")
        parity_toggle(terms, (source, target, u_power, v_power))
    size = len(names)
    check_uv_square(size, terms)
    results = {}
    for variable in ("U", "V"):
        specialization = [
            (source, target, u if variable == "U" else v)
            for source, target, u, v in terms
            if (v == 0 if variable == "U" else u == 0)
        ]
        columns = [0] * size
        for source, target, _ in specialization:
            columns[source] ^= 1 << target
        if size - 2 * binary_rank(columns) != 1:
            raise ValueError("The complex evaluated at the surviving variable = 1 needs one tower")
        dimensions = [finite_homology(size, specialization, j) for j in range(bound + 2)]
        counts = []
        for previous, current in pairwise(dimensions):
            excess = current - previous - 1
            if excess < 0 or excess % 2:
                raise ValueError("Truncation ranks are inconsistent with a free tower")
            counts.append(excess // 2)
        if counts[-1] or any(a < b for a, b in pairwise(counts)):
            raise ValueError("Truncation ranks contradict the proposed torsion bound or multiplicities")
        factors = {
            i + 1: a - b for i, (a, b) in enumerate(pairwise(counts)) if a > b
        }
        results[variable] = {
            "dimensions": dimensions[1:],
            "torsion_multiplicities": factors,
            "order": max(factors, default=0),
        }
    if results["U"] != results["V"]:
        raise ValueError("The two knot Floer specializations disagree")
    hat_columns = [0] * size
    for source, target, u_power, v_power in terms:
        if u_power == v_power == 0:
            hat_columns[source] ^= 1 << target
    graded_columns = defaultdict(list)
    for grading, column in zip(gradings, hat_columns):
        graded_columns[grading].append(column)
    ranks_out = {grading: binary_rank(cols) for grading, cols in graded_columns.items()}
    table = {}
    for (a, m), cols in graded_columns.items():
        dimension = len(cols) - ranks_out[a, m] - ranks_out.get((a, m + 1), 0)
        if dimension:
            table[a, m] = dimension
    supplied = {(a, m): rank for a, m, rank in raw["hat_ranks"] if rank}
    if table != supplied:
        raise ValueError("Bigraded hat ranks disagree with the calculator")
    if max(abs(a) for a, _ in table) != raw["reported_genus"]:
        raise ValueError("The calculator's genus and its hat support disagree")
    return {
        "hat_ranks": [list(grading) + [rank] for grading, rank in sorted(table.items())],
        "seifert_genus": raw["reported_genus"],
        "results": results,
    }


INTEGER = r"-?[0-9]+"
HEIGHT_LIST = rf"\[\s*{INTEGER}(?:\s*,\s*{INTEGER})*\s*\]"
COMPONENT = re.compile(
    rf"\s*,\s*\(\s*(?:(?P<heights>{HEIGHT_LIST})|(?P<center>{INTEGER}))"
    rf"\s*,\s*(?P<grading>{INTEGER})\s*\)\s*(?:\^\s*(?P<copies>[0-9]+))?"
)


def summarize_curve(record, *, knot=True):
    """Read split matchings in the documented Hanselman trivial-local-system format."""
    word = re.match(HEIGHT_LIST, record)
    if word is None:
        raise ValueError("Missing the distinguished arc")
    arc = json.loads(word[0])
    if len(arc) % 2 != 1:
        raise ValueError("The distinguished arc must start on the left and end on the right")
    words = [(arc, 0, 1, False)]
    cursor = word.end()
    while record[cursor:].strip():
        component = COMPONENT.match(record, cursor)
        if component is None:
            raise ValueError(f"Unrecognized closed component at character {cursor}")
        grading = int(component["grading"])
        if component["heights"]:
            heights = json.loads(component["heights"])
            if len(heights) % 2 or len(heights) < 2:
                raise ValueError("A closed component must have a positive even number of intersections")
        else:
            center = int(component["center"])
            heights = [center, center + 1, center, center - 1]
            grading = center - grading
        count = int(component["copies"] or 1)
        if count < 1:
            raise ValueError("A component must have positive multiplicity")
        words.append((heights, grading, count, True))
        cursor = component.end()
    right, left, hat, bigraded = Counter(), Counter(), Counter(), Counter()
    for heights, first_maslov, copies, closed in words:
        for height in heights:
            hat[height] += copies
        maslov = first_maslov
        bigraded[heights[0], maslov] += copies
        next_heights = heights + heights[:1] if closed else heights
        for i, (a, b) in enumerate(pairwise(next_heights)):
            gap = abs(a - b)
            if gap == 0:
                raise ValueError("A reduced matching cannot have a length-zero arrow")
            (left if i % 2 else right)[gap] += copies
            sign = 1 if b > a else -1
            maslov += sign * (1 if i % 2 else 2 * gap - 1)
            if i + 1 < len(heights):
                bigraded[b, maslov] += copies
        if closed and maslov != first_maslov:
            raise ValueError("The Maslov grading on a closed component did not return to its initial value")
    if right != left:
        raise ValueError("The two knot Floer matchings disagree")
    alexander = Counter()
    for (a, m), rank in bigraded.items():
        if knot and bigraded[-a, m - 2 * a] != rank:
            raise ValueError("The knot Floer hat ranks violate conjugation symmetry")
        alexander[a] += rank if m % 2 == 0 else -rank
    factors = dict(sorted(right.items()))
    return {
        "torsion_order": max(right, default=0),
        "torsion_multiplicities": factors,
        "hat_ranks_by_alexander_degree": dict(sorted(hat.items())),
        "hat_ranks_by_alexander_and_maslov_degree": [
            [a, m, rank] for (a, m), rank in sorted(bigraded.items())
        ],
        "seifert_genus": max(abs(a) for a in hat),
        "alexander_polynomial": {a: c for a, c in sorted(alexander.items()) if c},
        "truncation_dimensions": [j + 2 * sum(min(j, e) * n for e, n in factors.items())
                                  for j in (1, 2, 3)],
    }


def published_row(raw):
    """Decode the byte-pinned row, treating a terminal table newline separately."""
    if sha256(raw.removesuffix(b"\n")).hexdigest() != ROW_SHA256:
        raise ValueError("Row 68,278 does not have its verified digest")
    record = raw.removesuffix(b"\n").decode("ascii")
    result = summarize_curve(record)
    if result["alexander_polynomial"] != {0: 1}:
        raise ValueError("The indexed row contradicts the signed diagram's Alexander polynomial")
    if result["torsion_order"] not in (1, 2):
        raise ValueError("The indexed row contradicts the proven target range")
    return {
        "source_url": "https://web.math.princeton.edu/~jh66/CFK_curves/16n-0.txt",
        "table_sha256": TABLE_SHA256,
        "row": 68278,
        "row_sha256_without_lf": ROW_SHA256,
        "signed_pd_sha256": WEX_SHA256,
        "curve_record": record,
        **result,
    }


def controls():
    examples = [
        ("unknot", "[0]", (0, 0, 1)),
        ("right trefoil", "[1, 0, -1]", (1, 1, 3)),
        ("T(3,4)", "[3, 2, 0, -2, -3]", (2, 3, 5)),
        ("unknot plus synthetic closed rectangles", "[0], ([0,1,3,2],0)^2, ([0,-2,-3,-1],0)^2", (2, 3, 17)),
    ]
    checked = {}
    for name, record, (order, genus, rank) in examples:
        result = summarize_curve(record, knot=not name.startswith("unknot plus"))
        assert (result["torsion_order"], result["seifert_genus"]) == (order, genus)
        assert sum(result["hat_ranks_by_alexander_degree"].values()) == rank
        checked[name] = result

    # The free generator and two elementary squares have side lengths 1 and 2.
    raw = {
        "generators": [[0, 0, 0], [1, 0, 0], [2, 1, 1], [3, -1, -1], [4, 0, 0],
                       [5, 0, 0], [6, 2, 3], [7, -2, -1], [8, 0, 2]],
        "differentials": [[1, 2, 1], [1, 3, 1], [2, 4, 1], [3, 4, 1],
                          [5, 6, 1], [5, 7, 1], [6, 8, 1], [7, 8, 1]],
        "hat_ranks": [[0, 0, 4], [1, 1, 1], [-1, -1, 1], [2, 3, 1], [-2, -1, 1], [0, 2, 1]],
        "reported_genus": 2,
    }
    result = summarize_complex(raw, 2)
    assert result["results"]["U"]["dimensions"] == [9, 14, 15]
    assert result["results"]["U"]["torsion_multiplicities"] == {1: 2, 2: 2}

    malformed = {**raw, "differentials": [[1, 4, 1], *raw["differentials"][1:]]}
    try:
        summarize_complex(malformed, 2)
    except ValueError:
        pass
    else:
        raise AssertionError("The grading rejection control unexpectedly passed")
    return checked


def package_receipt():
    from knot_floer_homology import pd_to_hfk

    inputs = [
        ("unknot", UNKNOT_PD, 0), ("right trefoil", RIGHT_TREFOIL, 1),
        ("T(3,4)", TORUS_34, 2), ("signed 16n68278", source_pd(), 2),
    ]
    analyzed = {}
    for name, pd, order_bound in inputs:
        raw = normalize_package_result(pd_to_hfk(pd, prime=2, complex=True))
        summary = summarize_complex(raw, order_bound)
        if name != "signed 16n68278" and summary["results"]["U"]["order"] != order_bound:
            raise ValueError(f"Failed the published torsion order control for {name}")
        if name == "signed 16n68278" and summary["results"]["U"]["order"] == 0:
            raise ValueError("The source knot is nontrivial")
        analyzed[name] = {"pd": pd, "raw_complex": raw, "summary": summary}
    return {"package_version": importlib.metadata.version("knot_floer_homology"),
            "signed_pd_sha256": WEX_SHA256, "analyzed": analyzed}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    routes = parser.add_mutually_exclusive_group(required=True)
    routes.add_argument("--controls", action="store_true")
    routes.add_argument("--primary-table", type=Path)
    routes.add_argument("--published-row", action="store_true")
    routes.add_argument("--complex-json", type=Path)
    routes.add_argument("--package", action="store_true")
    args = parser.parse_args()
    if args.primary_table:
        source_pd()
        extracted = extract_row(args.primary_table)
        if extracted["file_sha256"] != TABLE_SHA256:
            raise ValueError("The entire table does not have its verified digest")
        result = published_row(extracted["curve_record"].encode("ascii"))
    elif args.published_row:
        source_pd()
        result = published_row(ROW.read_bytes())
    elif args.complex_json:
        receipt = args.complex_json.read_bytes()
        data = json.loads(receipt)
        if data["signed_pd_sha256"] != WEX_SHA256:
            raise ValueError("The differential receipt belongs to a different diagram")
        entry = data["analyzed"]["signed 16n68278"]
        if entry["pd"] != source_pd():
            raise ValueError("The literal PD in the differential receipt differs from WEX")
        result = summarize_complex(entry["raw_complex"], 2)
        result["receipt_sha256"] = sha256(receipt).hexdigest()
    elif args.package:
        result = package_receipt()
    else:
        result = controls()
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
