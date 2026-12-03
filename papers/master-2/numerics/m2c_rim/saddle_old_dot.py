"""The old-dot saddle quotient for the signed #75 two-detour band."""

from collections import Counter
from itertools import product
import json

from check_group import (
    ESD, HERE, IDENTITY, S4_CLASSES, colorings, compatible_tables, cycle_type,
    evaluate, free_reduce, read_json, read_presentation, read_rotation,
)
from dotted_words import RAW, cyclic, inverse, rotations


PINS = {
    RAW: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    ESD / "e139_survivor_replay.json": "a0abb3425b4fa77eac47984c4b8237ccca4784e2bec238562eb0fe39fa82055f",
    ESD / "e142_trefoil_gate.json": "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027",
    ESD / "e143_peripheral_replay.json": "567c12400dfd3e0be4cf1b6c88d77941088dd074c6cb8365a24d69f31f9d8b99",
    ESD / "e146_positive_spectators.json": "7dd5068b0aef69c027767067a7d963d32a05513ed9bc24fe83076bb0ef6ffd0e",
    HERE / "exact_band.json": "8a1701c59370eafb9a15e9c3dbafd1a808c344c4548dd504aaf85ccf96049590",
}


def read(path):
    return read_json(path, PINS[path])[0]


def rotate_to(word, start):
    index = word.index(start)
    return word[index:] + word[:index]


def check_actual_parallel(raw, positive, copies):
    # Cut at the old E139 feet, reclose both ends and discard the stationary
    # lower companion. Its zero parallel supplies the new lower component.
    slide = rotate_to(positive.cycles["K"], (70, 0))
    old_end = slide.index((51, 3))
    copy_start = slide.index((144, 1))
    copy_end = slide.index((143, 0))
    assert slide[old_end + 1:copy_start] == ((146, 2), (149, 3))
    assert slide[copy_end + 1:] == ((148, 1), (147, 0))
    split = positive.cycles | {"K": slide[:old_end + 1],
                               "gamma_l": slide[copy_start:copy_end + 1]}
    erased = set(copies) | {146, 147, 148, 149}
    for name, cycle in raw.cycles.items():
        expected = tuple((copies.get(label, label), slot) for label, slot in cycle)
        live = tuple(dart for dart in split[name] if dart[0] not in erased)
        assert rotate_to(live, expected[0]) == expected
    for label, sign in raw.signs.items():
        assert positive.signs[copies.get(label, label)] == sign


def calibration(parent_source, parent, e143, e146):
    archive, = [case for case in e143["examples"] if case["turn"] == 1]
    assert archive["full_chart"] == parent_source
    assert archive["forward_rail_entries"] == [[146, 2], [149, 3]]
    assert parent.signs[146] == 1 and parent.signs[149] == 1
    filled = read_presentation(parent, {"K"})
    assert filled.relators == {int(label): row + [-int(label)]
                               for label, row in archive["filled_self_crossing_relations_rhs"].items()}
    assert filled.word == archive["literal_U1_word"] and archive["exact_U1_meridian"] == 10
    archived_rim = e146["positive_with_R"]
    # Compare the same gate at the other archived spectator filling. This is
    # a source check of its sign and of the lower transport, not a new R test.
    assert archived_rim["relators"]["146"] == [-120, 114, 120, -146]
    assert [144, 146] in archived_rim["U1_visits"]
    return dict(E143_filled_gate=filled.relators[146],
                E146_archived_gate=archived_rim["relators"]["146"],
                E143_filled_K_meridian=archive["exact_U1_meridian"])


def add_saddle(presentation, path, m_foot, lower_foot):
    relation = [*inverse(path), m_foot, *path, -lower_foot]
    return presentation.relators | {0: relation}


def substitute(word, images):
    return free_reduce(letter for signed in word
                       for letter in (images[abs(signed)] if signed > 0 else inverse(images[-signed])))


def parent_to_saddle(parent, raw, old_rows):
    images = {label: [label] for label in parent.generators if label in raw.generators}
    images.update({142: [138], 145: [139], 146: [138], 147: [87],
                   148: [138, 16, -138], 149: [16]})
    assert images.keys() == parent.generators.keys()
    assert {image[0] for image in images.values() if len(image) == 1} == raw.generators.keys()
    checks = {}
    for label, row in parent.relators.items():
        image = substitute(row, images)
        if image:
            reduced = cyclic(image)
            matching = [key for key, relator in old_rows.items()
                        if reduced in rotations(cyclic(relator)) + rotations(cyclic(inverse(relator)))]
            assert matching
            checks[label] = matching
        else:
            checks[label] = "identity"
    assert substitute(parent.word, images) == free_reduce(raw.word)
    assert images[10] == [10]
    return dict(generator_images=images, parent_relator_checks=checks)


