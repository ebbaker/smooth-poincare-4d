#!/usr/bin/env python3
"""Conjugacy classes over -1 in G_1 = BS(2,3) = <x, y | x^-1 y^2 x = y^3>, by translation length.

Section 4 of the Claude brainstorm note of 28 November 2026 indexes the homotopy
spheres of the family  x^-1 y^2 x = y^3,  x = w  by conjugacy classes of G_1 whose
image in H_1 = Z is a generator. This script counts those classes at translation
lengths 1, 3 and 5 and checks the count against explicit conjugations.

Method. G_1 is an HNN extension of <y> with stable letter x. A cyclic word is
    x^e1 y^k1 x^e2 y^k2 ... x^en y^kn        (ei = +-1, ki integers).
It is cyclically reduced when no pinch occurs:  x^-1 y^k x  with k even, or
x y^k x^-1  with 3 | k.  By Britton's lemma and Collins' lemma, two cyclically
reduced words with the same cyclic sign pattern are conjugate exactly when their
exponent vectors differ by the lattice L spanned by the shifts
    at x^-1 :  (k_before, k_after) -> (k_before - 3m, k_after + 2m)     [y^3m x^-1 = x^-1 y^2m]
    at x    :  (k_before, k_after) -> (k_before - 2m, k_after + 3m)     [y^2m x   = x y^3m]
(the shift at the first letter is a conjugation by a power of y), up to the
rotations that preserve the sign pattern. The script

(a) implements the word problem by Britton reduction and tests the two identities;
(b) length 1: x^-1 y^k is conjugate to x^-1, with explicit conjugator y^3k;
(c) length 3: the lattice has index 6 and exactly 2 classes are cyclically reduced;
    they are exchanged by y -> y^-1; every reduced exponent vector in a box is
    carried to its class representative by an explicit conjugation, verified in
    the group; the two families recorded as Andrews-Curtis trivial in the
    repository's sources (w = y^-k x^-1 y x y and w = y^-1 x y x^-1) lie in one
    of the two classes;
(d) length 5: counts the classes for both sign patterns, locates the class of the
    second relator r_2 of the minus presentation, and verifies sample conjugations;
(e) counts the classes at lengths 1 to 9 a second way, by enumerating the cosets of
    the shift lattice (the pinch conditions are functions on cosets);
(f) the symmetric description: under the isomorphism of <x, y | y x^2 y^-1 = x^3>
    with G_1 given by y -> x^-1, x -> y, the first relator r_1 goes to the inverse of
    a word in the mirror class of r_2;
(g) the mirror of the minus presentation is the classical symmetric presentation:
    replacing y by y^-1 in (r_1, r_2) gives, up to rotation and inversion of each
    relator in the free group, the relators of MS(2, x^-2 y^-1 x^2 y), that is
    <x, y | x^-1 y^2 x = y^3, y^-1 x^2 y = x^3>; the same for the plus choice
    MS(2, y x^2 y x^-2) and MS(2, x^-2 y^-1 x^2 y^-1).

The counts are consequences of the two lemmas, which are imports; the script
checks the arithmetic and the explicit conjugations, not the lemmas.
"""
import itertools
import random

PASS = FAIL = 0


def check(name, ok, detail=""):
    global PASS, FAIL
    PASS += bool(ok)
    FAIL += (not ok)
    print(("PASS  " if ok else "FAIL  ") + name + (("  [" + detail + "]") if detail else ""))


# ---------------------------------------------------------------------------
# Elements of G_1 as lists [k0, e1, k1, e2, k2, ..., en, kn] = y^k0 x^e1 y^k1 ... x^en y^kn.

