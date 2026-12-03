"""Read and check the R26 retained-rim saddle quotient for E26."""

import json

from check_group import (
    BASING, COMPONENTS, ESD, HERE, IDENTITY, SOURCES as E18_SOURCES, S4, S4_CLASSES,
    Presentation, colorings, compatible_tables, component_domains, conjugate, cycle_from_after,
    cycle_type, evaluate, read_json, read_rotation, rotate,
)
from dotted_words import inverse, reduce_word
from short_paths import substitute
from three_dots import RAW, presentation


LOWER = 138
MERIDIAN = 10
SOURCES = {
    "raw": "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    **E18_SOURCES,
    "exact_band.json": "8a1701c59370eafb9a15e9c3dbafd1a808c344c4548dd504aaf85ccf96049590",
}


def restricted(chart, slots):
    rotation = read_rotation(chart)
    cycles = tuple(rotation.cycles.values())
    record = presentation(cycles, rotation.signs, slots)
    # The lower component has no retained crossing. Use its full outgoing
    # under-label 138 for the single meridian instead of the empty-arc sentinel.
    def label(var):
        return LOWER if var == -6 else var

    rows = {c: (-s * label(o), label(a), s * label(o), -c) for c, a, o, s in record["relations"]}
    owners = {label(g): COMPONENTS[i] for g, i in record["owners"].items()}
    outgoing = {dart: label(g) for dart, g in record["outgoing"].items()}
    visits = [(c, rotation.signs[c] * label(record["over"][c]))
              for c, slot in cycle_from_after(rotation.cycles["U1"], BASING)
              if slot % 2 == 0 and c in record["over"]]
    return rotation, outgoing, Presentation(rows, owners, {}, {}, visits)


def next_dart(cycle, outgoing):
    return cycle_from_after(cycle, rotate(outgoing))[0]


def verify_parent(raw, positive, printed, gate, foot):
    rows = positive.relators
    assert rows[146] == (-gate, foot, gate, -146)
    assert rows[147] == (gate, 146, -gate, -147)
    assert rows[148] == (146, gate, -146, -148)
    assert rows[149] == (-146, 148, 146, -149)
    images = {g: (g,) for g in raw.generators if g != LOWER}
    images.update({146: (LOWER,), 147: (foot,), 148: (LOWER, gate, -LOWER), 149: (gate,)})
    lower_image = (-gate, foot, gate)
    assert {c: substitute(row, images) for c, row in rows.items() if c < 146} == raw.relators
    for c in (146, 147, 148, 149):
        assert substitute(substitute(rows[c], images), {g: lower_image if g == LOWER else (g,)
                                                        for g in raw.generators}) == ()
    assert substitute(positive.word, images) == reduce_word(raw.word)

    old = {int(g): tuple(p) for g, p in printed["meridian_images"].items()}
    assert set(old) == set(positive.generators)
    assert all(evaluate(row, old) == IDENTITY for row in rows.values())
    assert {int(g): tuple(row) for g, row in printed["relators"].items()} == rows
    assert [tuple(v) for v in printed["U1_visits"]] == positive.u1_visits
    new = {g: old[g if g != LOWER else 146] for g in raw.generators}
    assert all(evaluate(row, new) == IDENTITY for row in raw.relators.values())
    assert evaluate(lower_image, new) == new[LOWER]
    assert evaluate(raw.word, new) == evaluate(positive.word, old) == IDENTITY
    assert new[MERIDIAN] == (2, 1, 4, 3)
    return {"positive_relators": rows, "positive_U1_visits": positive.u1_visits,
            "positive_generators_in_saddle": images, "E146_images_on_raw": dict(sorted(new.items())),
            "U1_image": IDENTITY, "K_meridian_image": new[MERIDIAN]}


def high_detours(record, q):
    factors = record["optimal"]["factors"]
    basis = {1: (1,), 2: (2,), 3: (3,)}
    projected_basis = {1: (), 2: (), 3: (q,)}
    full, projected, trace = (), (), []
    for factor in factors:
        whisker = tuple(factor["whisker"])
        meridian = factor["meridian"]
        term = whisker + (meridian,) + inverse(whisker)
        full = reduce_word(full + substitute(term, basis))
        projected = reduce_word(projected + substitute(term, projected_basis))
        trace.append({"station": meridian, "whisker": whisker,
                      "projected_whisker": substitute(whisker, projected_basis),
                      "projected_factor": substitute(term, projected_basis)})
    assert [factor["station"] for factor in trace] == [2, -3]
    assert full == tuple(record["adjusted_basing"])
    assert projected == (-q,)
    return trace, projected


