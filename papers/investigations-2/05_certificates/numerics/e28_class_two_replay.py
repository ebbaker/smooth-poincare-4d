"""Independently check the two witnesses for the last E26 held comparison."""

from itertools import combinations, product


P = 29
HALF = pow(2, -1, P)
COEFFICIENTS = (1, 8, 5, 1, 8, 1)
PAIRS = tuple(combinations(range(4), 2))
ZERO = (0, 0, 0, 0)
IDENTITY = (ZERO, 0)
H = "XXXYxxxYXXyxxxyyyXY"
U = "XXXYxxy"
V = "XXyxy"


def basis(index):
    return tuple(int(i == index) for i in range(4)), 0


A, B, C, D = (basis(index) for index in range(4))


def pairing(left, right):
    return sum(coefficient * (left[i] * right[j] - left[j] * right[i])
               for (i, j), coefficient in zip(PAIRS, COEFFICIENTS)) % P


def multiply(left, right):
    vector, z = left
    other, w = right
    total = tuple((i + j) % P for i, j in zip(vector, other))
    return total, (z + w + HALF * pairing(vector, other)) % P


def inverse(element):
    vector, z = element
    return tuple(-coordinate % P for coordinate in vector), -z % P


def action(element):
    (a, b, c, d), z = element
    return ((a + b) % P, c, (d - 2 * a) % P, 3 * a % P), (z + 22 * a) % P


def inverse_action(element):
    (a, b, c, d), z = element
    first = d * pow(3, -1, P) % P
    return (first, (a - first) % P, b, (c + 2 * first) % P), (z - 22 * first) % P


def evaluate(word):
    result = IDENTITY
    degree = 0
    for letter in word:
        if letter == "x":
            degree -= 1
        elif letter == "X":
            degree += 1
        else:
            assert letter in "yY"
            factor = C if letter == "y" else inverse(C)
            shift = action if degree > 0 else inverse_action
            for _ in range(abs(degree)):
                factor = shift(factor)
            result = multiply(result, factor)
    return result, degree


def inverse_word(word):
    return word[::-1].swapcase()


def cyclic_reduce(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == letter.swapcase():
            stack.pop()
        else:
            stack.append(letter)
    while len(stack) > 1 and stack[0] == stack[-1].swapcase():
        stack = stack[1:-1]
    return "".join(stack)


def signed_class(word):
    return min(form[offset:] + form[:offset]
               for form in (word, inverse_word(word)) for offset in range(len(form)))


def check_lifts():
    assert cyclic_reduce(H) == H
    assert H.count("x") == H.count("X") and H.count("y") - H.count("Y") == 1
    stabilizing = []
    for epsilon, delta, shear in product((1, -1), (1, -1), range(-3, 4)):
        x_image = ("x" if epsilon == 1 else "X") + ("y" * shear if shear >= 0 else "Y" * -shear)
        y_image = "y" if delta == 1 else "Y"
        images = dict(x=x_image, X=inverse_word(x_image), y=y_image, Y=inverse_word(y_image))
        reduced = cyclic_reduce("".join(images[letter] for letter in H))
        assert len(reduced) == 18 + 7 * abs(shear) + abs(delta + shear)
        if len(reduced) == len(H):
            representative = signed_class(reduced)
            print((epsilon, delta, shear), representative)
            if representative == signed_class(H):
                stabilizing.append((epsilon, delta, shear))
    assert stabilizing == [(1, 1, 0)]


def check_quotient():
    a_image = IDENTITY
    for factor in (inverse(C), A, D, D, D, inverse(C)):
        a_image = multiply(a_image, factor)
    assert tuple(map(action, (A, B, C, D))) == (a_image, A, B, C)
    for element in (A, B, C, D, (ZERO, 1)):
        assert inverse_action(action(element)) == element
        assert action(inverse_action(element)) == element
    vectors = tuple(action(element)[0] for element in (A, B, C, D))
    assert tuple(pairing(vectors[i], vectors[j]) for i, j in PAIRS) == COEFFICIENTS

    assert evaluate(H) == (IDENTITY, 0)
    native, native_degree = evaluate(U)
    target, target_degree = evaluate(V)
    assert (native, native_degree) == (((28, 1, 2, 26), 3), 1)
    assert (target, target_degree) == (((1, 1, 0, 0), 15), 1)
    assert evaluate(inverse_word(U))[1] == evaluate(inverse_word(V))[1] == -1

    # In the difference (I - S)a only the fourth equation has d - 3a.
    # Substitution starting from the first equation gives the unique vector.
    diff = tuple((q - p) % P for p, q in zip(native[0], target[0]))
    second = -diff[0] % P
    third = (second - diff[1]) % P
    first = (third - diff[2] - diff[3]) % P
    fourth = (diff[3] + 3 * first) % P
    candidate = (first, second, third, fourth)
    assert candidate == (26, 27, 27, 23)
    for central in range(P):
        element = candidate, central
        conjugated = multiply(multiply(element, native), inverse(action(element)))
        assert conjugated == ((1, 1, 0, 0), 10)
    print("held, native, target", evaluate(H), evaluate(U), evaluate(V))
    print("unique conjugator vector and resulting center", candidate, conjugated[1])


def check_finite_witness():
    modulus = 43
    identity = ((1, 0), (0, 1))
    x = ((0, 42), (1, 17))
    y = ((1, 37), (6, 8))

    def determinant(matrix):
        (a, b), (c, d) = matrix
        return (a * d - b * c) % modulus

    def inverse_matrix(matrix):
        (a, b), (c, d) = matrix
        assert determinant(matrix) == 1
        return ((d, -b % modulus), (-c % modulus, a))

    def multiply_matrices(left, right):
        return tuple(tuple(sum(left[i][k] * right[k][j] for k in (0, 1)) % modulus
                           for j in (0, 1)) for i in (0, 1))

    def trace(matrix):
        return (matrix[0][0] + matrix[1][1]) % modulus

    images = dict(x=x, X=inverse_matrix(x), y=y, Y=inverse_matrix(y))

    def evaluate_matrix(word):
        result = identity
        for letter in word:
            result = multiply_matrices(result, images[letter])
        return result

    assert evaluate_matrix("xX") == evaluate_matrix("Xx") == identity
    assert evaluate_matrix("yY") == evaluate_matrix("Yy") == identity
    assert evaluate_matrix(H) == identity
    native, target = evaluate_matrix(U), evaluate_matrix(V)
    assert native == ((5, 37), (1, 42))
    assert target == ((8, 18), (16, 20))
    assert trace(native) == trace(evaluate_matrix(inverse_word(U))) == 4
    assert trace(target) == trace(evaluate_matrix(inverse_word(V))) == 28
    print("SL2(F43) native and target images", native, target)
    print("SL2(F43) native and target traces", trace(native), trace(target))


if __name__ == "__main__":
    check_lifts()
    check_quotient()
    check_finite_witness()