def enumerate_s4(presentation, relators):
    counts = []
    for k_type, dot_type in product(sorted(S4_CLASSES), repeat=2):
        domains = {label: set(S4_CLASSES[dot_type if owner == "U0" else k_type])
                   for label, owner in presentation.generators.items()}
        domains[10] = {min(domains[10])}
        tables = list(compatible_tables(relators, domains))
        by_word = Counter()
        separation = None
        for images in colorings(tables, domains):
            assert all(evaluate(row, images) == IDENTITY for row in relators.values())
            assert cycle_type(images[10]) == k_type
            word_image = evaluate(presentation.word, images)
            by_word[cycle_type(word_image)] += 1
            if cycle_type(word_image) != k_type and separation is None:
                separation = dict(U1_image=word_image, K_meridian_image=images[10], meridians=images)
        counts.append(dict(k_type=k_type, old_dot_type=dot_type,
                           U1_types=sorted(by_word.items()), separating_example=separation))
    total = sum(n for row in counts for _, n in row["U1_types"])
    separated = sum(n for row in counts for kind, n in row["U1_types"] if kind != row["k_type"])
    return dict(normalized_assignments=total, separating_assignments=separated, counts=counts)


def main():
    raw_source = read(RAW)["chart_in_raw_slots_and_inherited_printed_arrows"]
    e139 = read(ESD / "e139_survivor_replay.json")
    e142 = read(ESD / "e142_trefoil_gate.json")
    current, = [turn["full_chart"] for turn in e142["turns"] if turn["core_turn"] == 1]
    raw_chart, parent = map(read_rotation, (raw_source, current))
    copies = {int(label): copy for label, copy in e139["full_lower_copy_map"].items()}
    check_actual_parallel(raw_chart, parent, copies)
    archive_checks = calibration(current, parent, read(ESD / "e143_peripheral_replay.json"),
                                 read(ESD / "e146_positive_spectators.json"))
    raw = read_presentation(raw_chart, {"U0", "K", "gamma_l"})
    parent_kept = read_presentation(parent, {"U0", "K"})
    m_foot = raw.arc_after[(51, 3)]
    lower_foot = raw.arc_after[(140, 0)]
    axis = raw.arc_after[(112, 3)]
    high_a = raw.arc_after[(29, 0)]
    assert (m_foot, lower_foot, axis, high_a) == (87, 138, 16, 57)
    assert raw.arc_before[(70, 0)] == m_foot and raw.arc_before[(141, 1)] == lower_foot
    assert raw.arc_before[(135, 0)] == axis
    assert parent_kept.arc_before[(146, 1)] == axis
    assert parent_kept.arc_before[(146, 2)] == m_foot
    assert parent_kept.arc_after[(149, 3)] == parent_kept.arc_before[(144, 1)] == 146
    assert raw_chart.linking[1][3] + raw_chart.linking[1][5] == parent.linking[1][3] == 1

    factors = read(HERE / "exact_band.json")["optimal"]["factors"]
    first, second = factors
    assert first["meridian"] == 2 and second["meridian"] == -3
    projected_whiskers = [free_reduce(high_a if letter > 0 else -high_a for letter in factor["whisker"]
                                       if abs(letter) == 2) for factor in factors]
    assert projected_whiskers == [[high_a, high_a], [high_a, high_a]]
    first_loop = free_reduce(projected_whiskers[0] + [high_a] + list(inverse(projected_whiskers[0])))
    assert first_loop == [high_a]
    # The second central meridian disappears with R, whatever its whisker.
    old_rows = add_saddle(raw, [axis], m_foot, lower_foot)
    trial_rows = add_saddle(raw, [*first_loop, axis], m_foot, lower_foot)
    homomorphism = parent_to_saddle(parent_kept, raw, old_rows)
    assert free_reduce(raw.word) == [51, -28, -139, 138, 26, -9, 10]
    receipt = dict(task="M2C-E27", source_sha256={path.name: digest for path, digest in PINS.items()},
                   copy_labels=copies, before_saddle_generators=raw.generators,
                   before_saddle_Wirtinger_rows=raw.relators, U1_underpasses=raw.u1_visits,
                   reduced_U1_word=free_reduce(raw.word), positive_K_meridian=10,
                   measured_arcs=dict(m_foot=m_foot, lower_foot=lower_foot, trefoil_gate=axis, high_a=high_a),
                   projected_whiskers=projected_whiskers, projected_forward_detour=first_loop,
                   parent_saddle_relation=old_rows[0], chosen_saddle_relation=trial_rows[0],
                   archive_gate_checks=archive_checks, parent_chart_to_saddle=homomorphism,
                   parent_saddle_S4=enumerate_s4(raw, old_rows),
                   chosen_saddle_S4=enumerate_s4(raw, trial_rows))
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
