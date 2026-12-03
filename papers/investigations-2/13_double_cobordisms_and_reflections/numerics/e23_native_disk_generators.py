"""Check the two native disk paths and the frozen E23 deletion order."""

import argparse
from collections import Counter
from pathlib import Path
from runpy import run_path


RELATORS = ("XyyxYYY", "XyxxYXX")
PATH_COUNTS = {"x": (50, 9), "y": (25, 4)}


def capture_disk_paths(source):
    # Observe the exact paths passed to the master's own check during main().
    main = source["main"]
    namespace = main.__globals__
    check_disk = namespace["check_disk"]
    paths = {}

    def observe(path, boundary):
        assert boundary not in paths
        paths[boundary] = tuple(path)
        return check_disk(path, boundary)

    namespace["check_disk"] = observe
    try:
        main()
    finally:
        namespace["check_disk"] = check_disk
    assert set(paths) == set(PATH_COUNTS)
    return paths


def find_conjugate(defect, inverse, reduce_word):
    """Recover w and the sign from a freely reduced nontrivial defect."""
    prefix = ""
    core = defect
    while len(core) >= 2 and core[0] == inverse(core[-1]):
        prefix += core[0]
        core = core[1:-1]

    matches = []
    for index, relator in enumerate(RELATORS, start=1):
        for sign, signed in ((1, relator), (-1, inverse(relator))):
            for cut in range(len(signed)):
                if core == signed[cut:] + signed[:cut]:
                    whisker = reduce_word(prefix + inverse(signed[:cut]))
                    assert reduce_word(whisker + signed + inverse(whisker)) == defect
                    matches.append((index, sign, whisker))
    assert len(matches) == 1, (defect, matches)
    return matches[0]


def native_generators(paths, inverse, reduce_word, show_defects):
    generators = {}
    for boundary in ("x", "y"):
        path = paths[boundary]
        assert path[0] == boundary and path[-1] == ""
        telescope = ""
        counts = Counter()
        for step, (before, after) in enumerate(zip(path, path[1:]), start=1):
            defect = reduce_word(before + inverse(after))
            telescope = reduce_word(telescope + defect)
            if not defect:
                continue
            index, sign, whisker = find_conjugate(defect, inverse, reduce_word)
            counts[index, sign] += 1
            normalized = defect if sign == 1 else inverse(defect)
            relator = RELATORS[index - 1]
            assert reduce_word(whisker + relator + inverse(whisker)) == normalized
            generators.setdefault(normalized, (index, whisker))
            if show_defects:
                print(f"step {boundary} {step}: r{index}^{sign} "
                      f"whisker={whisker or '(empty)'} defect={defect}")
        assert telescope == boundary
        totals = tuple(counts[index, 1] + counts[index, -1] for index in (1, 2))
        assert totals == PATH_COUNTS[boundary]
        signed_counts = tuple((counts[index, 1], counts[index, -1]) for index in (1, 2))
        print(f"{boundary}-disk telescopes to {telescope}: signed counts {signed_counts}")
    return generators


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--show-defects", action="store_true",
                        help="also print every signed defect and its explicit whisker")
    args = parser.parse_args()
    here = Path(__file__).resolve()
    source = run_path(str(here.parents[4] / "papers/master-2/numerics/verify_signed_n2_disks.py"))
    folds = run_path(str(here.with_name("e19_bounded_folds.py")))
    assert RELATORS == folds["RELATORS"]
    folds["check_controls"]()
    fold_bouquet = folds["fold_bouquet"]

    paths = capture_disk_paths(source)
    generators = native_generators(paths, source["inverse"], source["reduce_word"],
                                   args.show_defects)
    distinct_counts = Counter(index for index, _ in generators.values())
    assert distinct_counts == {1: 48, 2: 9}

    # Length of the normalized reduced defect, then uppercase-before-lowercase ASCII.
    order = sorted(generators, key=lambda word: (-len(word), word))
    assert fold_bouquet(order).generates_basis()
    retained = order.copy()
    for word in order:
        trial = [other for other in retained if other != word]
        if fold_bouquet(trial).generates_basis():
            retained = trial

    final = fold_bouquet(retained)
    root = final.root(0)
    assert {final.root(vertex) for vertex in range(len(final.parent))} == {root}
    assert all(final.step(root, letter) == root for letter in "xXyY")
    retained_counts = Counter(generators[word][0] for word in retained)
    assert retained_counts == {1: 19, 2: 4}
    print(f"{len(order)} distinct words, {len(order) - len(retained)} removed")
    print(f"{len(retained)} retained, with {retained_counts[1]}/{retained_counts[2]} by family")
    print("Final graph: one vertex with rooted x and y loops")
    print("relator whisker normalized_defect")
    for word in retained:
        index, whisker = generators[word]
        print(index, whisker or "(empty)", word)


if __name__ == "__main__":
    main()
