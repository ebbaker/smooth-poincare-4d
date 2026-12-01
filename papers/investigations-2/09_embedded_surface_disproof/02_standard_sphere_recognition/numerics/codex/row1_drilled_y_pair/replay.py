"""Replay the single-turn pair and a bounded marked-character test with the rim."""
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parents[1]
CHART = "row1_move4_face_replay/receipt.json"
DISK = "row1_cap2_upper_disk/receipt.json"
PARSER = "row1_cap2_upper_disk/independent/replay.py"
DIAGRAM = "row1_pierced_pair/replay.py"
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_DRILLED_Y_20261201.md"
SOURCES = {
    CHART: "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    DISK: "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    PARSER: "f9017832a9446c041b164ec45faeb12533d4c699927a3047f885fa8a2af9cda4",
    DIAGRAM: "254a735fc99a11dec0ddc37a94be80f88743daa4c5195a39210c2645a578515b",
    REQUEST: "fa9bc70889f30372e4396404a064d4a97aca6718986a8a3770ce75f7c2e5a7f4",
}
MOVES = (
    (3, (("10", 3), ("34", 2), ("47", 1))),
    (3, (("12", 0), ("48", 3), ("16", 1))),
    (2, (("12", 0), ("47", 1))),
    (2, (("34", 1), ("48", 0))),
    (2, (("3", 3), ("20", 2))),
    (3, (("8", 2), ("22", 3), ("21", 2))),
    (2, (("2", 1), ("18", 0))),
    (2, (("5", 3), ("8", 2))),
)
PRIMES = (2, 3, 5, 7, 11, 13, 17, 19)


def segment(cycle, first, last):
    start = cycle.index(first)
    length = (cycle.index(last) - start) % len(cycle) + 1
    return (cycle + cycle)[start:start + length]


def crossing_signs(words, first, second):
    signs = {j: e for j, _, e in words[first]}
    return {j: signs[j] for j, _, _ in words[second] if j in signs}


def linking(words, first, second):
    total = sum(crossing_signs(words, first, second).values())
    assert total % 2 == 0
    return total // 2


