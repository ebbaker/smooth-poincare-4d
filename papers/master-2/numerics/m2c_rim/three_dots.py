"""Read the frozen R22 words in a free basis of the physical dotted exterior."""

from collections import Counter
import json
import sys

from dotted_words import HERE, OWNER, POSITIVE, RAW, conjugate, cyclic, inverse, pinned, reduce_word

sys.path.insert(0, str(OWNER / "numerics"))
from e111_joint_replay import check_chart, rotate, words_from
from e132_portal_replay import shift


RAW_HASH = "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"
POSITIVE_HASH = "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027"
PROJECTED_HASH = "150abd3138aebcdc52dde67c7eb79d7657d508f2ebd811429330bb1655f710cf"

OUTGOING_MARKS = {"u": (19, 2), "a": (29, 2), "q": (4, 2), "r": (77, 2)}
BASIS = {"u": 1, "a": 2, "q": 3}
DOT_SLOTS = {"u": 1, "a": 0, "q": 2}
TREFOIL_START = (70, 0)
LOWER_START = (141, 1)


def read_chart(chart):
    words = words_from(chart["component_entries_by_live_slot"])
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    mates, _ = check_chart(words, signs)
    edge_ids = {(label, slot): number
                for label, row in zip(chart["crossing_labels"], chart["pd"], strict=True)
                for slot, number in enumerate(row)}
    assert all(edge_ids[a] == edge_ids[b] for a, b in mates.items())
    assert len(set(edge_ids.values())) * 2 == len(mates)
    return words, signs


def presentation(words, signs, keep):
    visits = Counter(label for index in keep for label, _ in words[index])
    retained = {label for label, count in visits.items() if count == 2}
    previous, over, outgoing, owners = {}, {}, {}, {}
    for index in keep:
        word = words[index]
        # A component with no retained underpasses has a single meridian.
        current = next((label for label, slot in reversed(word)
                        if slot % 2 == 0 and label in retained), -1 - index)
        for label, slot in word:
            if slot % 2 == 1:
                over[label] = current
            elif label in retained:
                previous[label], current = current, label
            outgoing[rotate((label, slot), 2)] = current
            owners[current] = index
    relations = [(label, previous[label], over[label], signs[label]) for label in sorted(retained)]
    return dict(over=over, outgoing=outgoing, owners=owners, relations=relations)


def free_basis(group, names):
    assigned = {group["outgoing"][OUTGOING_MARKS[name]]: (BASIS[name],) for name in names}
    assert len(assigned) == len(names)
    assert all(group["owners"][group["outgoing"][OUTGOING_MARKS[name]]] == DOT_SLOTS[name]
               for name in names)
    elimination = []
    while assigned.keys() != group["owners"].keys():
        start_count = len(assigned)
        for outgoing, previous, over, sign in group["relations"]:
            if over not in assigned:
                continue
            by = inverse(assigned[over]) if sign == 1 else assigned[over]
            if previous in assigned and outgoing not in assigned:
                assigned[outgoing] = conjugate(by, assigned[previous])
                elimination.append((outgoing, "outgoing", (outgoing, previous, over, sign)))
            if outgoing in assigned and previous not in assigned:
                assigned[previous] = conjugate(inverse(by), assigned[outgoing])
                elimination.append((previous, "incoming", (outgoing, previous, over, sign)))
        assert start_count < len(assigned), "Chosen basis does not resolve all meridians"

    # Relations certify the inverse map to the abstract free group.
    for outgoing, previous, over, sign in group["relations"]:
        by = inverse(assigned[over]) if sign == 1 else assigned[over]
        assert assigned[outgoing] == conjugate(by, assigned[previous])
    return dict(meridian_words=assigned, elimination=elimination, relations=group["relations"])


def trace_attachment(words, signs, group, colors, index, start):
    crossings = [(label, signs[label], group["over"][label])
                 for label, slot in shift(words[index], start)
                 if slot % 2 == 0 and label in group["over"]]
    letters = []
    for _, sign, over in crossings:
        letters.extend(colors[over] if sign == 1 else inverse(colors[over]))
    return dict(crossings=crossings, word=reduce_word(letters))


def forget(word, deleted):
    return reduce_word(letter for letter in word if abs(letter) != deleted)


def readings(chart, kept, names):
    words, signs = chart
    group = presentation(words, signs, kept)
    certificate = free_basis(group, names)
    colors = certificate["meridian_words"]
    trefoil = trace_attachment(words, signs, group, colors, 3, TREFOIL_START)
    lower = trace_attachment(words, signs, group, colors, 5, LOWER_START)
    return group, certificate, (trefoil, lower)


