"""Finite permutation witnesses for a fixed relator in the E26 comparison."""

from functools import lru_cache
from itertools import permutations


def inverse_permutation(permutation):
    inverse = [0] * len(permutation)
    for source, target in enumerate(permutation):
        inverse[target] = source
    return tuple(inverse)


def cycle_type(permutation):
    seen = set()
    lengths = []
    for point in range(len(permutation)):
        length = 0
        while point not in seen:
            seen.add(point)
            point = permutation[point]
            length += 1
        if length:
            lengths.append(length)
    return tuple(sorted(lengths))


@lru_cache(maxsize=8)
def assignments(degree):
    all_images = tuple((p, inverse_permutation(p)) for p in permutations(range(degree)))
    representatives = {}
    for pair in all_images:
        representatives.setdefault(cycle_type(pair[0]), pair)
    return tuple(representatives.values()), all_images


def compile_word(word):
    return tuple("xXyY".index(letter) for letter in reversed(word))


def apply_word(start, word, images):
    point = start
    for letter in word:
        point = images[letter][point]
    return point


def signed_conjugacy_orbit(permutation, images):
    """Orbit by conjugation in the generated finite subgroup, including inversion."""
    members = {permutation, inverse_permutation(permutation)}
    pending = list(members)
    x, x_inverse, y, y_inverse = images
    for current in pending:
        for generator, inverse in ((x, x_inverse), (y, y_inverse)):
            conjugate = tuple(generator[current[i]] for i in inverse)
            if conjugate not in members:
                pending.append(conjugate)
                members.add(conjugate)
    return members


def witnesses(held, comparisons, max_degree=7, *, subgroup=True):
    """Separate the supplied partner pairs using images of F(x,y)/<<held>>.

    Images are one-line, zero-based permutations, composing right to left.
    A surviving None means every tested assignment failed to separate the pair.
    The degree counters include a partial last degree if all pairs separate.
    """
    if not 2 <= max_degree <= 9:
        raise ValueError("the maximum degree must be in 2..9")
    comparisons = list(comparisons)
    held_program = compile_word(held)
    programs = {word: compile_word(word) for pair in comparisons for word in pair}
    pending = list(enumerate(comparisons))
    result = [None] * len(pending)
    degrees = []

    for degree in range(2, max_degree + 1):
        if not pending:
            break
        x_choices, y_choices = assignments(degree)
        identity = tuple(range(degree))
        tested = killed = 0
        for x_pair in x_choices:
            for y_pair in y_choices:
                tested += 1
                images = x_pair + y_pair
                if not all(apply_word(i, held_program, images) == i for i in identity):
                    continue
                killed += 1
                evaluations = {}
                conjugacy_orbits = {}

                def evaluate(word):
                    if word not in evaluations:
                        image = tuple(apply_word(i, programs[word], images) for i in identity)
                        evaluations[word] = image, cycle_type(image)
                    return evaluations[word]

                survivors = []
                for index, (native, target) in pending:
                    native_image, native_cycles = evaluate(native)
                    target_image, target_cycles = evaluate(target)
                    if native_cycles != target_cycles:
                        method = "cycle_type"
                        orbit_size = None
                    elif not subgroup or target_image in (native_image, inverse_permutation(native_image)):
                        survivors.append((index, (native, target)))
                        continue
                    else:
                        if native_image not in conjugacy_orbits:
                            conjugacy_orbits[native_image] = signed_conjugacy_orbit(native_image, images)
                        orbit = conjugacy_orbits[native_image]
                        if target_image in orbit:
                            survivors.append((index, (native, target)))
                            continue
                        method = "signed_conjugacy_in_generated_subgroup"
                        orbit_size = len(orbit)
                    result[index] = {
                        "degree": degree,
                        "method": method,
                        "x_image": images[0],
                        "y_image": images[2],
                        "held_image": identity,
                        "native_partner_image": native_image,
                        "target_partner_image": target_image,
                        "native_partner_cycle_type": native_cycles,
                        "target_partner_cycle_type": target_cycles,
                    }
                    if orbit_size is not None:
                        result[index]["native_signed_conjugacy_orbit_size"] = orbit_size
                pending = survivors
                if not pending:
                    break
            if not pending:
                break
        possible = len(x_choices) * len(y_choices)
        degrees.append({
            "degree": degree,
            "assignments_possible": possible,
            "assignments_tested": tested,
            "held_identity_assignments": killed,
            "degree_exhausted": tested == possible,
            "surviving_pairs": len(pending),
        })
    return result, {"degrees": degrees, "pairs": len(comparisons), "survivors": len(pending)}
