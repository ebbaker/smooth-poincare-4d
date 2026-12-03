"""Independent changed-source four-product coverage for the literal E31 and P4 pair."""

from collections import Counter
from hashlib import sha256
from itertools import groupby, product
import json
from pathlib import Path
import platform
from time import monotonic

from e35_terminal_replay import SOURCE, TARGETS, hnn_class_invariant, replay_ledger
from e40_marked_letter import Limit, MarkedGraph
from e41_marked_arc_replay import Solver, Stop
from e43_native_symmetry_replay import reversed_factors
from e45_control_middle_replay import (
    Preparation, align, based_surface, equations, image, inverse, reduce, state,
)
from e46_period_certificate import Budget as FactorBudget, Exhausted, PeriodProduct

HERE = Path(__file__).parent
P4 = TARGETS["P4"]
WORD_LIMIT = 15_000
ATTEMPT_LIMIT = 1_000_000
STATE_LIMIT = 100_000
NIELSEN_LIMIT = 350_000
PLACEMENT_LIMIT = 300_000
TIME_LIMIT = 600
TARGET_SIGNS = (1, -1)
ALTERNATING = ((0, 1, 0, 1), (1, 0, 1, 0))
DOUBLE_MIDDLE = ((0, 1, 1, 0), (1, 0, 0, 1))


def read_prior(name):
    raw = (HERE / name).read_bytes()
    return json.loads(raw), sha256(raw).hexdigest()


def prior_coverage():
    sources = {
        "E40": "e40_marked_letter_receipt.json", "E41": "e41_marked_arc_replay_receipt.json",
        "E44": "e44_native_control_middle_receipt.json", "E45": "e45_control_middle_replay_receipt.json",
    }
    prior = {}
    hashes = {}
    for name, file in sources.items():
        data, hashes[name] = read_prior(file)
        rows = data.get("tags", data.get("rows"))
        if name == "E44":
            rows = [row for row in rows if row["kind"] == "E31"]
        elif name == "E45":
            rows = [row for row in rows if row["class"] == "E31"]
        prior[name] = {row["tag"] for row in rows
                       if row.get("result", row.get("outcome")).startswith("excluded")}
    assert [len(prior[name]) for name in sources] == [158, 146, 7, 98]
    assert prior["E40"].isdisjoint(prior["E45"])
    assert prior["E41"] <= prior["E40"] and prior["E44"] <= prior["E45"]
    assert prior["E40"] | prior["E45"] == set(range(256))
    return prior, hashes


class SurfaceBudget:
    def __init__(self, started):
        self.started = started
        self.attempts = Counter()
        self.graphs = []

    def check_time(self):
        if monotonic() - self.started >= TIME_LIMIT:
            raise Stop("time")

    def attempt(self, category):
        self.check_time()
        if self.attempts.total() == ATTEMPT_LIMIT:
            raise Stop("surface attempts")
        self.attempts[category] += 1

    def check_state(self, memo, key):
        if len(key) > 2 and key not in memo and sum(len(g.memo) for g in self.graphs) >= STATE_LIMIT:
            raise Stop("nontrivial surface states")


class ProducerGraph(MarkedGraph):
    def __init__(self, clock):
        super().__init__(clock.started)
        self.clock = clock
        self.max_merge = 0
        clock.graphs.append(self)

    def attempt(self, category, parent, location):
        self.clock.attempt(category)
        super().attempt(category, parent, location)

    def solve(self, words, balanced=False):
        self.clock.check_state(self.memo, words)
        return super().solve(words, balanced)

    def merge(self, words, location):
        i, _, j, _ = location
        raw_merge = len(words[i]) + len(words[j])
        if raw_merge > WORD_LIMIT:
            raise Stop("merged word")
        self.max_merge = max(self.max_merge, raw_merge)
        return super().merge(words, location)


class ReplayGraph(Solver):
    def __init__(self, clock):
        super().__init__(clock.started)
        self.clock = clock
        clock.graphs.append(self)

    def attempt(self, category):
        self.clock.attempt(category)
        super().attempt(category)

    def solve(self, words, balanced=False, record_failure=True):
        self.clock.check_state(self.memo, words)
        return super().solve(words, balanced, record_failure)