def project(name, charts, full, reference):
    deleted = BASIS[name]
    names = tuple(letter for letter in BASIS if letter != name)
    kept = tuple(sorted(DOT_SLOTS[letter] for letter in names))
    result = {}
    for key, chart in charts.items():
        group, certificate, attachments = readings(chart, kept, names)
        actual_group, actual_certificate, actual_attachments = full[key]
        for dart, generator in actual_group["outgoing"].items():
            projected = forget(actual_certificate["meridian_words"][generator], deleted)
            if dart in group["outgoing"]:
                target = group["outgoing"][dart]
                assert projected == certificate["meridian_words"][target]
            else:
                assert projected == ()
        for read, full_read, expected in zip(attachments, actual_attachments, ("word", "lower"), strict=True):
            actual_word = read["word"]
            assert forget(full_read["word"], deleted) == actual_word
            # The previous two-dot receipt uses integer 2 for whichever second dot it kept.
            normalized = tuple(letter if abs(letter) == 1 else 2 * (1 if letter > 0 else -1)
                               for letter in actual_word)
            assert normalized == tuple(reference[key][expected])
        result[key] = dict(retained_dot_slots=kept, **certificate, attachment_traces=attachments)
    return result


def marked_subgroup(marked_r):
    # An immersed graph for <u,a,r> in the q basis. The stem is q a
    # and the loop at its tip is q. The other two loops are at vertex zero.
    edges = ((0, 1, 0), (0, 2, 0), (0, 3, 1), (1, 2, 2), (2, 3, 2))
    transitions = {}
    for start, letter, end in edges:
        assert (start, letter) not in transitions and (end, -letter) not in transitions
        transitions[start, letter] = end
        transitions[end, -letter] = start

    def destination(word):
        vertex = 0
        for letter in word:
            vertex = transitions[vertex, letter]
        return vertex

    assert all(destination(word) == 0 for word in ((1,), (2,), marked_r))
    assert destination((3,)) == 1
    return dict(edges=edges, base_vertex=0, q_end_vertex=1)


def main():
    raw = pinned(RAW, RAW_HASH)["chart_in_raw_slots_and_inherited_printed_arrows"]
    e142 = pinned(POSITIVE, POSITIVE_HASH)
    positive, = [turn["full_chart"] for turn in e142["turns"] if turn["core_turn"] == 1]
    projected = pinned(HERE / "dotted_words.json", PROJECTED_HASH)
    charts = {"raw": read_chart(raw), "parent": read_chart(positive)}
    assert all(charts["parent"][1][label] == sign for label, sign in charts["raw"][1].items())
    full = {key: readings(chart, (0, 1, 2), tuple(BASIS)) for key, chart in charts.items()}
    group, certificate, attachments = full["raw"]
    parent_group, parent_certificate, parent_attachments = full["parent"]
    assert certificate == parent_certificate
    assert all(group["outgoing"][dart] == parent_group["outgoing"][dart] for dart in group["outgoing"])
    marks = {name: dict(dart=dart, arc=group["outgoing"][dart],
                        word=certificate["meridian_words"][group["outgoing"][dart]])
             for name, dart in OUTGOING_MARKS.items()}
    r = marks["r"]["word"]
    assert (marks["u"]["arc"], marks["a"]["arc"], marks["q"]["arc"], marks["r"]["arc"]) == (19, 29, 4, 38)
    assert r == (3, 2, 3, -2, -3)
    subgroup = marked_subgroup(r)

    m, lower = (row["word"] for row in attachments)
    positive_slide, stationary_lower = (row["word"] for row in parent_attachments)
    assert lower == stationary_lower and positive_slide == reduce_word(m + lower)
    assert attachments[1] == parent_attachments[1]
    e139 = pinned(OWNER / "numerics/e139_survivor_replay.json", e142["source_sha256"])
    lower_copies = e139["full_lower_copy_map"]
    copied = [(lower_copies[str(label)], sign, over) for label, sign, over in attachments[1]["crossings"]]
    assert parent_attachments[0]["crossings"] == attachments[0]["crossings"] + copied
    projections = {"U0": project("q", charts, full, projected["U0"]),
                   "R": project("a", charts, full, projected["U2"])}

    trials = {}
    for name, nominal, band in (("b1", (-1, 2, 2, -3), (-1, 2, 2) + inverse(r)),
                                ("b2", (-1, -3, 2, 2), (-1,) + inverse(r) + (2, 2))):
        band = reduce_word(band)
        word = reduce_word(m + band + lower + inverse(band))
        limits = {}
        for key, deleted, expected in (("U0", 3, (-1, 2, 2)), ("R", 2, (-1, -3))):
            projected_band = forget(band, deleted)
            assert projected_band == expected
            p, q = (row["word"] for row in projections[key]["raw"]["attachment_traces"])
            check = reduce_word(p + projected_band + q + inverse(projected_band))
            assert check == forget(word, deleted) and cyclic(check) == (1,)
            limits[key] = dict(band=projected_band, word=check, cyclic=cyclic(check))
        trials[name] = dict(marked_itinerary=nominal, band=band, word=word,
                            cyclic=cyclic(word), projections=limits)

    print(json.dumps(dict(task="M2C-E21", raw_sha256=RAW_HASH, positive_sha256=POSITIVE_HASH,
                          two_dot_control_sha256=PROJECTED_HASH, basis=BASIS, marks=marks,
                          full_dot_group=certificate, marked_subgroup=subgroup,
                          raw_attachment_traces=attachments, positive_attachment_traces=parent_attachments,
                          words=dict(M=m, L=lower, positive_slide=positive_slide),
                          two_dot_projections=projections, trials=trials), separators=(",", ":")))


if __name__ == "__main__":
    main()