def exact_relator_read(raw, q):
    """Verify the printed equations used for the exact marked-loop reduction."""
    rows = {c: row[:-1] for c, row in raw.relators.items()}
    z, x, h, y, d, t, p = 2, 10, 16, 20, 22, 120, 114
    identity = {g: (g,) for g in raw.generators}

    def using(word, replacements):
        return substitute(word, identity | replacements)

    assert using(rows[3], {73: rows[73]}) == (74,)
    assert using(rows[47], {46: rows[46]}) == (d,)
    assert using(rows[h], {47: (d,)}) == (-x, d, x)
    assert rows[z] == (d, y, -d)
    assert using(rows[y], {76: rows[76]}) == (78,)
    assert using(rows[q], {85: rows[85]}) == (77,)
    assert rows[77] == (t, 75, -t) and rows[78] == (-t, q, t)
    assert rows[75] == (-60, z, 60) and rows[74] == (-z, 60, z)
    assert using(rows[t], {119: rows[119]}) == (12,)
    assert rows[12] == (y, h, -y)
    assert using(rows[60], {t: rows[12]}) == (h,)
    assert using(rows[p], {113: rows[113]}) == (48,)
    assert rows[48] == (y, x, -y)
    assert using(rows[34], {59: rows[59]}) == (3,)
    assert using(rows[x], {34: (74,), 47: (d,)}) == (-d, 74, d)
    assert using(rows[109], {110: rows[110]}) == (p,)
    assert using(rows[21], {109: (p,)}) == (-59, p, 59)
    assert using(rows[45], {21: (-59, p, 59)}) == (-y, -59, p, 59, y)
    assert using((-y, -59, p, 59, y), {59: (y, 74, -y), p: rows[48]}) == (-74, x, 74)
    assert using(rows[113], {48: (p,)}) == rows[110]
    assert using(rows[119], {12: (t,)}) == (-q, t, q)
    word = using(raw.word, {3: (74,), 113: (110,), 119: (-q, t, q), 47: (d,), 60: (h,)})
    assert word == (-d, 45, -74, h, -t, -q, t, q, LOWER, -d, x)
    word = using(word, {45: (-74, x, 74)})
    word = using(word, {74: (d, x, -d), h: (-x, d, x)})
    assert word == (-t, -q, t, q, LOWER, -d, x)
    assert using((-z, h, z), {z: (d, y, -d)}) == (d, -y, -d, h, d, y, -d)
    assert using((-t, p, t), {t: (y, h, -y), p: (y, x, -y)}) == (y, -h, x, h, -y)
    assert using((-h, x, h), {h: (-x, d, x)}) == using((-h, d, x), {h: (-x, d, x)})
    assert using((-y, q, y), {q: (t, y, -t)}) == (-y, t, y, -t, y)
    assert using((-y, t, y, -t, y), {t: (y, h, -y)}) == (h, y, -h)
    assert using((z, d, -y, -d, x), {z: (d, y, -d)}) == (x,)
    return {"using_raw_rows": sorted(rows), "U1_reduced_before_foot_relation": (-y, q, LOWER, -d, x),
            "parent_lower_meridian_reduced": (d,), "E26_lower_meridian_reduced": (y, d, -y),
            "parent_U1_reduced": (-y, q, x), "E26_U1_reduced": (x,)}


