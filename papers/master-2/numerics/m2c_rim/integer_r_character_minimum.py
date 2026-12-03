"""Check sharpness of the first-access R40 affine cover over F7."""

from collections import Counter
from itertools import product
import json

from integer_r_residues import AFFINE_PIN, R_PIN, both, compact_pair, exterior, pin, power_matrix


FIELD = 7
PERIOD = 42
KEPT = ((1, 2, 3), (2, 3))
RESIDUES = (0, 6, 12, 18, 24, 30, 36)
CARDINALITIES = (16, 16, 20, 14, 8, 8, 6)
COVER_PIN = "3311e6dc39201c45fdae8a12dfd15f94c61f596fa12ec0ecaeb26a7cdaf75dc1"


def archived_witnesses():
    archive = pin("integer_r_seven.json", COVER_PIN)
    assert archive["freeze_sha256"] == R_PIN and archive["affine_sha256"] == AFFINE_PIN
    assert (archive["field"], archive["period"], archive["remaining"]) == (FIELD, PERIOD, [])
    witnesses = {}
    for entry in archive["witnesses"]:
        triple = tuple(entry["multipliers"])
        assert triple not in witnesses and len(triple) == 3 and all(0 < t < FIELD for t in triple)
        witnesses[triple] = {int(n): tuple(pair) for n, pair in entry["new_classes"].items()}
    assert len(witnesses) == 7
    assert sorted(n for table in witnesses.values() for n in table) == list(range(PERIOD))
    assert Counter(pair for table in witnesses.values() for pair in table.values()) == {(2, 1): 13, (1, 2): 29}
    return witnesses


def main():
    freeze = pin("physical_R_freeze.json", R_PIN)
    charts = tuple(freeze["cases"][name]["full_chart"] for name in ("control", "plus", "minus"))
    systems = tuple(exterior(charts[0], kept) for kept in KEPT)
    assert all(tuple(exterior(chart, kept) for kept in KEPT) == systems for chart in charts[1:])
    identity = [tuple(int(i == j) for j in range(5)) for i in range(5)]
    assert all(power_matrix(t, PERIOD, FIELD) == identity for t in range(1, FIELD))

    cover = archived_witnesses()
    audited_cover = []
    separators = {n: [] for n in RESIDUES}
    triples = tuple(product(range(1, FIELD), repeat=3))
    assert len(triples) == 216
    for triple in triples:
        character = dict(zip(KEPT[0], triple, strict=True))
        compact = compact_pair(systems, character, FIELD)
        separated = []
        control = {n: both(compact, triple[2], n, FIELD) for n in RESIDUES}
        for n, pair in control.items():
            if pair[0] != pair[1]:
                separated.append(n)
                separators[n].append(dict(multipliers=triple, nullities=pair))
        assert len(separated) <= 1, (triple, separated)

        for n, expected in cover.get(triple, {}).items():
            result = control[n] if n in control else both(compact, triple[2], n, FIELD)
            assert result == expected, (triple, n, result, expected)
            audited_cover.append(dict(residue=n, multipliers=triple, nullities=result,
                                      counts=tuple(FIELD ** k for k in result)))

    assert tuple(len(separators[n]) for n in RESIDUES) == CARDINALITIES
    assert sorted(row["residue"] for row in audited_cover) == list(range(PERIOD))
    print(json.dumps(dict(
        task="SP4-M2C R40 first-access character minimum",
        inputs_sha256={"physical_R_freeze.json": R_PIN, "integer_r_seven.json": COVER_PIN},
        field=FIELD, period=PERIOD, projected_slots=KEPT, positive_K_mark_after=[10, 0],
        tested_triples=len(triples), incompatible_residues=RESIDUES,
        separating_set_sizes=CARDINALITIES, separators=separators, minimum_characters=7,
        previous_seven_cover=sorted(audited_cover, key=lambda row: row["residue"]),
    ), separators=(",", ":")))


if __name__ == "__main__":
    main()