def norm(seq):
    """Britton reduction: remove pinches until none is left."""
    seq = list(seq)
    changed = True
    while changed:
        changed = False
        n = (len(seq) - 1) // 2
        for i in range(1, n):
            e1, k, e2 = seq[2 * i - 1], seq[2 * i], seq[2 * i + 1]
            if e1 == -1 and e2 == 1 and k % 2 == 0:          # x^-1 y^2m x = y^3m
                new = seq[2 * i - 2] + 3 * (k // 2) + seq[2 * i + 2]
            elif e1 == 1 and e2 == -1 and k % 3 == 0:        # x y^3m x^-1 = y^2m
                new = seq[2 * i - 2] + 2 * (k // 3) + seq[2 * i + 2]
            else:
                continue
            seq = seq[:2 * i - 2] + [new] + seq[2 * i + 3:]
            changed = True
            break
    return seq


def mul(a, b):
    return norm(a[:-1] + [a[-1] + b[0]] + b[1:])


def inverse(a):
    out = [-a[-1]]
    n = (len(a) - 1) // 2
    for i in range(n, 0, -1):
        out += [-a[2 * i - 1], -a[2 * i - 2]]
    return out


def is_trivial(a):
    a = norm(a)
    return len(a) == 1 and a[0] == 0          # Britton: a reduced word with a stable letter is not 1


def equal(a, b):
    return is_trivial(mul(a, inverse(b)))


def Y(k):
    return [k]


X, Xi = [0, 1, 0], [0, -1, 0]


def word(signs, ks):
    """x^e1 y^k1 ... x^en y^kn"""
    seq = [0]
    for e, k in zip(signs, ks):
        seq += [e, k]
    return seq


def conj(g, a):                       # g a g^-1
    return mul(mul(g, a), inverse(g))


# (a) -----------------------------------------------------------------------
check("(a) defining relation x^-1 y^2 x = y^3", equal(mul(mul(Xi, Y(2)), X), Y(3)))
ok = True
for m in range(-5, 6):
    ok &= equal(mul(Y(3 * m), Xi), mul(Xi, Y(2 * m)))
    ok &= equal(mul(Y(2 * m), X), mul(X, Y(3 * m)))
check("(a) shift identities y^3m x^-1 = x^-1 y^2m and y^2m x = x y^3m for |m| <= 5", ok)
check("(a) the reducer does not trivialize x, y, [x, y] or r_2",
      not is_trivial(X) and not is_trivial(Y(1))
      and not is_trivial(mul(mul(X, Y(1)), mul(Xi, Y(-1))))
      and not is_trivial(word((-1, 1, 1, -1, -1), (1, 0, -1, 0, 0))))

# (b) -----------------------------------------------------------------------
ok = all(equal(conj(Y(3 * k), mul(Xi, Y(k))), Xi) for k in range(-12, 13))
check("(b) length 1: y^3k (x^-1 y^k) y^-3k = x^-1 for |k| <= 12, so the only class of length one over -1 is the meridian", ok)


# ---------------------------------------------------------------------------
# Lattice bookkeeping.

def shifts(signs):
    n = len(signs)
    rows = []
    for i, e in enumerate(signs):
        v = [0] * n
        before, after = (i - 1) % n, i
        if e == -1:
            v[before] -= 3
            v[after] += 2
        else:
            v[before] -= 2
            v[after] += 3
        rows.append(v)
    return rows


def det(rows):
    n = len(rows)
    if n == 1:
        return rows[0][0]
    total = 0
    for j in range(n):
        minor = [r[:j] + r[j + 1:] for r in rows[1:]]
        total += (-1) ** j * rows[0][j] * det(minor)
    return total


def hnf(rows):
    """Row-style Hermite normal form of a full-rank integer matrix (upper triangular, positive diagonal)."""
    A = [r[:] for r in rows]
    n = len(A)
    for c in range(n):
        while True:
            piv = [r for r in range(c, n) if A[r][c] != 0]
            if len(piv) <= 1:
                break
            piv.sort(key=lambda r: abs(A[r][c]))
            p = piv[0]
            for r in piv[1:]:
                q = A[r][c] // A[p][c]
                A[r] = [a - q * b for a, b in zip(A[r], A[p])]
        p = next(r for r in range(c, n) if A[r][c] != 0)
        A[c], A[p] = A[p], A[c]
        if A[c][c] < 0:
            A[c] = [-a for a in A[c]]
    return A


def reduce_mod(v, H):
    v = list(v)
    for c in range(len(H)):
        q = v[c] // H[c][c]
        v = [a - q * b for a, b in zip(v, H[c])]
    return tuple(v)


def valid(signs, ks):
    n = len(signs)
    for i in range(n):
        e1, k, e2 = signs[i], ks[i], signs[(i + 1) % n]
        if e1 == -1 and e2 == 1 and k % 2 == 0:
            return False
        if e1 == 1 and e2 == -1 and k % 3 == 0:
            return False
    return True


def classes(signs, box):
    H = hnf(shifts(signs))
    out = {}
    for ks in itertools.product(range(-box, box + 1), repeat=len(signs)):
        if valid(signs, ks):
            cls = reduce_mod(ks, H)
            key = (sum(abs(k) for k in ks), max(abs(k) for k in ks), tuple(-k for k in ks))
            if cls not in out or key < out[cls][0]:
                out[cls] = (key, ks)
    return H, {cls: ks for cls, (key, ks) in out.items()}       # shortest representative of each class


def solve_coeffs(diff, rows):
    """Integers m with sum m_i rows_i = diff (rows is a basis of the lattice containing diff)."""
    import fractions
    n = len(rows)
    M = [[fractions.Fraction(rows[j][i]) for j in range(n)] + [fractions.Fraction(diff[i])] for i in range(n)]
    for c in range(n):
        p = next(r for r in range(c, n) if M[r][c] != 0)
        M[c], M[p] = M[p], M[c]
        M[c] = [a / M[c][c] for a in M[c]]
        for r in range(n):
            if r != c and M[r][c] != 0:
                f = M[r][c]
                M[r] = [a - f * b for a, b in zip(M[r], M[c])]
    sol = [M[i][n] for i in range(n)]
    assert all(s.denominator == 1 for s in sol)
    return [int(s) for s in sol]


def explicit_conjugation(signs, ks, target):
    """Check in the group that word(ks) is conjugate to word(target), using the conjugator read off from the lattice."""
    rows = shifts(signs)
    m = solve_coeffs([t - k for k, t in zip(ks, target)], rows)
    # only the shift at the first letter is a conjugation; the others are identities in G_1
    g = Y(3 * m[0]) if signs[0] == -1 else Y(2 * m[0])
    return equal(conj(g, word(signs, ks)), word(signs, target))


# (c) -----------------------------------------------------------------------
S3 = (-1, -1, 1)
H3, C3 = classes(S3, 6)
check("(c) length 3: the shift lattice has index 6", abs(det(shifts(S3))) == 6)
check("(c) length 3: exactly 2 cyclically reduced classes over -1", len(C3) == 2, f"representatives {sorted(C3.values())}")
mirror = {reduce_mod([-k for k in rep], H3) for rep in C3}
check("(c) length 3: the two classes are exchanged by y -> y^-1",
      mirror == set(C3) and all(reduce_mod([-k for k in ks], H3) != cls for cls, ks in C3.items()))
ok, count = True, 0
for ks in itertools.product(range(-5, 6), repeat=3):
    if valid(S3, ks):
        rep = C3[reduce_mod(ks, H3)]
        ok &= explicit_conjugation(S3, ks, rep)
        count += 1
check("(c) length 3: every reduced exponent vector with |k_i| <= 5 is conjugate in G_1 to its class representative", ok, f"{count} vectors")
# recorded Andrews-Curtis trivial families: w = y^-k x^-1 y x y, g = x^-1 w -> exponents (-k, 1, 1);
# w = y^-1 x y x^-1, g = x^-1 y^-1 x y x^-1, rotated to x^-1 x^-1 y^-1 x y -> exponents (0, -1, 1)
fam = {reduce_mod((-k, 1, 1), H3) for k in range(-9, 10)} | {reduce_mod((0, -1, 1), H3)}
check("(c) the recorded trivial families (-k, 1, 1) and (0, -1, 1) lie in one class, so with its mirror they cover length 3",
      len(fam) == 1 and fam <= set(C3))
check("(c) group check: x^-1 (x^-1 y^-1 x y x^-1) x = x^-1 x^-1 y^-1 x y",
      equal(conj(Xi, word((-1, 1, -1), (-1, 1, 0))), word(S3, (0, -1, 1))))

# (d) -----------------------------------------------------------------------
patterns = [(-1, -1, -1, 1, 1), (-1, -1, 1, -1, 1)]
total, total_mirror, info = 0, 0, []
r2_signs_as_written = (-1, 1, 1, -1, -1)          # x^-1 y x x y^-1 x^-1 x^-1
r2_ks_as_written = (1, 0, -1, 0, 0)
# rotate r_2 to the pattern (-,-,-,+,+): start at the fourth letter
rot = 3
r2_signs = r2_signs_as_written[rot:] + r2_signs_as_written[:rot]
r2_ks = r2_ks_as_written[rot:] + r2_ks_as_written[:rot]
for S in patterns:
    H, C = classes(S, 4)
    idx = abs(det(shifts(S)))
    orbits = {frozenset({cls, reduce_mod([-k for k in rep], H)}) for cls, rep in C.items()}
    total += len(C)
    total_mirror += len(orbits)
    info.append((S, idx, len(C), len(orbits)))
    rng = random.Random(5)
    ok, n = True, 0
    for _ in range(400):
        ks = tuple(rng.randint(-7, 7) for _ in S)
        if valid(S, ks):
            ok &= explicit_conjugation(S, ks, C[reduce_mod(ks, H)])
            n += 1
    check(f"(d) length 5, pattern {S}: index {idx}, {len(C)} reduced classes, {len(orbits)} up to y -> y^-1; "
          f"{n} random vectors conjugated to their representatives in G_1", ok and idx == 36)
check("(d) length 5: 16 classes over -1 in all, 8 up to y -> y^-1", total == 16 and total_mirror == 8, f"{info}")
H, C = classes(patterns[0], 4)
check("(d) r_2 rotated is the pattern (-,-,-,+,+), is cyclically reduced, and equals the rotated word in G_1 up to conjugacy",
      r2_signs == patterns[0] and valid(r2_signs, r2_ks) and reduce_mod(r2_ks, H) in C
      and equal(conj(inverse(word(r2_signs_as_written[:rot], r2_ks_as_written[:rot])),
                     word(r2_signs_as_written, r2_ks_as_written)), word(r2_signs, r2_ks)),
      f"class representative {C[reduce_mod(r2_ks, H)]}, mirror representative "
      f"{C[reduce_mod([-k for k in r2_ks], H)]}")

# (e) -----------------------------------------------------------------------
def cyclic_patterns(n):
    """Cyclic sign patterns of length n with one more -1 than +1, one representative per rotation class."""
    q = (n - 1) // 2
    seen, out = set(), []
    for plus in itertools.combinations(range(n), q):
        S = tuple(1 if i in plus else -1 for i in range(n))
        rots = {S[i:] + S[:i] for i in range(n)}
        if not (rots & seen):
            out.append(min(rots))
        seen |= rots
    return out


def count_by_cosets(n):
    total = 0
    for S in cyclic_patterns(n):
        H = hnf(shifts(S))
        assert all(H[i][j] == 0 for i in range(n) for j in range(i))
        total += sum(valid(S, ks) for ks in itertools.product(*[range(H[i][i]) for i in range(n)]))
    return total


counts = {n: count_by_cosets(n) for n in (1, 3, 5, 7, 9)}
check("(e) coset count of classes over -1 at lengths 1, 3, 5 agrees with the box count: 1, 2, 16",
      (counts[1], counts[3], counts[5]) == (1, 2, 16))


def formula(n):
    """Patterns with t blocks of each sign: C(q, t-1) C(q-1, t-1) / t; each carries 6^q / 3^t reduced classes."""
    from math import comb
    q = (n - 1) // 2
    return sum(comb(q, t - 1) * comb(q - 1, t - 1) // t * 6 ** q // 3 ** t for t in range(1, q + 1))


check("(e) lengths 3 to 9: coset counts 2, 16, 152, 1600 agree with the closed formula (1, 8, 76, 800 up to y -> y^-1)",
      [counts[n] for n in (3, 5, 7, 9)] == [2, 16, 152, 1600] == [formula(n) for n in (3, 5, 7, 9)], f"{counts}")

# (f) -----------------------------------------------------------------------
# r_1 = x^-1 y^2 x y^-3 under y -> x^-1, x -> y is y^-1 x^-2 y x^3; its inverse is x^-3 y^-1 x^2 y.
image = mul(mul(mul(Y(-1), mul(Xi, Xi)), Y(1)), mul(X, mul(X, X)))
dual = word(patterns[0], (0, 0, -1, 0, 1))                       # x^-3 y^-1 x^2 y
H, C = classes(patterns[0], 4)
check("(f) the image of r_1 in the symmetric description is the inverse of x^-3 y^-1 x^2 y, which is the mirror of r_2 rotated",
      equal(inverse(image), dual)
      and reduce_mod((0, 0, -1, 0, 1), H) == reduce_mod([-k for k in r2_ks], H)
      and reduce_mod((0, 0, -1, 0, 1), H) != reduce_mod(r2_ks, H))

# (g) -----------------------------------------------------------------------
def f_inv(w):
    return w[::-1].swapcase()


def f_red(w):
    out = []
    for ch in w:
        if out and out[-1] == ch.swapcase():
            out.pop()
        else:
            out.append(ch)
    return "".join(out)


def f_canon(w):
    """Cyclic word up to rotation and inversion, in the free group."""
    w = f_red(w)
    while len(w) > 1 and w[0] == w[-1].swapcase():
        w = w[1:-1]
    cands = []
    for v in (w, f_inv(w)):
        cands += [v[i:] + v[:i] for i in range(len(v))]
    return min(cands)


def mirror_word(w):
    return "".join(ch.swapcase() if ch in "yY" else ch for ch in w)


R1w = "XyyxYYY"                                  # x^-1 y^2 x y^-3
minus = "X" + "yxxYXX"                           # x^-1 w, w = y x^2 y^-1 x^-2
plus = "X" + "yxxyXX"                            # x^-1 w, w = y x^2 y x^-2
classical = "X" + "XXYxxy"                       # x^-1 w, w = x^-2 y^-1 x^2 y
classical_b = "X" + "XXYxxY"                     # x^-1 w, w = x^-2 y^-1 x^2 y^-1
check("(g) y -> y^-1 fixes r_1 up to rotation and inversion and takes the minus relator to that of MS(2, x^-2 y^-1 x^2 y)",
      f_canon(mirror_word(R1w)) == f_canon(R1w) and f_canon(mirror_word(minus)) == f_canon(classical))
check("(g) the relation x = x^-2 y^-1 x^2 y is y^-1 x^2 y = x^3 (free-group identity of the relators)",
      f_canon(classical) == f_canon("YxxyXXX"))
check("(g) y -> y^-1 takes the plus relator to that of MS(2, x^-2 y^-1 x^2 y^-1)",
      f_canon(mirror_word(plus)) == f_canon(classical_b))


def show(signs, ks):
    out = []
    for e, k in zip(signs, ks):
        out.append("x" if e == 1 else "X")
        out.append(("y" if k > 0 else "Y") * abs(k))
    return "".join(out)


print("\nshortest representatives, capitals for inverses, mirror pairs on one line:")
for S in [S3] + patterns:
    H, C = classes(S, 4)
    seen = set()
    for cls, ks in sorted(C.items(), key=lambda t: (sum(abs(k) for k in t[1]), t[1])):
        if cls in seen:
            continue
        mcls = reduce_mod([-k for k in ks], H)
        seen |= {cls, mcls}
        tag = "   <- class of r_2" if (len(S) == 5 and S == patterns[0] and cls == reduce_mod(r2_ks, H)) else ""
        tag = "   <- mirror class of r_2" if (len(S) == 5 and S == patterns[0] and mcls == reduce_mod(r2_ks, H)) else tag
        print(f"  length {len(S)}  {show(S, ks):14s} | {show(S, C[mcls]):14s}{tag}")

print(f"\n{PASS} passed, {FAIL} failed")
