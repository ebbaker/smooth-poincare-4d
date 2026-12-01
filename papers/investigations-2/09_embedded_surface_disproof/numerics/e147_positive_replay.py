"""Lift the retained-rim permutation witness onto every full B65 crossing."""

from collections import Counter
from hashlib import sha256
import json

from e117_full_replay import Diagram, HERE


PINS = {
    "e142_trefoil_gate.json": "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027",
    "e146_positive_spectators.json": "7dd5068b0aef69c027767067a7d963d32a05513ed9bc24fe83076bb0ef6ffd0e",
}
NAMES = ("U0", "U1", "R", "K", "gamma_u", "gamma_l")
RETAINED = {"R", "K"}
IDENTITY = (1, 2, 3, 4)


def read_pinned(path):
    data = (HERE / path).read_bytes()
    assert sha256(data).hexdigest() == PINS[path], path
    return json.loads(data)


def compose(a, b):
    return tuple(a[i - 1] for i in b)


def inverse(a):
    return tuple(a.index(i) + 1 for i in IDENTITY)


def evaluate(word, images):
    result = IDENTITY
    for letter in word:
        value = images[abs(letter)]
        result = compose(result, value if letter > 0 else inverse(value))
    return result


def rolling_word(word, start):
    i = word.index(start)
    return word[i + 1:] + word[:i + 1]


def read_rows(words, signs, projected):
    """Record departing under-arc and the next retained arc on each word."""
    over, rows, quotient, arc_owner = {}, {}, {}, {}
    for name, word in words.items():
        under = [d for d in word if d[1] % 2 == 0]
        kept_tails = [d for d in under if d[0] in projected]
        assert under
        initial = kept_tails[0] if kept_tails else under[0]
        full_arc = initial[0]
        retained_arc = initial[0] if kept_tails else None
        assert (name in RETAINED) == (retained_arc is not None)
        for label, slot in rolling_word(word, initial):
            if slot % 2:
                assert label not in over
                over[label] = (name, full_arc)
            else:
                assert label not in rows and label not in quotient and label not in arc_owner
                rows[label] = (full_arc, signs[label])
                full_arc = label
                if label in projected:
                    retained_arc = label
                quotient[label] = retained_arc
                arc_owner[label] = name
    assert rows.keys() == over.keys() == quotient.keys() == arc_owner.keys() == signs.keys()
    return over, rows, quotient, arc_owner


def main():
    turns = read_pinned("e142_trefoil_gate.json")
    input_witness = read_pinned("e146_positive_spectators.json")["positive_with_R"]
    positive, = [row for row in turns["turns"] if row["core_turn"] == 1]
    archive = positive["full_chart"]
    assert sha256(json.dumps(archive, separators=(",", ":")).encode()).hexdigest() == positive["full_chart_sha256"]
    diagram = Diagram(archive["component_entries_by_live_slot"])
    signs = dict(zip(archive["crossing_labels"], archive["crossing_signs"], strict=True))
    assert diagram.signs == signs and len(signs) == 136 and len(diagram.faces) == 138
    pd = {(label, slot): arc for label, row in zip(archive["crossing_labels"], archive["pd"], strict=True)
          for slot, arc in enumerate(row)}
    assert len(set(pd.values())) == 272 and all(pd[a] == pd[b] for a, b in diagram.mates.items())
    assert [signs[i] for i in range(146, 150)] == [1, -1, -1, 1]
    words = dict(zip(NAMES, diagram.words, strict=True))
    owners = {visit: name for name, word in words.items() for visit in word}
    label_owners = {c: {owners[(c, s)] for s in range(4) if (c, s) in owners} for c in signs}
    projected = {c for c, names in label_owners.items() if names <= RETAINED}
    assert len(projected) == 33
    over, rows, quotient, arc_owner = read_rows(words, signs, projected)
    reduced_images = {int(g): tuple(p) for g, p in input_witness["meridian_images"].items()}
    assert reduced_images.keys() == projected
    assert all(sorted(p) == list(IDENTITY) for p in reduced_images.values())
    images = {g: reduced_images[p] if p is not None else IDENTITY for g, p in quotient.items()}

    full_relators, reduced_relators = {}, {}
    for crossing, (incoming, s) in sorted(rows.items()):
        owner, above = over[crossing]
        word = [-s * above, incoming, s * above, -crossing]
        assert evaluate(word, images) == IDENTITY
        if crossing in projected:
            assert owner in RETAINED and arc_owner[crossing] in RETAINED
            over_reduced, in_reduced = quotient[above], quotient[incoming]
            assert over_reduced is not None and in_reduced is not None
            reduced_relators[crossing] = [-s * over_reduced, in_reduced, s * over_reduced, -crossing]
        full_relators[crossing] = dict(under_owner=arc_owner[crossing], over_owner=owner,
                                       unfilled_word=word,
                                       factors=[images[g] if g > 0 else inverse(images[-g]) for g in word])
    assert reduced_relators == {int(k): r for k, r in input_witness["relators"].items()}

    basing = (17, 0)
    full_visits = [(label, signs[label] * over[label][1], over[label][0])
                   for label, slot in rolling_word(words["U1"], basing) if slot % 2 == 0]
    reduced_visits = [[label, signs[label] * quotient[abs(g)]]
                      for label, g, owner in full_visits if owner in RETAINED]
    assert reduced_visits == input_witness["U1_visits"]
    assert evaluate([g for _, g, _ in full_visits], images) == IDENTITY
    assert evaluate([g for _, g in reduced_visits], reduced_images) == IDENTITY
    meridian = input_witness["K_meridian"]
    assert arc_owner[meridian] == "K" and list(images[meridian]) == input_witness["K_meridian_image"]
    assert images[meridian] == (2, 1, 4, 3)
    meridian_types = {name: Counter(images[g] for g in rows if arc_owner[g] == name) for name in NAMES}
    double_transpositions = {(2, 1, 4, 3), (3, 4, 1, 2), (4, 3, 2, 1)}
    assert set(meridian_types["K"]) == double_transpositions
    for filled in set(NAMES) - RETAINED:
        assert set(meridian_types[filled]) == {IDENTITY}
    linking = diagram.linking()[1][2:4]
    assert linking == input_witness["U1_linking_with_R_and_K"] == [0, 1]

    print(json.dumps(dict(inputs=PINS, rotation_chart_sha256=positive["full_chart_sha256"],
                          retained=NAMES[2:4], filling=[name for name in NAMES if name not in RETAINED],
                          source_crossings=len(signs), source_faces=len(diagram.faces),
                          full_arc_projection=quotient, full_positive_meridian_images=images,
                          full_relators=full_relators, retained_relators=reduced_relators,
                          U1_basing=basing, U1_full_underpass_visits=full_visits,
                          U1_retained_underpass_visits=reduced_visits, U1_image=IDENTITY,
                          K_meridian=meridian, K_meridian_image=images[meridian],
                          K_meridian_images=sorted(meridian_types["K"]),
                          U1_linking_with_R_and_K=linking),
                     separators=(",", ":")))


if __name__ == "__main__":
    main()
