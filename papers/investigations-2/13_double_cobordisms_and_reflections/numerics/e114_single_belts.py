"""Run the E112 characteristic-two omission test on all 46 surviving belts."""

import json
from hashlib import sha256

from e112_linear_omission import digest, fox_translation, marked_input, saturate


def census():
    labels, previous_relations, original_cuff, anchors = marked_input()
    # The first historical position is now the distinct duplicate patch.
    forest = previous_relations[:21]
    cuffs = [original_cuff, *previous_relations[21:]]
    assert len(labels) == 23 and len(cuffs) == 46 and len(anchors) == 2
    forest_terms = [fox_translation(word, labels) for word in forest]
    cuff_terms = [fox_translation(word, labels) for word in cuffs]
    anchor_terms = [fox_translation(word, labels) for word in anchors]

    cases = []
    for index, cuff in enumerate(cuffs):
        row_index, anchor_index = divmod(index, 2)
        retained = cuffs[:index] + cuffs[index + 1:]
        relation_terms = (
            forest_terms + cuff_terms[:index] + cuff_terms[index + 1:]
        )
        size, edges, ranks, values = saturate(
            relation_terms + [cuff_terms[index]] + anchor_terms,
            len(relation_terms),
        )
        cases.append({
            "patch": "d" if index == 0 else f"{row_index + 1}/{anchor_index + 1}",
            "row": row_index + 1,
            "anchor": anchor_index + 1,
            "retained_cuffs_sha256": digest(retained),
            "missing_cuff_sha256": digest([cuff]),
            "symbols": size,
            "x_edges": edges[1],
            "y_edges": edges[3],
            "relation_ranks": ranks,
            "dimension": size - ranks[-1],
            "missing_cuff_nonzero": bool(values[0]),
            "own_anchor_nonzero": bool(values[anchor_index + 1]),
            "other_anchor_nonzero": bool(values[2 - anchor_index]),
        })
    return cases


def main():
    cases = census()
    encoded = json.dumps(cases, sort_keys=True, separators=(",", ":")).encode()
    print("case results sha256", sha256(encoded).hexdigest())
    for field in ("missing_cuff_nonzero", "own_anchor_nonzero", "other_anchor_nonzero"):
        print(field, sum(case[field] for case in cases), "of", len(cases))
    fields = (
        "patch", "row", "anchor", "retained_cuffs_sha256", "missing_cuff_sha256",
        "symbols", "x_edges", "y_edges", "final_relation_rank", "dimension",
        "missing_cuff_nonzero", "own_anchor_nonzero", "other_anchor_nonzero",
    )
    print(*fields, sep="\t")
    for case in cases:
        row = {**case, "final_relation_rank": case["relation_ranks"][-1]}
        print(*(row[field] for field in fields), sep="\t")


if __name__ == "__main__":
    main()
