"""Verify the E87b filled-exterior witnesses against both signed receipts."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path


SSR = Path(__file__).resolve().parents[2] / "02_standard_sphere_recognition/numerics/codex"
SEED_LABELS = (48, 28, 3, 0, 41)


def read(directory, expected_sha256):
    content = (SSR / directory / "receipt.json").read_bytes()
    assert sha256(content).hexdigest() == expected_sha256
    return json.loads(content)


def trace_spectators(cycles):
    spectators = {name: path for name, path in cycles.items() if name != "K"}
    visits = Counter(label for path in spectators.values() for label, _ in path)
    incoming, over = {}, {}
    for path in spectators.values():
        current = next(label for label, slot in reversed(path)
                       if slot % 2 == 0 and visits[label] == 2)
        for label, slot in path:
            if slot % 2 == 1:
                # Keep these reads even at deleted crossings. They give
                # the over-arc encountered by the old path K.
                over[label] = current
            elif visits[label] == 2:
                incoming[label] = current
                current = label
    return visits, incoming, over


def delete_moving_component(cycles, visits):
    return {name: [visit for visit in path if visits[visit[0]] == 2]
            for name, path in cycles.items() if name != "K"}


def compose(left, right):
    return tuple(left[value - 1] for value in right)


def inverse(permutation):
    return tuple(permutation.index(i) + 1 for i in range(1, len(permutation) + 1))


def conjugate(arc, over, sign):
    if sign < 0:
        over = inverse(over)
    return compose(inverse(over), compose(arc, over))


def fill_assignment(relators, seeds):
    assignment = dict(zip(SEED_LABELS, seeds, strict=True))
    while True:
        count = len(assignment)
        for outgoing, incoming, over, sign in relators:
            if over not in assignment:
                continue
            if incoming in assignment:
                value = conjugate(assignment[incoming], assignment[over], sign)
                assert assignment.setdefault(outgoing, value) == value
            elif outgoing in assignment:
                assignment[incoming] = conjugate(
                    assignment[outgoing], assignment[over], -sign)
        if len(assignment) == count:
            break
    assert len(assignment) == len(relators)
    assert all(assignment[out] == conjugate(assignment[inc], assignment[over], sign)
               for out, inc, over, sign in relators)
    return dict(sorted(assignment.items()))


def evaluate(assignment, word):
    degree = len(next(iter(assignment.values())))
    image = tuple(range(1, degree + 1))
    for label, exponent in word:
        permutation = assignment[label]
        image = compose(image, permutation if exponent > 0 else inverse(permutation))
    return image


def cycle_type(permutation):
    unseen = set(range(1, len(permutation) + 1))
    lengths = []
    while unseen:
        i = min(unseen)
        length = 0
        while i in unseen:
            unseen.remove(i)
            i = permutation[i - 1]
            length += 1
        lengths.append(length)
    return sorted(lengths)


def run():
    first = read("row1_drilled_y_joint_dot",
                 "efee8d9c851d9ecd90aeffca7e19830b6ede956008e2e6bd1061851d641d857a")
    second = read("row1_drilled_y_joint_check",
                  "26cee806e11b25216f4d095e75a7078c5464b1d08c383368e70f9ec3c90d9a5e")
    trial = first["diagram_component_cycles"]["trial"]
    control = first["diagram_component_cycles"]["control"]
    for name, cycles in (("trial", trial), ("control", control)):
        independent = second["records"][name]["component_cycles"]
        independent = {("G" if k == "gamma_u" else k): v for k, v in independent.items()}
        assert cycles == independent
        labels = {label for path in cycles.values() for label, _ in path}
        assert all(first["signs"][str(j)] == second["crossing_signs"][str(j)]
                   for j in labels)
    signs = {int(label): sign for label, sign in first["signs"].items()}

    visits, incoming, over = trace_spectators(trial)
    retained = [j for j, count in visits.items() if count == 2]
    assert len(retained) == len(incoming) == 37
    relators = [(j, incoming[j], over[j], signs[j]) for j in sorted(retained)]
    control_visits, _, _ = trace_spectators(control)
    assert delete_moving_component(trial, visits) == delete_moving_component(
        control, control_visits)
    j = trial["m"].index([17, 3])
    assert trial["m"][j - 1:j + 2] == [[48, 0], [17, 3], [54, 0]]
    j = control["m"].index([301, 3])
    assert control["m"][j - 1:j + 3] == [[48, 0], [301, 3], [302, 0], [54, 0]]
    assert control["K"] == [[301, 0], [302, 3]]
    assert signs[17] == signs[301] == signs[302] == 1

    underpasses = [label for label, slot in trial["K"] if slot % 2 == 0]
    assert underpasses[:3] == [11, 18, 17]
    word = [(over[j], signs[j]) for j in underpasses]
    assert word == [(42, -1), (46, -1), (48, 1), (12, -1), (12, 1),
                    (20, 1), (60, 1), (22, 1), (26, -1)]
    prefix = word[:2]
    meridian = prefix + [(over[17], 1)] + [(j, -e) for j, e in reversed(prefix)]

    # The affine reflections x -> c-x (mod 3) give permutations on
    # 1,2,3 by relabelling x as x+1.
    reflection_seeds = [tuple((c - x) % 3 + 1 for x in range(3))
                        for c in (0, 1, 2, 1, 1)]
    witnesses = {
        "S3_reflections": fill_assignment(relators, reflection_seeds),
        "S4": fill_assignment(relators, ((1, 2, 4, 3), (1, 3, 2, 4), (2, 1, 3, 4),
                                         (1, 3, 4, 2), (2, 1, 4, 3))),
    }
    images = {key: [evaluate(assignment, path) for path in (word, meridian)]
              for key, assignment in witnesses.items()}
    types = {key: [cycle_type(image) for image in pair] for key, pair in images.items()}
    assert images["S3_reflections"] == [(2, 1, 3), (3, 2, 1)]
    assert images["S4"] == [(2, 4, 1, 3), (4, 2, 3, 1)]
    assert types == {"S3_reflections": [[1, 2], [1, 2]], "S4": [[4], [1, 1, 2]]}
    return {
        "spectator_relators_out_in_over_sign": relators,
        "trial_underpasses": underpasses,
        "old_trial_and_based_meridian": [word, meridian],
        "images": images,
        "cycle_types": types,
        "assignments": witnesses,
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
