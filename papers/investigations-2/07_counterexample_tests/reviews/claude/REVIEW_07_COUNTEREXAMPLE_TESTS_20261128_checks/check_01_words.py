#!/usr/bin/env python3
"""Checks on the free-group statements of 07_counterexample_tests (parent, WIT).

Written for the Claude review of 28 November 2026. Pure standard library.
Letters: x, y and their inverses X, Y.

(a) The two relators, their exponent matrix, and its reduction mod 2.
(b) The one-belt transfer table: r1 with x killed, r2 with y killed.
(c) The based word W = [r,x][s,y]: free and cyclic reduction to the
    30-letter word of WIT-E08, the seven-window certificate, the four- and
    six-cut enumeration, and an independent test by Wicks forms.
(d) The control (1,s,1,r): [r,s][s,r] = 1.
(e) Heisenberg central coordinate m - n for (1, x^m, 1, y^n).
(f) HNN (Britton) length of r2 in <x,y | x^-1 y^2 x = y^3> with stable
    letter x, and of r1 in <x,y | y x^2 y^-1 = x^3> with stable letter y.
(g) The Wirtinger form of the first relation.
"""
from itertools import combinations

PASS = 0
FAIL = 0


def check(name, ok, detail=""):
    global PASS, FAIL
    if ok:
        PASS += 1
    else:
        FAIL += 1
    print(("PASS  " if ok else "FAIL  ") + name + (("  [" + detail + "]") if detail else ""))


def inv(w):
    return w.swapcase()[::-1]


def reduce(w):
    out = []
    for ch in w:
        if out and out[-1] == ch.swapcase():
            out.pop()
        else:
            out.append(ch)
    return "".join(out)


def cyc_reduce(w):
    w = reduce(w)
    while len(w) >= 2 and w[0] == w[-1].swapcase():
        w = w[1:-1]
    return w


def comm(a, b):
    return reduce(a + b + inv(a) + inv(b))


def expsum(w, g):
    return w.count(g) - w.count(g.upper())


r = "XyyxYYY"      # x^-1 y^2 x y^-3
s = "XyxxYXX"      # x^-1 y x^2 y^-1 x^-2

# (a)
M = [[expsum(r, "x"), expsum(r, "y")], [expsum(s, "x"), expsum(s, "y")]]
det = M[0][0] * M[1][1] - M[0][1] * M[1][0]
check("(a) exponent matrix is [[0,-1],[-1,0]]", M == [[0, -1], [-1, 0]], str(M))
check("(a) determinant is -1 (perfect quotient, so H_1 = 0)", det == -1)
occ = [[(r.count("x") + r.count("X")) % 2, (r.count("y") + r.count("Y")) % 2],
       [(s.count("x") + s.count("X")) % 2, (s.count("y") + s.count("Y")) % 2]]
check("(a) letter-occurrence matrix mod 2 is [[0,1],[1,0]] (invertible)",
      occ == [[0, 1], [1, 0]], str(occ))

# (b)
def kill(w, g):
    return reduce(w.replace(g, "").replace(g.upper(), ""))

check("(b) r1 with x killed is y^-1", kill(r, "x") == "Y", kill(r, "x"))
check("(b) r2 with y killed is x^-1", kill(s, "y") == "X", kill(s, "y"))
check("(b) r1 with y killed is trivial (so the other choice fails)", kill(r, "y") == "")
check("(b) r2 with x killed is trivial (so the other choice fails)", kill(s, "x") == "")

# (c)
W = reduce(comm(r, "x") + comm(s, "y"))
Wc = cyc_reduce(W)
target = "XyyxYYYxyyyXYYXyxxYXXyxxyXXYxY"
check("(c) [r,x][s,y] is cyclically reduced of length 30", len(Wc) == 30, str(len(Wc)))
check("(c) it equals the 30-letter word of WIT-E08", Wc == target, Wc)
check("(c) the word is nontrivial, so cl >= 1", len(Wc) > 0)

n = len(target)
dbl = target + target
windows = {dbl[i:i + 4] for i in range(n)}
used = set()
ok_windows = True
for i in (0, 4, 7, 11, 18, 21, 26):
    if inv(dbl[i:i + 4]) in windows:
        ok_windows = False
    gaps = {(i + j) % n for j in (1, 2, 3)}
    if not used.isdisjoint(gaps):
        ok_windows = False
    used |= gaps
check("(c) seven four-letter windows have no inverse occurrence and disjoint gaps", ok_windows)

for k in (4, 6):
    matches = 0
    count = 0
    for cuts in combinations(range(n), k):
        ends = cuts[1:] + (cuts[0] + n,)
        blocks = [dbl[a:b] for a, b in zip(cuts, ends)]
        count += 1
        if sorted(blocks) == sorted(inv(b) for b in blocks):
            matches += 1
    check(f"(c) {k}-cut enumeration: no inverse-paired splitting", matches == 0,
          f"{count} splittings, {matches} matches")

# Independent test. Wicks (1962): a cyclically reduced word of a free group is a
# commutator if and only if some cyclic rotation of it is freely reduced as
# written of the form A B C A^-1 B^-1 C^-1 (blocks may be empty).
def wicks_commutator(w):
    L = len(w)
    if L % 2:
        return False
    h = L // 2
    for rot in range(L):
        v = w[rot:] + w[:rot]
        for a in range(0, h + 1):
            for b in range(0, h - a + 1):
                c = h - a - b
                A, B, C = v[:a], v[a:a + b], v[a + b:h]
                if v[h:] == inv(A) + inv(B) + inv(C):
                    return True
    return False