def construct(chart, disk, parser):
    twins, arrows, cycles = parser["chart_darts"](chart)
    _, _, _, interior = parser["lobe_geometry"](twins, arrows, cycles)
    alpha = segment(cycles["I0"], (11, 0), (4, 3))
    rim = cycles["I1"]
    cap = segment(rim, (11, 1), (4, 0))[::-1]
    m = cycles["m"]
    assert len(alpha) == 8 and len(cap) == 18 and (3, 3) in cap
    assert len({j for j, _ in alpha + cap}) == len(alpha) + len(cap) - 2
    for label, normal, edge, crossing_end in (
        (2, 1, ((6, 0), (11, 0)), 11),
        (3, -1, ((4, 3), (13, 0)), 4),
        (6, -1, ((20, 3), (3, 0)), 3),
    ):
        hit = disk["punctures"][label - 1]
        assert tuple(map(tuple, hit["edge"])) == edge
        assert hit["parameter"] == [1, 2] and hit["sign"] == -normal
        assert interior[edge] == (hit["component"], normal)
        assert crossing_end in {j for j, _ in edge}
    heights = {tuple(d): value for d, value in disk["heights"]}
    assert (heights[20, 3], heights[3, 0]) == (1, -1)
    assert (heights[4, 3], heights[11, 0]) == (1, -1)
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    for j, e in signs.items():
        assert e == -arrows[j, 0][1] * arrows[j, 1][1]

    def visit(j, slot):
        return str(j), "over" if slot % 2 else "under", signs[j]

    def opposite(height):
        return "under" if height == "over" else "over"

    material = alpha[1:-1]
    return_path = cap[1:-1]
    counts = Counter(j for j, _ in material + return_path + m)
    pair = ([], [])
    for j, slot in material + return_path:
        if counts[j] != 2:
            continue
        label, height, sign = visit(j, slot)
        if (j, slot) in return_path:
            sign = -sign
        if j == 3:
            assert (height, sign) == ("over", -1)
            height, sign = opposite(height), -sign
        pair[0].append((label, height, sign))
    for j, slot in m:
        if counts[j] == 2:
            label, height, sign = visit(j, slot)
            if j == 3:
                height, sign = opposite(height), -sign
            if j in {j for j, _ in return_path}:
                sign = -sign
            pair[1].append((label, height, sign))
    assert len(crossing_signs(pair, 0, 1)) == 12
    assert linking(pair, 0, 1) == 1

    # The remaining crossings of rim and m retain their original names.
    # A parallel collar crossing with m receives a K suffix in the triple.
    collar = {str(j) for j, _ in return_path}
    joint_k = [visit(*alpha[0])]
    for label, height, sign in pair[0]:
        if label == "20":
            joint_k.append(visit(*alpha[-1]))
        if label == "22":
            joint_k.extend((("0lower", "over", -1), ("0upper", "under", 1)))
        joint_k.append((label + "K" if label in collar else label, height, sign))
    joint_m, base_m = [], []
    joint_rim, base_rim = [], []
    counts_rim = Counter(j for j, _ in rim + m)
    old_m = {label: (height, sign) for label, height, sign in pair[1]}
    relative_order = {}
    for i, (j, slot) in enumerate(m):
        label = str(j)
        retains_both = label in old_m and label in collar
        if retains_both:
            height, sign = old_m[label]
            copied_visit = (label + "K", height, sign)
            before = interior.get((m[i - 1], m[i]))
            after = interior.get((m[i], m[(i + 1) % len(m)]))
            assert (before is None) != (after is None)
            relative_order[label] = "copy then rim" if before else "rim then copy"
            if before:
                joint_m.append(copied_visit)
        if counts_rim[j] == 2:
            base_m.append(visit(j, slot))
        if counts_rim[j] == 2 or label in old_m:
            joint_m.append(visit(j, slot))
        if retains_both and after:
            joint_m.append(copied_visit)
        if j == 17:
            base_m.extend((("mer1", "over", 1), ("mer2", "under", 1)))
    assert relative_order == dict.fromkeys(("12", "3", "48", "22"), "copy then rim") | dict.fromkeys(
        ("2", "47", "20", "34"), "rim then copy"
    )

    for j, slot in rim:
        if counts_rim[j] == 2:
            base_rim.append(visit(j, slot))
        if counts_rim[j] == 2 or j in (4, 11):
            joint_rim.append(visit(j, slot))
        if (j, slot) == (0, 0):
            joint_rim.append(("0lower", "under", -1))
        if (j, slot) == (0, 1):
            joint_rim.append(("0upper", "over", 1))

    joint = joint_k, joint_m, joint_rim
    target = [("mer1", "under", 1), ("mer2", "over", 1)], base_m, base_rim
    assert [linking(joint, a, b) for a, b in ((0, 1), (0, 2), (1, 2))] == [1, 0, 0]
    return pair, joint, target, alpha, cap, relative_order


def turn_triangle(words, face):
    crossing_visit = {}
    for i, word in enumerate(words):
        for j, (label, height, sign) in enumerate(word):
            slot = 0 if height == "under" else 1 if sign == -1 else 3
            crossing_visit[label, slot] = crossing_visit[label, slot ^ 2] = (i, j)
    new = [word.copy() for word in words]
    counts = []
    used = set()
    for (label, slot), second in zip(face, face[1:] + face[:1], strict=True):
        first = (label, (slot + 1) % 4)
        i, j = crossing_visit[first]
        k, l = crossing_visit[second]
        length = len(words[i])
        assert i == k and (j - l) % length in (1, length - 1)
        assert (i, j) not in used and (k, l) not in used
        used.update(((i, j), (k, l)))
        counts.append(first[1] % 2 + second[1] % 2)
        new[i][j], new[i][l] = new[i][l], new[i][j]
    assert sorted(counts) == [0, 1, 2]
    return tuple(new)


def replay(start, diagram):
    words = start
    steps = []
    for kind, face in MOVES:
        rows, faces = diagram(words)
        cyclic_faces = {
            candidate[i:] + candidate[:i] for candidate in faces for i in range(len(candidate))
        }
        labels = {label for label, _ in face}
        assert face in cyclic_faces and len(labels) == kind
        if kind == 2:
            assert (face[0][1] - face[1][1]) % 2 == 1
            assert {e for word in words for j, _, e in word if j in labels} == {-1, 1}
            result = tuple([visit for visit in word if visit[0] not in labels] for word in words)
        else:
            result = turn_triangle(words, face)
        steps.append({"move": kind, "face": face, "before_count": len(rows)})
        diagram(result)
        words = result

    assert words == (
        [("17", "under", 1), ("22", "over", 1)],
        [("10", "over", 1), ("16", "under", 1), ("21", "over", 1),
         ("10", "under", 1), ("16", "over", 1), ("17", "over", 1),
         ("22", "under", 1), ("21", "under", 1)],
    )
    _, faces = diagram(words)
    hopf_faces = [(("17", 0), ("22", 0)), (("17", 1), ("22", 3))]
    assert all(face in faces for face in hopf_faces)
    return steps, words, hopf_faces


