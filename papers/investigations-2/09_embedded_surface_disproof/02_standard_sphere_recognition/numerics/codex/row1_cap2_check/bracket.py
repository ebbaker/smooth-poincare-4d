"""Exact delta-zero Kauffman bracket for the marked #75 cap-2/core pair."""
from collections import Counter
from hashlib import sha256
from importlib import util
from importlib.metadata import version
from math import isqrt
from pathlib import Path
from time import monotonic
import json
import resource

from spherogram import Link
from spherogram.links.bands.core import Band, add_one_band, normalize_crossing_labels


HERE = Path(__file__).resolve().parent
LIFT_PATH = HERE.parent / "row1_joint_band/replay.py"


def load_lift():
    spec = util.spec_from_file_location("row1_joint_band_replay", LIFT_PATH)
    module = util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def determinant(pd):
    """Compute the bracket in Z[A]/(A^4+1) with delta zero."""
    assert pd and len(pd) <= 12
    n = len(pd)
    edges = Counter(edge for row in pd for edge in row)
    assert len(edges) == 2 * n and set(edges.values()) == {2}
    labels = {edge: i for i, edge in enumerate(sorted(edges))}
    crossings = [tuple(labels[e] for e in row) for row in pd]
    histogram = Counter()
    for state in range(1 << n):
        parents = list(range(2 * n))

        def root(k):
            while parents[k] != k:
                parents[k] = parents[parents[k]]
                k = parents[k]
            return k

        circles = 2 * n
        for c, (a, b, d, e) in enumerate(crossings):
            smoothing = ((a, e), (b, d)) if (state >> c) & 1 else ((a, b), (d, e))
            for x, y in smoothing:
                left, right = root(x), root(y)
                if left != right:
                    parents[left] = right
                    circles -= 1
        if circles == 1:
            histogram[n - 2 * state.bit_count()] += 1

    coefficients = [0, 0, 0, 0]
    for power, count in histogram.items():
        quotient, remainder = divmod(power, 4)
        coefficients[remainder] += count * (-1 if quotient % 2 else 1)
    c0, c1, c2, c3 = coefficients
    assert c0 * (c1 - c3) + c2 * (c1 + c3) == 0
    norm_sq = sum(c * c for c in coefficients)
    answer = isqrt(norm_sq)
    assert answer * answer == norm_sq
    return dict(
        crossings=n,
        states=1 << n,
        one_circle_states=sum(histogram.values()),
        one_circle_state_exponents=dict(sorted(histogram.items())),
        cyclotomic_coefficients=coefficients,
        modulus_squared=norm_sq,
        absolute_link_determinant=answer,
    )


def reconstruct():
    lift = load_lift()
    joint = lift.literal_joint()
    normalize_crossing_labels(joint)
    _, movie_inputs, bands, pure_outputs = lift.movie.certified_inputs()
    routes = list(lift.band_lifts(joint, movie_inputs[0], bands[0]))
    shortest_length = min(len(route) for route, _, _ in routes)
    (shortest, faces, heights), = [item for item in routes if len(item[0]) == shortest_length]
    band = Band([tuple(lift.dart_id(dart)) for dart in shortest], heights, bands[0].num_twist)
    full = add_one_band(joint, band)
    witness = lift.movie.band_witness(joint, band, full)
    core_slot, = [
        i for i, (source, _) in enumerate(witness["output_component_sources_and_arrow_multipliers"])
        if source == 1
    ]
    assert len(full.crossings) == 39 and core_slot == 2
    (mapping, _), = lift.projection_maps(pure_outputs[0], full, core_slot)
    chart = lift.chart_record(mapping, core_slot, full)
    pure_slot, = [i for i, (image, _) in enumerate(chart["component_map"]) if image == 1]
    assert pure_slot == 1
    stage_file = lift.movie.HERE / "stage_1.json"
    stage = json.loads(stage_file.read_bytes())
    second_stage_file = lift.movie.HERE / "stage_2.json"
    sub = full.sublink([1, 2])
    signs = [crossing.sign for crossing in sub.crossings
             if len(set(crossing.strand_components)) == 2]
    assert sum(signs) == 0 and sub.linking_number() == 0
    cap, core = (sub.sublink(i) for i in (0, 1))
    assert len(sub.crossings) == 12 and len(core.crossings) == 3
    assert {crossing.sign for crossing in core.crossings} == {1}
    return sub, {
        "source_hashes": {str(file.relative_to(HERE.parent)) if file.is_relative_to(HERE.parent) else file.name: digest(file)
                          for file in (LIFT_PATH, stage_file, second_stage_file, lift.movie.ARCHIVE,
                                       lift.collar.HERE / "joint_pd.json", lift.collar.HERE / "replay.json")},
        "band_slots": band.cs_along_top,
        "band_strand_under_band": heights,
        "band_twist": band.num_twist,
        "simple_paths": len(routes),
        "shortest_path_length": shortest_length,
        "band_faces": faces,
        "core_slot": core_slot,
        "full_output_crossings": len(full.crossings),
        "full_linking_matrix": full.linking_matrix(),
        "pure_chart_to_full": chart,
        "initial_pure_cap_component_slot": pure_slot,
        "pure_input_genealogy": {
            "first_certificate": stage["input"]["bands"][0]["spec"],
            "second_certificate": stage["input"]["bands"][1]["spec"],
        },
        "mixed_signs": signs,
        "signed_linking_number": int(sub.linking_number()),
        "cap_self_crossings": len(cap.crossings),
        "core_self_crossings": len(core.crossings),
        "ordered_sublink_pd": sub.PD_code(),
    }


def run():
    started = monotonic()
    pair, record = reconstruct()
    cases = {
        "positive_hopf": (Link(braid_closure=[1, 1]).PD_code(), 2),
        "right_trefoil": (Link(braid_closure=[1, 1, 1]).PD_code(), 3),
        "split_unlink": ([(0, 0, 1, 1), (2, 2, 3, 3)], 0),
    }
    controls = {}
    for name, (diagram, expected) in cases.items():
        result = determinant(diagram)
        assert result["absolute_link_determinant"] == expected
        controls[name] = dict(pd=diagram, **result)
    answer = determinant(pair.PD_code())
    return {
        "baseline": "3d3099cedac4",
        "spherogram": version("spherogram"),
        "snappy": version("snappy"),
        "reconstruction": record,
        "controls": controls,
        "pair": answer,
        "elapsed_seconds": round(monotonic() - started, 6),
        "darwin_peak_rss_bytes": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=1))

