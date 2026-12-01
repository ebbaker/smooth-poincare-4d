"""Independent based-word check for the fixed two-puncture twist."""

import json
from hashlib import sha256
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
INPUTS = {
    "row1_move4_face_replay/receipt.json":
        "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    "row1_cap2_upper_disk/receipt.json":
        "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    "row1_cap2_upper_disk/independent/replay.py":
        "f9017832a9446c041b164ec45faeb12533d4c699927a3047f885fa8a2af9cda4",
}
MATRICES = {
    "A": ((1, 1), (0, 1)),
    "B": ((0, 1), (-1, 2)),
    "C": ((1, 0), (-1, 1)),
}
IDENTITY = ((1, 0), (0, 1))


def multiply(first, second):
    return tuple(tuple(sum(a * b for a, b in zip(row, col)) for col in zip(*second))
                 for row in first)


def inverse(matrix):
    (a, b), (c, d) = matrix
    assert a * d - b * c == 1
    return ((d, -b), (-c, a))


def evaluate(word):
    result = IDENTITY
    for name, exponent in word:
        assert exponent in (-1, 1)
        matrix = MATRICES[name]
        result = multiply(result, matrix if exponent == 1 else inverse(matrix))
    return result


def cyclic_interval(cycle, start, end):
    start = cycle.index(start)
    length = (cycle.index(end) - start) % len(cycle)
    return (cycle + cycle)[start:start + length]


def main():
    for name, expected in INPUTS.items():
        assert sha256((BASE / name).read_bytes()).hexdigest() == expected, name
    raw = json.loads((BASE / "row1_move4_face_replay/receipt.json").read_bytes())
    chart = raw["spherogram_endpoint"]
    reader = runpy.run_path(str(BASE / "row1_cap2_upper_disk/independent/replay.py"))
    twins, _, cycles = reader["chart_darts"](chart)
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    cap = cycles["I1"]
    trial = cyclic_interval(cycles["I0"], (11, 0), (13, 0))
    arc = cyclic_interval(cap, (11, 1), (4, 0))
    assert trial[0] == (11, 0) and trial[-1] == (4, 3)
    cap_start = cap.index((11, 1))
    boundary = cap[cap_start:] + cap[:cap_start]
    other_at = {}
    entry_names = {dart: name for name, cycle in cycles.items() for dart in cycle}
    for dart in entry_names:
        label, slot = dart
        other_at[dart], = (d for d in entry_names if d[0] == label and d[1] % 2 != slot % 2)

    trefoil = cycles["m"]
    under = {d for d in trefoil if d[1] % 2 == 0 and entry_names[other_at[d]] == "m"}
    assert under == {(16, 0), (10, 0), (21, 0)}
    named_starts = dict(zip("ABC", ((16, 0), (10, 0), (21, 0)), strict=True))
    meridians = {}
    relations = []
    for name, start, end in zip("ABC", named_starts.values(),
                                (*tuple(named_starts.values())[1:], named_starts["A"]), strict=True):
        for visit in cyclic_interval(trefoil, start, end):
            meridians[visit] = name
    for entry in sorted(under):
        over = meridians[other_at[entry]]
        before = meridians[trefoil[trefoil.index(entry) - 1]]
        after = meridians[entry]
        sign = signs[entry[0]]
        assert sign == 1
        assert evaluate(((over, -sign), (before, 1), (over, sign))) == MATRICES[after]
        relations.append(dict(entry=entry, before=before, after=after, over=over, sign=sign))

    def passes(entries, direction=1):
        visits = reversed(entries) if direction == -1 else entries
        return [dict(entry=d, other=other_at[d], spectator=entry_names[other_at[d]],
                     sign=direction * signs[d[0]], under=d[1] % 2 == 0)
                for d in visits if entry_names[other_at[d]] in ("m", "gamma_u")]

    def word(passes):
        return [(meridians[p["other"]], p["sign"]) for p in passes
                if p["spectator"] == "m" and p["under"]]

    trial_passes, return_passes, boundary_passes = passes(trial), passes(arc, -1), passes(boundary)
    linking = {}
    for name in ("m", "gamma_u"):
        twice = sum(p["sign"] for p in trial_passes + return_passes if p["spectator"] == name)
        assert twice == 0
        linking[name] = twice // 2
    trial_word, return_word = word(trial_passes), word(return_passes)
    w = word(boundary_passes)
    l = trial_word + return_word
    assert trial_word == [("C", -1), ("B", 1)]
    assert return_word == [("A", -1), ("C", 1)]
    assert w == [("C", -1), ("A", 1)]
    w_inverse = [(letter, -exponent) for letter, exponent in reversed(w)]
    lw, wl = evaluate(l + w), evaluate(w + l)
    assert evaluate(w + w_inverse) == IDENTITY
    assert lw != wl
    assert all(matrix != IDENTITY for matrix in (evaluate(l), lw, evaluate(l + w_inverse)))

    disk = json.loads((BASE / "row1_cap2_upper_disk/receipt.json").read_bytes())["full"]
    witness = disk["witnesses"][0]
    hits = dict(enumerate(witness["punctures"], 1))
    assert [hits[n]["component"] for n in (5, 6, 7)] == ["m", "m", "gamma_u"]
    assert [hits[n]["sign"] for n in (5, 6, 7)] == [-1, 1, -1]
    for hit in hits.values():
        begin, end = map(tuple, hit["edge"])
        assert twins[reader["rotate"](begin)] == end
    return dict(
        checkout="31ec30b9b93e", date="2026-11-30 America/New_York", packet="SSR-E03cl independent",
        intended_author="Edward B. Baker III", assistance="OpenAI Codex",
        requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
        input_sha256=INPUTS, oriented_underpass="sigma; after=over^(-sigma) before over^sigma",
        meridian_arc_starts=named_starts, relations=relations, matrix_generators=MATRICES,
        trial_passes=trial_passes, reverse_return_passes=return_passes,
        positive_boundary_passes=boundary_passes, base_near_cap_entry=(11, 1),
        trial_word=trial_word, return_word=return_word, L=l, W=w,
        matrix_L=evaluate(l), matrix_W=evaluate(w), matrix_LW=lw, matrix_WL=wl,
        matrix_LW_inverse_power=evaluate(l + w_inverse),
        collar_linking=linking, core_enclosed_punctures=[2, 5, 6], core_excluded_punctures=[1, 3, 4, 7],
        core_spectator_linking={"m": hits[5]["sign"] + hits[6]["sign"], "gamma_u": 0},
        integer_power_obstruction="If L W^k were identity, L and W would commute."
    )


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