def fox_rows(words, variables):
    under, over, value = {}, {}, {}
    for word, variable in zip(words, variables, strict=True):
        previous = next(label for label, height, _ in reversed(word) if height == "under")
        for label, height, sign in word:
            if height == "over":
                over[label] = previous
            else:
                under[label] = previous, sign
                value[label] = variable
                previous = label
    labels = sorted(under)
    indices = {label: i for i, label in enumerate(labels)}
    rows = []
    for label in labels:
        incoming, sign = under[label]
        o = over[label]
        row = [0] * len(labels)
        row[indices[incoming]] += 1 if sign == 1 else value[o]
        row[indices[o]] += sign * (value[incoming] - 1)
        row[indices[label]] -= value[o] if sign == 1 else 1
        assert sum(row[i] * (value[j] - 1) for i, j in enumerate(labels)) == 0
        rows.append(row)
    return rows


def rank(rows, prime):
    rows = [[a % prime for a in row] for row in rows]
    count = 0
    for c in range(len(rows[0])):
        pivot = next((i for i in range(count, len(rows)) if rows[i][c]), None)
        if pivot is None:
            continue
        rows[count], rows[pivot] = rows[pivot], rows[count]
        inverse = pow(rows[count][c], -1, prime)
        for i in range(count + 1, len(rows)):
            if rows[i][c]:
                coefficient = rows[i][c] * inverse
                rows[i][c:] = [
                    (a - coefficient * b) % prime
                    for a, b in zip(rows[i][c:], rows[count][c:], strict=True)
                ]
        count += 1
    return count


def character_comparison(joint, target):
    census = {}
    for prime in PRIMES:
        dimensions = Counter()
        for variables in product(range(1, prime), repeat=3):
            if variables == (1, 1, 1):
                continue
            matrices = [fox_rows(words, variables) for words in (joint, target)]
            source, control = [len(rows) - 1 - rank(rows, prime) for rows in matrices]
            assert source == control, (prime, variables, source, control)
            dimensions[source] += 1
        assert sum(dimensions.values()) == (prime - 1) ** 3 - 1
        census[prime] = dict(sorted(dimensions.items()))
    return census


def main():
    for source, expected in SOURCES.items():
        assert sha256((BASE / source).read_bytes()).hexdigest() == expected, source
    diagram = runpy.run_path(str(BASE / DIAGRAM))["diagram"]
    parser = runpy.run_path(str(BASE / PARSER))
    chart = json.loads((BASE / CHART).read_bytes())["spherogram_endpoint"]
    disk = json.loads((BASE / DISK).read_bytes())["full"]["witnesses"][0]
    pair, joint, target, alpha, cap, relative_order = construct(chart, disk, parser)
    pair_pd, _ = diagram(pair)
    joint_pd, _ = diagram(joint)
    target_pd, _ = diagram(target)
    assert (len(pair_pd), len(joint_pd), len(target_pd)) == (15, 30, 16)
    steps, terminal, hopf_faces = replay(pair, diagram)
    return {
        "task": "SSR-E03cz",
        "input_head": "6945e9e9c890",
        "input_sha256": SOURCES,
        "date": "2026-12-01 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "material_interval": alpha,
        "reverse_rim_interval": cap,
        "pair_words_K_m": pair,
        "pair_pd": pair_pd,
        "reidemeister_replay": steps,
        "terminal_words_K_m": terminal,
        "terminal_meridian_box_faces": hopf_faces,
        "triple_rim_crossing_order_on_m": relative_order,
        "triple_words_K_m_rim": joint,
        "triple_pd": joint_pd,
        "meridian_control_words_K_m_rim": target,
        "meridian_control_pd": target_pd,
        "joint_and_control_H1_dimension_histograms_by_prime": character_comparison(joint, target),
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
