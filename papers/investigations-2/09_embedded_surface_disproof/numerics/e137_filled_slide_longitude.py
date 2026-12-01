"""Verify the marked (m + lower)-slide longitude obstruction in S4."""
from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / "02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json"
DIGEST = "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"
M_PORT, LOWER_PORT = (51, 1), (140, 2)
IDENTITY = (0, 1, 2, 3)
COLORS = {
    (1, 2, 3, 0): (3, 5, 12, 16, 34, 37, 49, 59, 60, 65, 66, 73, 74,
                   81, 82, 99, 100, 119, 120, 131, 132, 133, 134, 135, 136),
    (1, 3, 0, 2): (9, 21, 22, 30, 31, 45, 46, 47, 79, 80, 123, 124, 125, 126),
    (3, 2, 0, 1): (10, 48, 55, 56, 70, 87, 88, 89, 90, 109, 110, 113, 114, 138, 140),
}


def turn(dart, step=2):
    return dart[0], (dart[1] + step) % 4


def mates_from_pd(raw):
    edges = defaultdict(list)
    for crossing, row in zip(raw["crossing_labels"], raw["pd"], strict=True):
        for slot, edge in enumerate(row):
            edges[edge].append((crossing, slot))
    mates = {}
    for first, second in edges.values():
        mates[first], mates[second] = second, first
    assert len(mates) == 512
    return mates


def follow_face(mates, first):
    face, dart = [], first
    while dart not in face:
        face.append(dart)
        dart = turn(mates[dart], -1)
    assert dart == first
    return face


def cut(word, port, mates):
    head = port if port in word else mates[port]
    index = word.index(head)
    return word[index:] + word[:index]


def diagram(data):
    raw = data["chart_in_raw_slots_and_inherited_printed_arrows"]
    assert data["ordered_components"] == ["U0", "U1", "U2", "m", "gamma_u", "gamma_l"]
    words = [tuple(map(tuple, cycle)) for cycle in raw["component_entries_by_live_slot"]]
    mates = mates_from_pd(raw)
    assert all(mates[turn(dart)] == next_dart for word in words
               for dart, next_dart in zip(word, word[1:] + word[:1]))
    face = follow_face(mates, M_PORT)
    assert face == [(51, 1), (70, 3), (137, 0), (140, 2), (141, 0),
                    (135, 0), (112, 0), (116, 1), (87, 1)]
    assert len({label for label, slot in face}) == len(face)
    assert (M_PORT in words[3]) == (LOWER_PORT in words[5])
    assert M_PORT in words[3] or mates[M_PORT] in words[3]
    assert LOWER_PORT in words[5] or mates[LOWER_PORT] in words[5]
    assert len({label for label, slot in words[5]}) == len(words[5])
    for port in (M_PORT, LOWER_PORT):
        for row in data["material"]:
            edge = row.get("edge", row.get("edge_from_old_germ"))
            if edge and set(map(tuple, edge)) == {port, mates[port]}:
                assert row.get("fraction_from_first_dart", row.get("fraction")) != [1, 2]
    slide = cut(words[3], M_PORT, mates) + cut(words[5], LOWER_PORT, mates)
    proposed = [*words[:3], slide]
    visits = Counter(crossing for word in proposed for crossing, _ in word)
    quartet = [tuple(dart for dart in word if visits[dart[0]] == 2) for word in proposed]
    chart_signs = dict(zip(raw["crossing_labels"], raw["crossing_signs"], strict=True))
    assert len({crossing for crossing, count in visits.items() if count == 2}) == 102
    assert len({crossing for crossing, slot in quartet[1]}) == len(quartet[1])
    slide_labels = {crossing for crossing, slot in quartet[3]}
    signed_sums = [sum(chart_signs[crossing] for crossing, _ in word if crossing in slide_labels)
                   for word in quartet[:3]]
    assert signed_sums == [0, 2, 0]
    incidences = [total // 2 for total in signed_sums]
    assert data["raw_printed_linking_matrix"][3][5] == 0
    return quartet, chart_signs, face, [mates[M_PORT], mates[LOWER_PORT]], incidences


def wirtinger(words, signs):
    owner, above, before, orders = {}, {}, {}, []
    for component, word in enumerate(words):
        underpasses = [label for label, slot in word if slot % 2 == 0]
        assert underpasses
        orders.append(underpasses)
        arc = underpasses[-1]
        for crossing, slot in word:
            if slot % 2:
                above[crossing] = arc
            else:
                before[crossing] = arc
                arc = crossing
                owner[arc] = component
    relations = {}
    signed = {d for word in words for d in word}
    for crossing in sorted(before):
        sign = signs[crossing]
        assert sign == (1 if ((crossing, 0) in signed) != ((crossing, 1) in signed) else -1)
        over = above[crossing]
        relations[crossing] = (-sign * over, before[crossing], sign * over, -crossing)
    assert set(relations) == set(owner) == set(above)
    longitude = tuple(signs[crossing] * above[crossing] for crossing in orders[1])
    assert all(owner[abs(letter)] != 1 for letter in longitude)
    return owner, relations, longitude, orders[3][-1]


def compose(left, right):
    return tuple(left[value] for value in right)


def inverse(permutation):
    return tuple(permutation.index(value) for value in range(len(permutation)))


def cycle_type(permutation):
    unseen = set(range(len(permutation)))
    sizes = []
    while unseen:
        seed = value = min(unseen)
        size = 0
        while value in unseen:
            unseen.remove(value)
            size += 1
            value = permutation[value]
        assert value == seed
        sizes.append(size)
    return sorted(sizes)


def main():
    raw = SOURCE.read_bytes()
    assert sha256(raw).hexdigest() == DIGEST
    quartet, signs, face, mates, incidences = diagram(json.loads(raw))
    owner, relations, longitude, meridian = wirtinger(quartet, signs)
    colors = {arc: image for image, arcs in COLORS.items() for arc in arcs}
    assert set(colors) == {arc for arc in owner if owner[arc] == 3}
    assert len(colors) == sum(map(len, COLORS.values()))
    filled = {arc for arc in owner if owner[arc] != 3}

    def image(word):
        result = IDENTITY
        for letter in word:
            factor = colors.get(abs(letter), IDENTITY)
            result = compose(result, factor if letter > 0 else inverse(factor))
        return result

    assert len(relations) == 102
    assert all(image(relator) == IDENTITY for relator in relations.values())
    assert all(image((arc,)) == IDENTITY for arc in filled)
    filled_word = [letter for letter in longitude if abs(letter) not in filled]
    lon_image, mer_image = image(longitude), image((meridian,))
    assert cycle_type(lon_image) == [1, 1, 2]
    assert cycle_type(mer_image) == [4]
    print(json.dumps({
        "chart_sha256": DIGEST, "clockwise_face_from_m_port": face,
        "band_ports": [M_PORT, LOWER_PORT], "port_mates": mates, "foot_fractions": [[1, 2], [1, 2]],
        "signed_dot_incidence": incidences, "quartet_crossings_checked": len(relations),
        "filled_dots": ["U0", "U1", "U2"], "filled_arc_count": len(filled),
        "meridian_permutation_classes": [[list(p), list(arcs)] for p, arcs in COLORS.items()],
        "longitude_raw": longitude, "longitude_filled": filled_word, "slide_meridian": meridian,
        "longitude_image": lon_image, "slide_meridian_image": mer_image,
        "cycle_types": [cycle_type(lon_image), cycle_type(mer_image)],
    }, indent=2))


if __name__ == "__main__":
    main()
