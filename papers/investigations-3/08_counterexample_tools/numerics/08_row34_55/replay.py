"""Reconstruct the frozen oriented #55 common filling and framed core."""

import argparse
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import random
import resource
import signal
import sys
from time import monotonic

import snappy
import sympy
from spherogram.links.bands.core import Band, add_one_band


HERE = Path(__file__).resolve().parent
ARCHIVE = HERE.parent / "03_ribbonlinks"
EXPECTED = "7d7ddd741170f8b909762c1ce1e46cd80848db3b13e6b7c13240cbc484ec509d"
MERIDIAN = (1, 0)
LONGITUDE = (0, 1)
RECIPIENT_MU = (-1, 1)
RECIPIENT_LAMBDA = (-1, 0)


def need(test, reason):
    if not test:
        raise ValueError(reason)
    if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss >= 2 * 1024**3:
        raise MemoryError("Working-set bound reached")


def determinant(matrix):
    return matrix[0][0] * matrix[1][1] - matrix[0][1] * matrix[1][0]


def peripheral_matrices(iso):
    return [[[int(a[i, j]) for j in range(2)] for i in range(2)] for a in iso.cusp_maps()]


def image(matrix, v):
    return tuple(sum(matrix[i][j] * v[j] for j in range(2)) for i in range(2))


def match(left, right, acceptable, label, result):
    attempts = []
    result[label] = attempts
    for mode in ("given", "canonical retriangulation", "canonical subdivision"):
        a, b = left.copy(), right.copy()
        try:
            if mode == "canonical retriangulation":
                a, b = a.canonical_retriangulation(), b.canonical_retriangulation()
            elif mode == "canonical subdivision":
                a.canonize()
                b.canonize()
            exact = a.isomorphisms_to(b)
            record = {"method": mode, "left": a.triangulation_isosig(ignore_orientation=False),
                      "right": b.triangulation_isosig(ignore_orientation=False), "maps": []}
            attempts.append(record)
            for iso in exact:
                perm = tuple(iso.cusp_images())
                matrices = peripheral_matrices(iso)
                accepted = acceptable(perm, matrices)
                record["maps"].append({"permutation": perm, "matrices": matrices, "accepted": accepted})
                if accepted:
                    return matrices
        except (RuntimeError, ValueError) as exc:
            attempts.append({"method": mode, "error": repr(exc)})
    raise ValueError(f"No eligible exact combinatorial map in {label}")


def group_witness(manifold):
    simplified = manifold.fundamental_group()
    raw = manifold.fundamental_group(simplify_presentation=False)
    return {"homology": str(manifold.homology()),
            "generators": simplified.generators(), "relators": simplified.relators(),
            "peripheral": simplified.peripheral_curves(),
            "simplification_moves": simplified._word_moves(),
            "unsimplified_generators": raw.generators(), "unsimplified_relators": raw.relators(),
            "unsimplified_peripheral": raw.peripheral_curves()}


def exponents(word, gens):
    return [sum(1 if c == g else -1 if c == g.upper() else 0 for c in word) for g in gens]


def marked_abelianization(manifold, marked_meridians):
    group = manifold.fundamental_group()
    gens = group.generators()
    rels = [exponents(word, gens) for word in group.relators()]
    peripheral = [[exponents(w, gens) for w in pair] for pair in group.peripheral_curves()]
    mu = [[int(val) for val in sympy.Matrix([slope]) * sympy.Matrix(peripheral[i])]
          for i, slope in enumerate(marked_meridians)]
    matrix = sympy.Matrix(rels + mu)
    evaluations = []
    for i in range(len(mu)):
        rhs = sympy.Matrix([0] * len(rels) + [int(j == i) for j in range(len(mu))])
        solution = matrix.gauss_jordan_solve(rhs)[0]
        need(all(val.is_Integer for val in solution), "Nonintegral marked homomorphism")
        evaluations.append([int(val) for val in solution])
    return {"generators": gens, "relations": rels, "peripheral_words": group.peripheral_curves(),
            "marked_meridian_rows": mu, "dual_evaluations": evaluations,
            "peripheral_coordinates": [[[sum(a*b for a, b in zip(row, dual)) for dual in evaluations]
                                         for row in pair] for pair in peripheral]}


