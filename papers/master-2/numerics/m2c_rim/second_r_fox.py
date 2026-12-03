"""E50 based integral Fox and intact Goeritz determinants at the second R access."""

from math import gcd
import json

import integer_r_fox as fox
import physical_determinants as boards


PINS = {
    "second_r_freeze.json": "b07620766095e6ec3b0af1fb19659fc0968b74f100b2dbf22c3fafe309aa8404",
    "integer_r_fox.json": "1e416e9e6a7604737bfbd2ea5c0130e83ff8cd1d55c95a8e3bfb1c8307fa1127",
}


def read_input(filename):
    return boards.read_pin(fox.HERE / filename, PINS[filename])


def measure_intact(freeze):
    intact = {}
    for n, name in fox.CONTROLS.items():
        case = freeze["cases"][name]
        chart = case["full_chart"]
        assert boards.digest(chart) == case["full_chart_sha256"]
        cycles = boards.validate_chart(chart, 6)
        copy = fox.gate_walks(cycles[3])[0]
        assert cycles[3][cycles[3].index(copy[0]) - 1] == (145, 1)
        assert fox.successor_map((cycles[3],))[copy[-1]] == (142, 0)
        intact[n] = {}
        for key, slots in fox.GLUINGS.items():
            projected = fox.projection(cycles, slots)
            k_labels = {label for label, _ in projected[-1]}
            assert all(k_labels.intersection(label for label, _ in cycle)
                       for cycle in projected[:-1]), (n, key)
            assert fox.MARK in projected[-1]
            direct_fox = fox.original_determinant(projected)
            checkerboards = boards.measure(cycles, slots)
            assert direct_fox["crossings"] == checkerboards["crossings"]
            assert direct_fox["determinant"] == checkerboards["determinant"], (n, key)
            intact[n][key] = dict(chart_sha256=case["full_chart_sha256"], cycles=projected,
                                  direct_fox=direct_fox, goeritz=checkerboards)
    return intact


def measure_exterior(intact, key, earlier_sha256):
    rows, columns, _, boundary_edges = fox.exterior(intact[0][key]["cycles"])
    exterior_sha256 = fox.digest(rows)
    assert exterior_sha256 != earlier_sha256, key
    fixed_ends = fox.outside_ends(boundary_edges)
    remaining, reduced_columns, pivots = fox.reduce_units(rows, columns, reserved=range(10))
    assert reduced_columns[:10] == list(range(10))
    controls = {}
    for n, measurements in intact.items():
        case = measurements[key]
        exterior_rows, exterior_columns, walks, edges = fox.exterior(case["cycles"])
        assert exterior_rows == rows and exterior_columns == columns, (n, key)
        assert fox.outside_ends(edges) == fixed_ends, (n, key)
        transfer = fox.crossing_action(walks)
        assert transfer == fox.transfer_at_parity(n % 2, n), (n, key)
        combined = fox.dense([*remaining.values(), *fox.gluing_rows(transfer)], reduced_columns)
        minors = fox.all_minors(combined)
        assert gcd(*minors) == case["direct_fox"]["determinant"], (n, key)
        controls[n] = dict(chart_sha256=case["chart_sha256"], direct_fox=case["direct_fox"],
                           goeritz=case["goeritz"], local_walks=walks,
                           outward_boundary_edges=edges, local_transfer=transfer,
                           reduced_maximal_minors=minors)

    # The shared coefficient routine takes every signed minor, including when the
    # constant matrix is singular. It verifies zero slopes and a positive gcd.
    parities = {parity: fox.coefficients(remaining, reduced_columns, parity) for parity in (0, 1)}
    for n, case in controls.items():
        affine = parities[n % 2]["maximal_minors"]
        assert [constant + n * slope for constant, slope in affine] == case["reduced_maximal_minors"]
    return dict(controls=controls, positive_k_mark_after=fox.MARK, fixed_outside_ends=fixed_ends,
                exterior_rows=len(rows), exterior_columns=len(columns), exterior_sha256=exterior_sha256,
                previous_exterior_sha256=earlier_sha256, integral_unit_pivots=len(pivots),
                pivots_sha256=fox.digest(pivots), reduced_columns=reduced_columns,
                remaining_exterior_rows=list(remaining), parities=parities)


def main():
    intact = measure_intact(read_input("second_r_freeze.json"))
    previous = read_input("integer_r_fox.json")["gluings"]
    gluings = {key: measure_exterior(intact, key, previous[key]["exterior_sha256"])
               for key in fox.GLUINGS}
    comparison = {}
    for parity in (0, 1):
        d = gluings["drilled"]["parities"][parity]["determinantal_divisor"]
        e = gluings["U1-deleted"]["parities"][parity]["determinantal_divisor"]
        comparison[parity] = dict(d=d, e=e, d_minus_twice_e=d - 2 * e, passes=d == 2 * e)
    result = dict(task="SP4-M2C E50", inputs=PINS, gluings=gluings, comparison=comparison)
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
