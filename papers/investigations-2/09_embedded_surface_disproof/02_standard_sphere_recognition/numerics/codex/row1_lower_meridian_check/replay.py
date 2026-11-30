"""Independent Fox 3-coloring calculation on the repaired lower chart."""

from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path
import sys

BASE = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(BASE / "row1_move3_check"))
from replay import Diagram


def identity_chart(first, second):
    matches = first.match(second)
    assert len(matches) == 1 and all(d == image for d, image in matches[0].items())


def lower_diagram(archived_repair, move3, stage):
    start = Diagram.read(archived_repair["repaired_trace"][-1]["diagram"])
    identity_chart(start, Diagram.read(move3["initial_chart"]))
    shadow, _ = start.project(3)
    identity_chart(shadow, Diagram.read(stage["search"]["moves"][1]["diagram"]))
    for row in move3["preparatory_trace"]:
        support = tuple(map(tuple, row["move"][1]))
        after = Diagram.read(row["diagram"])
        identity_chart(start.triangle(support, -1), after)
        contracted, _ = after.project(3)
        identity_chart(contracted, shadow)
        start = after
    acted = move3["fixed_move_3"]
    final = Diagram.read(acted["endpoint"])
    identity_chart(start.triangle(tuple(map(tuple, acted["move"][1])), -1), final)
    pure, _ = final.project(3)
    identity_chart(pure, Diagram.read(stage["search"]["moves"][2]["diagram"]))
    return final


def delete_cap2(diagram):
    components = (0, 1, 3)
    slots = diagram.slots()
    kept = {c for c in diagram.signs if slots[c, 0] in components and slots[c, 1] in components}
    words = [[entry for entry in diagram.words[i] if entry[0] in kept] for i in components]
    erased = diagram.rebuild(words, {c: diagram.signs[c] for c in kept})
    assert all(diagram.walk(dart, kept)[1] == mate for dart, mate in erased.mate.items())
    return erased


def color_matrix(diagram):
    # An underpass starts a new Wirtinger arc. At an overpass the old arc continues.
    before, after, over = {}, {}, {}
    markers = []
    for slot, word in enumerate(diagram.words):
        under = [entry[0] for entry in word if entry[1] % 2 == 0]
        if not under:
            current = len(markers)
            markers.append((slot, None))
        else:
            current = len(markers) + len(under) - 1
        for crossing, port in word:
            if port % 2:
                over[crossing] = current
            else:
                before[crossing] = current
                current = after[crossing] = len(markers)
                markers.append((slot, crossing))
    crossings = sorted(diagram.signs)
    presentation = [(c, before[c], over[c], after[c]) for c in crossings]
    matrix = [[0] * len(markers) for _ in crossings]
    for row, (_, left, high, right) in zip(matrix, presentation, strict=True):
        row[high] += 2
        row[left] -= 1
        row[right] -= 1
    return markers, presentation, matrix


def reduce_mod3(matrix, columns):
    rows = [[x % 3 for x in row] for row in matrix]
    pivots = []
    rank = 0
    for column in range(columns):
        lead = next((i for i in range(rank, len(rows)) if rows[i][column]), None)
        if lead is None:
            continue
        rows[rank], rows[lead] = rows[lead], rows[rank]
        inverse = rows[rank][column]
        rows[rank] = [(inverse * entry) % 3 for entry in rows[rank]]
        for i, row in enumerate(rows):
            if i != rank and row[column]:
                rows[i] = [(a - row[column] * b) % 3 for a, b in zip(row, rows[rank], strict=True)]
        pivots.append(column)
        rank += 1
    return rows, pivots


def count_colorings(diagram):
    markers, presentation, matrix = color_matrix(diagram)
    echelon, pivots = reduce_mod3(matrix, len(markers))
    nullity = len(markers) - len(pivots)
    return {
        "arc_markers": markers,
        "crossings_before_over_after": presentation,
        "matrix": matrix,
        "reduced_mod3": echelon,
        "pivot_columns": pivots,
        "rank": len(pivots),
        "nullity": nullity,
        "count": 3 ** nullity,
    }


def group_model():
    identity = (0, 1, 2)
    transpositions = [x for x in permutations(range(3))
                      if x != identity and all(x[x[j]] == j for j in range(3))]

    def commutes(x, y):
        return all(x[y[i]] == y[x[i]] for i in range(3))

    hopf = sum(commutes(x, y) for x in transpositions for y in transpositions)
    keychain = sum(commutes(x, y) and commutes(z, y) for x in transpositions
                   for y in transpositions for z in transpositions)
    return {"hopf": hopf, "unlink": len(transpositions) ** 2, "keychain": keychain,
            "keychain_plus_split_cap2_identity": keychain,
            "keychain_plus_split_cap2_transposition": len(transpositions) * keychain}


def standard_controls(model):
    # Two positive crossings with each component under once give the Hopf diagram.
    words = [[(0, 0), (1, 3)], [(0, 3), (1, 0)]]
    hopf = Diagram({}, {}, ()).rebuild(words, {0: 1, 1: 1})
    assert len(hopf.faces(-1)) == 4
    unlink = Diagram.from_edges([], {}, [[], []])
    output = {"hopf": count_colorings(hopf), "unlink": count_colorings(unlink)}
    assert all(data["count"] == model[name] for name, data in output.items())
    return output


def main():
    paths = ("row1_lower_common/receipt.json", "row1_lower_move3/receipt.json",
             "row1_movie/stage_2.json")
    raw = [(BASE / path).read_bytes() for path in paths]
    repaired, move3, stage = (json.loads(item) for item in raw)
    actual = lower_diagram(repaired, move3, stage)
    triple = delete_cap2(actual)
    after = count_colorings(triple)
    full = count_colorings(actual)
    model = group_model()
    controls = standard_controls(model)
    assert after["count"] == 9 and model["keychain"] == 3
    assert full["count"] == model["keychain_plus_split_cap2_transposition"] == 9
    print(json.dumps({
        "input_sha256": {path: sha256(item).hexdigest() for path, item in zip(paths, raw, strict=True)},
        "input_label": "row1_lower_move3 fixed_move_3.endpoint",
        "first_distinguishing_class_assignment": [
            "transposition", "transposition", "identity", "transposition"
        ],
        "ordered_slots": ["U0", "U1", "U2", "lower_saddle"],
        "deleted_crossing_labels": sorted(set(actual.signs) - set(triple.signs)),
        "three_component_order": ["U0", "U1", "lower_saddle"],
        "actual_after_deleting_U2": after,
        "all_four_meridians_transpositions": full,
        "model": model,
        "controls": controls,
    }, indent=2))


if __name__ == "__main__":
    main()
