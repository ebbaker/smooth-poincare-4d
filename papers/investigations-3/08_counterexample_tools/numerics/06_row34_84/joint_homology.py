"""Find the integral peripheral classes in the fixed unfilled two-cusp Y."""
import json

import snappy
import sympy

from replay import ROW, read, presentation


def main():
    row, = [row for row in read(ROW)["friends"] if row["index"] == 84]
    y = snappy.Triangulation(row["Y_isosig"])
    assert str(y.homology()) == "Z + Z"
    group = presentation(y, False)
    generators = group["generators"]

    def word_exponents(word):
        return [word.count(g) - word.count(g.upper()) for g in generators]

    relations = sympy.Matrix([word_exponents(word) for word in group["relators"]])
    first_meridian, second_meridian = [
        word_exponents(pair[0]) for pair in group["peripheral_words"]
    ]
    map_matrix = relations.col_join(sympy.Matrix([first_meridian, second_meridian]))
    zero = [0] * len(group["relators"])
    representatives = [map_matrix.gauss_jordan_solve(sympy.Matrix([*zero, *end]))[0]
                       for end in ((1, 0), (0, 1))]
    assert all(coefficient.q == 1 for rep in representatives for coefficient in rep)
    peripheral_images = [[
        [int((sympy.Matrix([word_exponents(word)]) * rep)[0]) for rep in representatives]
        for word in pair] for pair in group["peripheral_words"]]
    print(json.dumps({
        "raw_presentation": group,
        "basis": ["cusp_0_meridian", "cusp_1_meridian"],
        "coordinate_maps": [dict(zip(generators, map(int, rep))) for rep in representatives],
        "peripheral_images": peripheral_images,
    }, indent=2))


if __name__ == "__main__":
    main()