check("(c) Wicks-form search: the 30-letter word is not a commutator",
      not wicks_commutator(target))
# sanity of the Wicks search on known commutators and non-commutators
check("(c) Wicks search accepts [x,y]", wicks_commutator(cyc_reduce(comm("x", "y"))))
check("(c) Wicks search accepts [r,x]", wicks_commutator(cyc_reduce(comm(r, "x"))))
check("(c) Wicks search accepts [xy,yx]", wicks_commutator(cyc_reduce(comm("xy", "yx"))))
check("(c) Wicks search rejects [x,y]^2... (cl = 2 by Culler)",
      not wicks_commutator(cyc_reduce(comm("x", "y") * 2)))
print("NOTE  (c) the upper bound 2 is the displayed product of two commutators, so cl([r,x][s,y]) = 2")

# (d)
check("(d) [r,s][s,r] is trivial", reduce(comm(r, s) + comm(s, r)) == "")
t1, t2, t3, t4 = r, reduce(s + inv(r) + inv(s)), s, reduce(r + inv(s) + inv(r))
check("(d) (1,s,1,r) product r (s r^-1 s^-1) s (r s^-1 r^-1) is trivial",
      reduce(t1 + t2 + t3 + t4) == "")

# (e) Heisenberg group: x = I + E12, y = I + E23; central entry of a word.
def heis(w):
    a = b = c = 0  # matrix [[1,a,c],[0,1,b],[0,0,1]]
    for ch in w:
        if ch == "x":
            a, c = a + 1, c
        elif ch == "X":
            a, c = a - 1, c
        elif ch == "y":
            b, c = b + 1, c + a
        elif ch == "Y":
            b, c = b - 1, c - a
    return a, b, c

ok_h = True
for m in range(-3, 4):
    for nn in range(-3, 4):
        xm = ("x" * m) if m >= 0 else ("X" * (-m))
        yn = ("y" * nn) if nn >= 0 else ("Y" * (-nn))
        a, b, c = heis(reduce(comm(r, xm) + comm(s, yn)))
        if (a, b) != (0, 0) or c != m - nn:
            ok_h = False
check("(e) Heisenberg central coordinate of [r,x^m][s,y^n] is m - n", ok_h)

# (f) Britton pinches in an HNN extension of Z = <base> with stable letter t,
# t^-1 base^p t = base^q.  A cyclic word is cyclically reduced when no cyclic
# subword T w t has w in <base^p> and no t w T has w in <base^q>.
def hnn_cyclic_length(w, t, base, p, q):
    w = cyc_reduce(w)
    # split cyclic word into stable letters and base exponents between them
    idx = [i for i, ch in enumerate(w) if ch.lower() == t]
    if not idx:
        return 0, True
    L = len(w)
    pinch = False
    for k, i in enumerate(idx):
        j = idx[(k + 1) % len(idx)]
        seg = (w + w)[i + 1: j if j > i else j + L]
        e = seg.count(base) - seg.count(base.upper())
        a, b = w[i], w[j]
        if a == t.upper() and b == t and e % p == 0:
            pinch = True   # t^-1 base^e t with e in pZ
        if a == t and b == t.upper() and e % q == 0:
            pinch = True   # t base^e t^-1 with e in qZ
    return len(idx), not pinch

L2, red2 = hnn_cyclic_length(s, "x", "y", 2, 3)
check("(f) r2 is cyclically Britton-reduced of stable length 5 in <x,y | x^-1 y^2 x = y^3>",
      (L2, red2) == (5, True), f"length {L2}, reduced {red2}")
# second group: y x^2 y^-1 = x^3, i.e. Y^-1... stable letter y with y x^2 Y = x^3,
# equivalently t = Y: t^-1 x^2 t = x^3.
# rewrite with t = y^-1: replace y by T and Y by t, keep x.
r_t = r.replace("y", "#").replace("Y", "t").replace("#", "T")
L1, red1 = hnn_cyclic_length(r_t, "t", "x", 2, 3)
check("(f) r1 is cyclically Britton-reduced of stable length 5 in <x,y | y x^2 y^-1 = x^3>",
      (L1, red1) == (5, True), f"length {L1}, reduced {red1}")
print("NOTE  (f) x has stable length 1; by Collins' lemma conjugate cyclically reduced elements have equal\n      stable length, so r2 is not conjugate to x^{+-1} in the first group, nor r1 to y^{+-1} in the second")

# (g) Wirtinger form.  a = y, t = x^-1 (so t a^2 t^-1 = a^3 is the first relation);
# meridians x0 = t, x1 = a t; u = (x0 x1^-1)^2 = a^-2 and x1 = u x0 u^-1.
# In letters: a -> y, t -> X.
def subst(word, table):
    return reduce("".join(table[ch] for ch in word))

x0, x1 = "X", "yX"
u = reduce((x0 + inv(x1)) * 2)
lhs = reduce(inv(x1) + u + x0 + inv(u))           # x1^-1 u x0 u^-1
rel = cyc_reduce(lhs)
first = cyc_reduce("XyyxYYY")
rots = {first[i:] + first[:i] for i in range(len(first))} | \
       {inv(first)[i:] + inv(first)[:i] for i in range(len(first))}
check("(g) u = (x0 x1^-1)^2 equals y^-2", u == "YY", u)
check("(g) x1 = u x0 u^-1 is a cyclic conjugate of r1^{+-1}", rel in rots, rel)

print(f"\n{PASS} passed, {FAIL} failed")