def s4_assignments(raw, lower_images, comparison, q):
    # Eliminate the lower meridian exactly using the foot relation. Every raw
    # coloring of R and m then extends uniquely, separately for each band.
    owners = {g: owner for g, owner in raw.generators.items() if g != LOWER}
    space = Presentation(raw.relators, owners, {}, {}, [])
    trials = []
    for m_type, m_class in S4_CLASSES.items():
        m_color = min(m_class)
        centralizer = [p for p in S4 if conjugate(m_color, p) == m_color]
        for r_type, r_class in S4_CLASSES.items():
            domains = component_domains(space, m_type, r_type)
            tables = tuple(compatible_tables(raw.relators, domains))
            for r_color in r_class:
                if r_color != min(conjugate(r_color, p) for p in centralizer):
                    continue
                stabilizer = [p for p in centralizer if conjugate(r_color, p) == r_color]
                fixed = {MERIDIAN: {m_color}, q: {r_color}}
                trial = {"m_meridian_10": m_color, "R_meridian_q": r_color, "colorings": []}
                for color in colorings(tables, domains | fixed):
                    assert all(evaluate(row, color) == IDENTITY for row in raw.relators.values())
                    order = sorted(owners)
                    colors = tuple(color[g] for g in order)
                    representative = colors == min(tuple(conjugate(c, p) for c in colors) for p in stabilizer)
                    outputs = {}
                    for case, lower in lower_images.items():
                        full = color | {LOWER: evaluate(lower, color)}
                        u1 = evaluate(raw.word, full)
                        expected = comparison[f"{case}_U1_reduced"]
                        assert u1 == evaluate(expected, full)
                        outputs[case] = {"lower": full[LOWER], "U1": u1,
                                         "U1_equals_m10": u1 == m_color,
                                         "U1_separates_from_m10": cycle_type(u1) != m_type}
                    trial["colorings"].append({"images_in_generator_order": colors,
                                               "residual_orbit_representative": representative,
                                               "outputs": outputs})
                trials.append(trial)
    all_colorings = [color for trial in trials for color in trial["colorings"]]
    counts = {"anchor_pairs": len(trials), "anchor_normalized_colorings": len(all_colorings),
              "conjugacy_orbits": sum(color["residual_orbit_representative"] for color in all_colorings)}
    for case in lower_images:
        counts[case] = {key: sum(color["outputs"][case][key] for color in all_colorings)
                        for key in ("U1_equals_m10", "U1_separates_from_m10")}
    return {"raw_generator_order": sorted(owners), "counts": counts, "anchor_trials": trials}


def main():
    raw_input, _ = read_json(RAW, SOURCES["raw"])
    e142, _ = read_json(ESD / "e142_trefoil_gate.json", SOURCES["e142_trefoil_gate.json"])
    e146, _ = read_json(ESD / "e146_positive_spectators.json", SOURCES["e146_positive_spectators.json"])
    detours, _ = read_json(HERE / "exact_band.json", SOURCES["exact_band.json"])
    turn, = [t for t in e142["turns"] if t["core_turn"] == 1]
    rotation, outgoing, raw = restricted(raw_input["chart_in_raw_slots_and_inherited_printed_arrows"], (2, 3, 5))
    slid, slid_outgoing, positive = restricted(turn["full_chart"], (2, 3))
    assert (len(raw.relators), len(positive.relators)) == (29, 33)
    assert raw.generators[LOWER] == "gamma_l" and raw.generators[MERIDIAN] == "K"
    assert set(raw.relators) == set(raw.generators) - {LOWER}
    endpoints = (("K", (51, 1), (70, 0)), ("gamma_l", (140, 2), (141, 1)), ("K", (112, 1), (135, 0)))
    for name, start, end in endpoints:
        assert next_dart(rotation.cycles[name], start) == end
    assert next_dart(slid.cycles["K"], (51, 1)) == (146, 2)
    assert next_dart(slid.cycles["K"], (146, 0)) == (149, 3)
    assert slid.signs[146] == 1 and slid_outgoing[146, 3] == outgoing[112, 1]
    foot, lower, gate, q = [outgoing[key] for key in ((51, 1), (140, 2), (112, 1), (4, 2))]
    assert (foot, lower, gate, q) == (114, LOWER, 120, 86)
    assert (19, 2) not in outgoing and (29, 2) not in outgoing
    parent = verify_parent(raw, positive, e146["positive_with_R"], gate, foot)
    stations, band = high_detours(detours, q)
    bands = {"parent": (), "E26": band}
    transporters = {label: new_band + (gate,) for label, new_band in bands.items()}
    lower_images = {label: inverse(word) + (foot,) + word for label, word in transporters.items()}
    proof = exact_relator_read(raw, q)
    s4 = s4_assignments(raw, lower_images, proof, q)
    result = {"task": "SP4-M2C E26", "inputs_sha256": SOURCES, "raw_relators": raw.relators,
              "raw_generator_owners": dict(sorted(raw.generators.items())),
              "raw_U1_basing_after": BASING, "raw_U1_visits": raw.u1_visits,
              "raw_meridian_foot_and_axis_edges": endpoints,
              "natural_positive_K_meridian": MERIDIAN, "marked_rim_q": {"outgoing_dart": (4, 2), "arc": q},
              "foot_meridians": {"trefoil": foot, "lower": LOWER}, "positive_trefoil_gate": gate,
              "two_high_detours": stations, "bands_before_gate": bands, "foot_transporters": transporters,
              "lower_meridian_relations_rhs": lower_images, "old_E146_control": parent,
              "exact_marked_comparison": proof, "S4": s4}
    print(json.dumps(result, separators=(",", ":")))


if __name__ == "__main__":
    main()