class Shortener(Preparation):
    def candidate(self, words, basis):
        # An optional shear can be skipped before expanding an oversized word.
        sizes = dict(zip("xyXY", tuple(map(len, basis)) * 2))
        if max(sum(sizes[s] for s in word) for word in words) > WORD_LIMIT:
            self.solver.check_time()
            if self.count["candidates"] == NIELSEN_LIMIT:
                raise Stop("Nielsen candidates")
            self.count["candidates"] += 1
            self.count["overlarge_candidates_skipped"] += 1
            return float("inf"), ()
        return super().candidate(words, basis)


class OptionalBudget(FactorBudget):
    def placement(self, kind):
        self.check_time()
        if self.placements.total() == PLACEMENT_LIMIT:
            raise Exhausted("optional projected placements")
        self.placements[kind] += 1

    def substring(self, kind):
        self.check_time()
        self.checks[kind] += 1


def signed_target(swap, mask):
    ordered = P4[::-1] if swap else P4
    return tuple(inverse(word) if (mask >> i) & 1 else word for i, word in enumerate(ordered))


def order_inputs():
    for ordinal, schedule in enumerate(product(((0, 1), (0, -1), (1, 1), (1, -1)), repeat=4)):
        shape = tuple(slot for slot, _ in schedule)
        sign_number = sum((s == -1) << (3 - i) for i, (_, s) in enumerate(schedule))
        blocks = [len(list(run)) for _, run in groupby(shape)]
        for swap, mask in product(range(2), range(4)):
            special = shape in (*ALTERNATING, *DOUBLE_MIDDLE)
            canonical = 8 * (16 * shape[0] + sign_number) + 4 * swap + mask if special else None
            yield 8 * ordinal + 4 * swap + mask, schedule, shape, blocks, canonical, swap, mask


def fast_case(current, group):
    target, held = current["target"], current["held"]
    shape, basis, aligned = current["shape"], current["basis"], current["aligned"]
    final = shape[-1]
    incoming = 1-final if len(current["blocks"]) == 3 else final
    assert basis and current["schedule"][-1][0] == final
    if held == 0:
        before, after = (hnn_class_invariant(word) for word in (aligned[incoming], target[final]))
    else:
        before, after = (min(group.canonical(group.project(word))[0],
                             group.canonical(group.project(inverse(word)))[0])
                         for word in (aligned[incoming], target[final]))
    return {"incoming_slot": incoming, "before": before, "after": after,
            "matches": before == after}


def factor_case(current, group, budget):
    held, lists = reversed_factors(current["schedule"])
    assert current["held"] == 1
    assert group.project(current["target"][held]) == ()
    last = group.project(current["target"][1-held])
    slot = next(i for i, signs in enumerate(lists) if len(signs) == 2)
    word = group.project(current["aligned"][slot])
    factors = tuple(last if sign == 1 else group.inv(last) for sign in lists[slot])
    verdict, witness = group.test(word, factors, budget)
    assert verdict in ("pass", "fail")
    canon = [group.canonical(item)[0] for item in (*factors, word)]
    return {"slot": slot, "factor_signs": lists[slot], "projected": word,
            "test": verdict, "witness": witness, "certificate": group.evidence[tuple(canon)]}


def solve_row(row, graph):
    short = row["coordinates"]["cyclic"]
    if isinstance(graph, ReplayGraph):
        verdict = graph.solve(short)
        witness = based_surface(graph, row) if verdict else None
    else:
        verdict = graph.solve(short)
        witness = None
        if verdict:
            transformed = image(row["boundary"], row["coordinates"]["basis"])
            pulled = graph.certificate(transformed, short)
            indices = pulled["ordered_boundary_indices_and_whiskers"]
            terms = [(i, image((g,), row["coordinates"]["inverse_basis"])[0]) for i, g in indices]
            literal = "".join(g + row["boundary"][i] + inverse(g) for i, g in terms)
            assert not reduce(literal)
            witness = {"terms": terms, "cut_trace": pulled["cut_trace"], "product": literal}
    return verdict, witness