def fill(manifold, assignments, label, result, permanently=True):
    slots = result["fillings"]
    need(len(slots) < 8, "Prescribed filling bound reached")
    entry = {"label": label, "slopes": assignments}
    slots.append(entry)
    other = manifold.copy()
    for cusp, slope in assignments:
        other.dehn_fill(slope, cusp)
    if permanently:
        other = other.filled_triangulation()
    entry.update(num_cusps=other.num_cusps(), homology=str(other.homology()),
                 isosig=other.triangulation_isosig(ignore_orientation=False))
    print(f"{label}: {entry['homology']}", flush=True)
    return other


def run(out, initial_partial=None):
    path = ARCHIVE / "row_34_result.json"
    data = path.read_bytes()
    need(sha256(data).hexdigest() == EXPECTED, "Frozen input digest mismatch")
    raw = json.loads(data)
    benchmark = json.loads((ARCHIVE / "row_05_control.json").read_bytes())
    legacy = benchmark["archived_friend"]
    need(benchmark["geodesics"] == 94 and legacy == benchmark["replayed_friend"]
         and legacy["S3_slopes"][0] - legacy["m_longitude"][0] == 1
         and legacy["m_unknot"], "Row-5 archived search calibration mismatch")
    fiftyfive = next(row for row in raw["friends"] if row["index"] == 55)
    eightyfour = next(row for row in raw["friends"] if row["index"] == 84)
    need(eightyfour["S3_slopes"][0] - eightyfour["m_longitude"][0] == 2,
         "Row-34 #84 witness does not match the archived +2 control")
    need(fiftyfive["word"] == "aGCHgAhegEHaGhc", "Unexpected geodesic word")
    out["controls"] = {"row5": legacy, "row34_84_witness_only": eightyfour}
    out["environment"] = {name: version(name) for name in ("snappy", "snappy_manifolds", "spherogram", "sympy")}
    certificate = raw["seed"]["certificate"]
    table_seed = snappy.RibbonLinks(num_cusps=1)[34]
    need(json.dumps(table_seed.ribbon_cert) == json.dumps(certificate), "Certificate differs from source row")
    need(len(certificate) == 3 and certificate[1:] == ["0114_0_0", "unknot"], "Wrong one-band certificate")
    knot = snappy.Link(certificate[0])
    need(len(knot.link_components) == 1, "Seed is not a knot")
    band = Band(certificate[1])
    result = add_one_band(knot.copy(), band)
    simplify_result = result.simplify("global")
    out["ribbon"] = {"certificate": certificate, "band": repr(band), "terminal_pd": result.PD_code(),
                     "terminal_components_with_crossings": len(result.link_components),
                     "terminal_detached": result.unlinked_unknot_components,
                     "simplified": simplify_result}
    need(not result.crossings and result.unlinked_unknot_components == 2,
         "The exact band move did not simplify to the crossingless two-component unlink")
    print("Certified band movie: one band and crossingless two-component unlink", flush=True)

    # The decorated exterior fixes the drilled cusp and basis without relying
    # on the unstable generator names of a deserialized geometric presentation.
    y = snappy.Manifold(fiftyfive["Y_isosig"])
    need(y.num_cusps() == 2 and str(y.homology()) == "Z + Z", "Drilled link exterior homology mismatch")
    out["drilling"] = {"archived_word": fiftyfive["word"], "archived_length": fiftyfive["length"],
                       "decorated": y.triangulation_isosig(),
                       "oriented_decorated": y.triangulation_isosig(ignore_orientation=False)}
    need(y.triangulation_isosig() == fiftyfive["Y_isosig"], "Drilled decoration changed")

    def early_partial(i, label, assignments):
        if initial_partial is None:
            return snappy.Manifold(fill(y, assignments, label, out))
        stage = initial_partial["fillings"][i]
        need(stage["label"] == label and json.dumps(stage["slopes"]) == json.dumps(assignments),
             "Incorrect saved filling stage in implementation recovery")
        out["fillings"].append(stage | {"read_from_partial": True})
        return snappy.Manifold(stage["isosig"])

    restored = early_partial(0, "restore the seed exterior", [(1, MERIDIAN)])
    maps = match(restored, knot.exterior(),
                 lambda p, a: p == (0,) and determinant(a[0]) == 1 and
                 image(a[0], MERIDIAN) in (MERIDIAN, (-1, 0)) and
                 image(a[0], LONGITUDE) in (LONGITUDE, (0, -1)), "seed_maps", out)
    out["selected_seed_map"] = maps[0]
    print(f"Exact oriented map from restored seed to certificate PD: {maps[0]}", flush=True)

    b = early_partial(1, "seed-side core exterior", [(0, MERIDIAN)])
    core = group_witness(b)
    out["core_exterior"] = core
    need(core["homology"] == "Z" and len(core["generators"]) == 1 and not core["relators"],
         "No infinite-cyclic group witness for the seed-side core")
    ab_core = marked_abelianization(b, [MERIDIAN])
    out["core_abelianization"] = ab_core
    need(ab_core["peripheral_coordinates"] == [[[1], [1]]], "Unexpected seed-side core longitude")

    x = early_partial(2, "recipient knot exterior", [(0, LONGITUDE)])
    out["recipient"] = {"decorated": x.triangulation_isosig(),
                        "oriented_decorated": x.triangulation_isosig(ignore_orientation=False),
                        "basis_columns": [[RECIPIENT_MU[i], RECIPIENT_LAMBDA[i]] for i in range(2)],
                        "group": group_witness(x), "abelianization": marked_abelianization(x, [RECIPIENT_MU])}
    need(str(x.homology()) == "Z", "Recipient exterior homology mismatch")
    archived_x = snappy.Manifold(fiftyfive["X_isosig"])
    maps = match(x, archived_x,
                 lambda p, a: p == (0,) and a[0] in ([[1, 0], [0, 1]], [[-1, 0], [0, -1]]),
                 "recipient_maps", out)
    out["selected_recipient_archive_map"] = maps[0]
    need(out["recipient"]["abelianization"]["peripheral_coordinates"] == [[[0], [1]]],
         "Unexpected oriented recipient homological longitude")
    sphere = fill(y, [(0, LONGITUDE), (1, RECIPIENT_MU)], "recipient meridian double filling", out)
    out["recipient_sphere"] = group_witness(sphere)
    need(out["recipient_sphere"]["generators"] == [] and out["recipient_sphere"]["relators"] == [],
         "No trivial group witness for recipient's meridian filling")
    common = fill(y, [(0, LONGITUDE), (1, MERIDIAN)], "common zero filling", out)
    out["common_zero"] = group_witness(common)
    need(out["common_zero"]["homology"] == "Z", "Unexpected homology of the common zero filling")
    link = marked_abelianization(y, [MERIDIAN, MERIDIAN])
    out["two_cusp_abelianization"] = link
    ell = link["peripheral_coordinates"][0][1][1]
    need(abs(ell) == 1 and link["peripheral_coordinates"] == [[[1, 0], [0, ell]], [[0, 1], [ell, 1]]],
         "Unexpected signed meridian or linking in the two-cusp exterior")
    print("Seed-side unknot, recipient sphere and both framed longitude calculations passed", flush=True)


def expired(_signal, _frame):
    raise TimeoutError("E04a wall limit")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--initial-partial", type=Path)
    args = parser.parse_args()
    started = monotonic()
    signal.signal(signal.SIGALRM, expired)
    signal.alarm(180)
    sys.setrecursionlimit(20000)
    random.seed(34)
    snappy.set_rand_seed(34)
    receipt = {"input_sha256": EXPECTED, "fillings": []}
    with args.output.open("x") as dest:
        try:
            initial_partial = None
            if args.initial_partial:
                # The original JSON encoder stopped at the first SymPy integer.
                prefix = args.initial_partial.read_text().split('  "core_abelianization":', 1)[0]
                initial_partial = json.loads(prefix.rstrip().removesuffix(",") + "\n}")
                need(initial_partial["input_sha256"] == EXPECTED and len(initial_partial["fillings"]) == 3,
                     "Wrong case or stage in saved partial run")
            run(receipt, initial_partial)
            receipt["status"] = "completed"
        except Exception as exc:
            receipt.update(status="stopped", reason=str(exc))
            raise
        finally:
            receipt.update(wall_seconds=round(monotonic() - started, 3),
                           max_rss_bytes=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)
            json.dump(receipt, dest, indent=2)
            dest.write("\n")
