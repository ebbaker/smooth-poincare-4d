#!/usr/bin/env python3
"""Andrews-Curtis trivializations of the short weight classes of BS(2,3), found by a bounded search.

Section 4 of the Claude brainstorm note of 28 November 2026. For a word g over -1
in G_1 = <x, y | x^-1 y^2 x = y^3> the presentation <x, y | r_1, g> presents the
trivial group. This script

(a) searches for an Andrews-Curtis trivialization of <x, y | r_1, g> for the two
    classes of translation length three and for the four classes of length five
    with sign pattern (-,-,+,-,+), and finds one in every case;
(b) verifies every path with a separate brute-force step checker;
(c) with --long, runs the same search on the twelve classes of length five with
    sign pattern (-,-,-,+,+), which contain the minus presentation, up to the
    node budget given on the command line. A failure of a bounded search proves
    nothing; the result of the run made for the note is quoted in the README.

A state is an unordered pair of cyclic words, each taken up to rotation and
inversion. A step replaces one relator R by the cyclic reduction of
(rotation of R)(rotation of S or of S^-1). Rotation is conjugation, so each step
is a composition of the three Andrews-Curtis moves. Capitals are inverses.

Usage:  python3 check_03_ac_paths.py                      (a) and (b), under a second
        python3 check_03_ac_paths.py --paths              the same, printing each path
        python3 check_03_ac_paths.py --long N             also (c), N states per word (about 70 s and 1 GB per word at N = 100000)
        python3 check_03_ac_paths.py --long N --half 0    (c) on the first six words only; --half 1 for the other six
"""
import heapq
import sys
import time

PASS = FAIL = 0


def check(name, ok, detail=""):
    global PASS, FAIL
    PASS += bool(ok)
    FAIL += (not ok)
    print(("PASS  " if ok else "FAIL  ") + name + (("  [" + detail + "]") if detail else ""))


def inv(w):
    return w[::-1].swapcase()


def fred(w):
    out = []
    for ch in w:
        if out and out[-1] == ch.swapcase():
            out.pop()
        else:
            out.append(ch)
    return "".join(out)


def cred(w):
    w = fred(w)
    i, j = 0, len(w) - 1
    while i < j and w[i] == w[j].swapcase():
        i += 1
        j -= 1
    return w[i:j + 1]


def canon(w):
    best = None
    for v in (w, inv(w)):
        d, n = v + v, len(v)
        m = min(d[i:i + n] for i in range(n))
        if best is None or m < best:
            best = m
    return best if best is not None else ""


def neighbours(A, B, maxlen):
    """Steps with cancellation only (the search); the verifier below does not use this function."""
    out = set()
    for R, S in ((A, B), (B, A)):
        rotsR = [R[i:] + R[:i] for i in range(len(R))]
        for T in (S, inv(S)):
            rotsT = [T[i:] + T[:i] for i in range(len(T))]
            for a in rotsR:
                last = a[-1].swapcase()
                for b in rotsT:
                    if b[0] != last:
                        continue
                    w = cred(a + b)
                    if 0 < len(w) <= maxlen:
                        c = canon(w)
                        out.add((c, S) if c <= S else (S, c))
    return out


def search(r1, r2, maxlen=22, cap=20000):
    A, B = canon(cred(r1)), canon(cred(r2))
    start = (A, B) if A <= B else (B, A)
    heap = [(len(A) + len(B), 0, start)]
    parent = {start: None}
    popped = 0
    while heap and popped < cap:
        tot, _, st = heapq.heappop(heap)
        popped += 1
        if tot == 2:
            path, cur = [], st
            while cur is not None:
                path.append(cur)
                cur = parent[cur]
            return path[::-1], popped
        for nst in sorted(neighbours(st[0], st[1], maxlen)):      # sorted: the run is reproducible
            if nst not in parent:
                parent[nst] = st
                heapq.heappush(heap, (len(nst[0]) + len(nst[1]), len(parent), nst))
    return None, popped


# --- independent step checker ------------------------------------------------
def step_ok(s, t):
    """t is obtained from s by replacing one relator R by cred(rot(R) rot(S^+-1)), up to rotation and inversion."""
    for R, S in ((s[0], s[1]), (s[1], s[0])):
        if S not in t:
            continue
        new = t[0] if t[1] == S else t[1]
        if t[0] == t[1] == S:
            new = S
        for T in (S, inv(S)):
            for i in range(len(R)):
                a = R[i:] + R[:i]
                for j in range(len(T)):
                    b = T[j:] + T[:j]
                    if canon(cred(a + b)) == new:
                        return True
    return False


def verify(path, r1, g):
    A, B = canon(cred(r1)), canon(cred(g))
    if set(path[0]) != {A, B}:
        return False
    for s in path:
        if any(w != canon(cred(w)) for w in s):
            return False
    if not all(step_ok(s, t) for s, t in zip(path, path[1:])):
        return False
    last = path[-1]
    return sorted(w.lower() for w in last) == ["x", "y"]


R1 = "XyyxYYY"                      # x^-1 y^2 x y^-3
LENGTH3 = ["XXyxy", "XXyxY"]
LENGTH5_ALTERNATING = ["XXyxYXyxY", "XXyxyXyxy", "XXyxYXyxy", "XXyxyXyxY"]     # pattern (-,-,+,-,+)
LENGTH5_BLOCK = ["XXXyxxY", "XXXYxxy", "XXXyxxy", "XXXYxxY", "XXXYxYxY", "XyXXYxxy",
                 "XXXYxYxy", "XyXXYxxY", "XXXyxYxY", "XyXXyxxy", "XXXyxYxy", "XyXXyxxY"]  # pattern (-,-,-,+,+)

check("(b) the step checker rejects a non-step and a path with a wrong start",
      not step_ok(("XXyxy", "XYYxyyy"), ("X", "XYYxyyy"))
      and not verify([("X", "Y")], R1, "XXyxy"))

for label, words in (("length 3", LENGTH3), ("length 5, pattern (-,-,+,-,+)", LENGTH5_ALTERNATING)):
    for g in words:
        path, popped = search(R1, g)
        ok = path is not None and verify(path, R1, g)
        check(f"(a,b) {label}: <x, y | r_1, {g}> trivialized and the path verified", ok,
              f"{len(path) - 1} steps, {popped} states expanded, longest relator {max(len(w) for s in path for w in s)}" if path else f"no path in {popped} states")
        if path and "--paths" in sys.argv:
            print("      " + " -> ".join(f"({s[0]}, {s[1]})" for s in path))

if "--long" in sys.argv:
    budget = int(sys.argv[sys.argv.index("--long") + 1])
    words = LENGTH5_BLOCK
    if "--half" in sys.argv:
        h = int(sys.argv[sys.argv.index("--half") + 1])
        words = LENGTH5_BLOCK[6 * h:6 * h + 6]
    print(f"\n(c) bounded search, {budget} states per word, relators of length at most 20:")
    for g in words:
        t0 = time.time()
        path, popped = search(R1, g, maxlen=20, cap=budget)
        if path is not None:
            check(f"(c) <x, y | r_1, {g}> trivialized and the path verified", verify(path, R1, g), f"{len(path) - 1} steps, {popped} states")
        else:
            print(f"NOTE  (c) {g}: no trivialization among {popped} states ({time.time() - t0:.0f} s); this proves nothing", flush=True)

print(f"\n{PASS} passed, {FAIL} failed")