def controls(graphs, shortener, group, optional):
    for graph in graphs:
        pos = ("xyXY", "Y", "y")
        neg = ("xyXY", "y", "y")
        row = {"boundary": pos, "coordinates": shortener.prepare(pos, ("yx", "y"), ("Yx", "y"))}
        verdict, witness = solve_row(row, graph)
        assert verdict and witness
        assert not graph.solve(state(neg))
    p = group.project(P4[0])
    assert len(group.canonical(p)[0]) > 1
    assert group.test((), (p, group.inv(p)), optional)[0] == "pass"
    assert group.test((), (p, p), optional)[0] == "fail"
    return "signed surface and exact projection controls passed"


def main():
    start = monotonic()
    replay_ledger()
    prior, hashes = prior_coverage()
    clock = SurfaceBudget(start)
    producer = ProducerGraph(clock)
    replay = ReplayGraph(clock)
    shortener = Shortener(clock)
    optional = OptionalBudget()
    optional.start = start
    group = PeriodProduct((3, 2), (((0, 1),), ((1, 1), (0, 2))))
    assert group.project(P4[1]) == () and group.project("yx") == ((1, 1),)
    assert hnn_class_invariant(P4[0]) == ()
    control_group = PeriodProduct((3, 2), (((0, 1),), ((1, 1), (0, 2))))
    control_summary = controls((producer, replay), shortener, control_group, optional)
    fast = []
    alternating, double = [], []
    max_raw = 0
    for tag, schedule, shape, blocks, canonical, swap, mask in order_inputs():
        clock.check_time()
        target = signed_target(swap, mask)
        matrix, basis, backward, aligned, expanded = align(SOURCE, target, schedule)
        max_raw = max(max_raw, *expanded)
        held = (1-schedule[-1][0]) ^ swap
        current = {"tag": tag, "canonical": canonical, "schedule": schedule, "shape": shape,
                   "blocks": blocks, "swap": swap, "mask": mask, "target": target, "held": held,
                   "matrix": matrix, "basis": basis, "inverse_basis": backward, "aligned": aligned,
                   "expanded": expanded}
        if shape in ALTERNATING:
            current["prior_readers"] = [kind for kind in prior if canonical in prior[kind]]
            alternating.append(current)
        elif shape in DOUBLE_MIDDLE:
            double.append(current)
        else:
            checked = fast_case(current, group)
            fast.append((tag, shape, held, matrix, expanded, checked["incoming_slot"],
                         "passes" if checked["matches"] else "excluded"))
    assert len(fast) == 1536 and len(alternating) == len(double) == 256
    assert sum(result[-1] == "passes" for result in fast) == 0
    print("Fast terminal comparisons: 1536 excluded", file=__import__("sys").stderr, flush=True)
    single = [c for c in alternating if len(c["prior_readers"]) == 1]
    overlap = [c for c in alternating if len(c["prior_readers"]) == 2]
    assert len(single) == 103 and len(overlap) == 153
    single.sort(key=lambda r: (r["prior_readers"], sum(map(len,r["aligned"])), r["canonical"]))
    double.sort(key=lambda r: (sum(map(len,r["aligned"])), r["canonical"]))
    overlap.sort(key=lambda r: (sum(map(len,r["aligned"])), r["canonical"]))
    surface_rows, verdicts, partial = [], Counter(), None
    outcomes_per_reader = Counter()
    traversal = [("single_reader_alternating", row) for row in single]
    traversal += [("double_middle", row) for row in double]
    traversal += [("other_alternating", row) for row in overlap]
    for family, current in traversal:
        current["family"] = family
        current["tests"] = []
        surface_rows.append(current)
        graph = replay if current.get("prior_readers") == ["E40"] else producer
        current["surface_solver"] = "E41" if graph is replay else "E40"
        try:
            clock.check_time()
            rows = equations(current["aligned"], current["target"], current["schedule"])
            ordered = sorted(rows, key=lambda r: len(r["boundary"]))
            # For an alternating tag, a short-held oriented two-factor failure
            # can decide the comparison before either full surface.
            if family != "double_middle" and current["held"] == 1:
                tested = factor_case(current, group, optional)
                current["tests"].append({"kind": "projection", **tested})
                if tested["test"] == "fail":
                    current["outcome"] = "excluded"
                    verdicts[family, "projection"] += 1
                    for reader in current.get("prior_readers", ()):
                        outcomes_per_reader[family, reader] += 1
                    continue
            if family == "double_middle":
                first, second = ordered
            else:
                for row in ordered:
                    row["coordinates"] = shortener.prepare(
                        row["boundary"], current["basis"], current["inverse_basis"])
                first, second = sorted(ordered, key=lambda r: (r["coordinates"]["length"],
                                                               len(r["coordinates"]["cyclic"]), r["slot"]))
            for end, row in enumerate((first, second)):
                if end and family == "double_middle" and current["held"] == 1:
                    tested = factor_case(current, group, optional)
                    current["tests"].append({"kind": "projection", **tested})
                    if tested["test"] == "fail":
                        current["outcome"] = "excluded"
                        verdicts[family, "projection_after_surface"] += 1
                        break
                if "coordinates" not in row:
                    row["coordinates"] = shortener.prepare(
                        row["boundary"], current["basis"], current["inverse_basis"])
                checked = {"kind": "surface", "slot": row["slot"], "boundary": row["boundary"],
                           "coordinates": row["coordinates"]}
                current["tests"].append(checked)
                passed, witness = solve_row(row, graph)
                checked["outcome"] = "pass" if passed else "fail"
                if passed:
                    checked["witness"] = witness
                else:
                    current["outcome"] = "excluded"
                    verdicts[family, "surface"] += 1
                    break
            else:
                current["outcome"] = "passes_necessary"
                verdicts[family, "passes_necessary"] += 1
            if current["outcome"] == "excluded":
                for reader in current.get("prior_readers", ()):
                    outcomes_per_reader[family, reader] += 1
        except (Stop, Limit, Exhausted) as error:
            current["outcome"] = "partial"
            partial = {"reason": str(error), "family": family, "tag": current["tag"],
                       "canonical": current["canonical"]}
            break
        if sum(n for (k, _), n in verdicts.items() if k == family) in (103, 256):
            print("Progress", family, dict(verdicts), file=__import__("sys").stderr, flush=True)
    report = {
        "task": "SP4-CERT-E50 independent", "source": SOURCE, "target": P4,
        "elapsed_seconds": round(monotonic() - start, 6), "python": platform.python_version(),
        "bounds": {"alignments": 2048, "surface_states": STATE_LIMIT, "surface_attempts": ATTEMPT_LIMIT,
                   "nielsen_candidates": NIELSEN_LIMIT, "projected_placements": PLACEMENT_LIMIT,
                   "input_word": WORD_LIMIT, "seconds": TIME_LIMIT},
        "prior_hashes": hashes, "prior_excluded": {k: sorted(v) for k,v in prior.items()},
        "alignments": len(fast) + len(alternating) + len(double), "max_raw_aligned_word": max_raw,
        "fast_fields": ("tag", "shape", "held", "matrix", "expanded", "source_slot", "outcome"),
        "fast": fast, "fast_counts_by_shape_projection": [
            (list(shape), held, count) for (shape, held), count in sorted(
                Counter((row[1],row[2]) for row in fast).items())],
        "independent_surface_and_projected_outcomes": [(a,b,n) for (a,b),n in sorted(verdicts.items())],
        "exclusions_by_family_and_reader": [(a,b,n) for (a,b),n in sorted(outcomes_per_reader.items())],
        "surface_attempts": dict(clock.attempts), "shortener": dict(shortener.count),
        "optional_placements": dict(optional.placements), "optional_window_checks": dict(optional.checks),
        "graphs": {"E40": {**producer.statistics(), "max_merge": producer.max_merge,
                           "first_local_failure": producer.first_literal_failure},
                   "E41": {**replay.count, "memo_states": len(replay.memo), "max_merge": replay.max_word,
                           "first_local_failure": replay.first_failed_join}},
        "controls": control_summary, "partial": partial,
        "unstarted": [(family,r["canonical"]) for family,r in traversal[len(surface_rows):]],
        "surface_tags": surface_rows,
    }
    print(json.dumps(report, sort_keys=True, separators=(",", ":")))


if __name__ == "__main__":
    main()
