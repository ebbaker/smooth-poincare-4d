"""Independent checks for the named-spheres child of investigations-2/08 (notes B06, E08, E22).
Written for the Claude review of 29 November 2026.  Python standard library only."""
results = []
def check(name, ok):
    results.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name)

def inv(w): return w[::-1].swapcase()
def red(w):
    out = []
    for ch in w:
        if out and out[-1] == ch.swapcase(): out.pop()
        else: out.append(ch)
    return ''.join(out)
def mul(*ws): return red(''.join(ws))
def conj(g, f): return mul(g, f, inv(g))

# capitals are inverses; a = x^-1 y x, b = y
r = 'XyyxYYY'; h = 'XyyyxYYYY'; s = 'YxxyXXX'; t = 'yXXyx'
a = 'Xyx'; b = 'y'
check("r = a^2 b^-3 and h = a^3 b^-4", red(a*2 + 'YYY') == r and red(a*3 + 'YYYY') == h)
c = mul(h, b, inv(r), inv(b))
check("free identities: h b r^-1 b^-1 = a b^-1 and c (b c b^-1) = r b", c == mul(a, inv(b)) and mul(c, conj(b, c)) == mul(r, b))
v = mul(h, conj('y', h)); z = mul(inv(r), conj('y', inv(r)), conj('yy', inv(r)))
check("v and z are the words printed in E08 (lengths 18 and 25)", v == 'XyyyxYYYXyyyxYYYYY' and z == 'yyyXYYxyyyyXYYxyyyyXYYxYY')
A = lambda q: mul(inv(q), 'xx', q, 'XX')
B = lambda q: mul(q, 'XX', q, 'xx')
w = mul(A(v), B(z), 'X')
check("w = A(v) B(z) x^-1 is the 91-letter word of E08 with exponent row (-1, 6)",
      w == 'yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYYx'
      and (w.count('x') - w.count('X'), w.count('y') - w.count('Y')) == (-1, 6))
check("substituting (v,z)->(y,1) gives s and (v,z)->(1,y) gives t", mul(A('y'), 'X') == s and mul(B('y'), 'X') == t)
# v = y mod <<r>>, v = 1 mod <<h>>, z = 1 mod <<r>>, z = y mod <<h>>: checked through the free identities
#   v = h (b h b^-1), h = c (b r b^-1)            =>  v = c (b c b^-1) = r b = b   modulo r
#   z = r^-1 (b r^-1 b^-1)(b^2 r^-1 b^-2), r^-1 = b^-1 c^-1 h b  =>  z = b^-1 a^3 b^-2 = b modulo h
lhs = mul(h, inv(conj(b, r)))                       # should equal c freely
check("h = c (b r b^-1) holds in the free group", lhs == c)
check("b^-1 c b . c . b c b^-1 = b^-1 a^3 b^-2 in the free group (so z = y modulo h, where a^3 = b^4)",
      mul(inv(b), c, b, c, b, c, inv(b)) == mul(inv(b), a*3, inv(b)*2))

def mat_mul(P, Q, p):
    return ((P[0]*Q[0]+P[1]*Q[2]) % p, (P[0]*Q[1]+P[1]*Q[3]) % p, (P[2]*Q[0]+P[3]*Q[2]) % p, (P[2]*Q[1]+P[3]*Q[3]) % p)
def mat_inv(P, p):
    assert (P[0]*P[3]-P[1]*P[2]) % p == 1
    return (P[3] % p, (-P[1]) % p, (-P[2]) % p, P[0] % p)
def ev(word, X, Y, p):
    tab = {'x': X, 'y': Y, 'X': mat_inv(X, p), 'Y': mat_inv(Y, p)}
    M = (1, 0, 0, 1)
    for ch in word: M = mat_mul(M, tab[ch], p)
    return M
def tr(M, p): return (M[0] + M[3]) % p
p = 11; X = (0, 10, 1, 10); Y = (0, 2, 5, 9)
check("E08: over F_11 the stated matrices kill w and give traces 7 and 5 for r and h",
      ev(w, X, Y, p) == (1, 0, 0, 1) and tr(ev(r, X, Y, p), p) == 7 and tr(ev(h, X, Y, p), p) == 5)

T = lambda q: mul(q, 'XX', q, 'x')
def wj(j):
    zj = z*j if j >= 0 else inv(z)*(-j)
    return mul(A(v), zj, T(z), inv(zj))
rows = [(3,0,17,(0,16,1,11),(0,4,4,5),11,7),(3,1,5,(0,4,1,4),(0,2,2,2),3,4),(6,2,13,(0,12,1,4),(1,3,6,6),10,5),
        (9,2,17,(0,16,1,5),(1,9,0,1),12,5),(9,5,17,(0,16,1,9),(1,1,12,13),6,9),(11,0,11,(0,10,1,10),(0,5,2,2),4,6),
        (19,4,19,(0,18,1,11),(1,10,7,14),2,4),(19,10,19,(0,18,1,12),(0,8,7,14),5,16),(19,18,19,(0,18,1,4),(0,6,3,5),14,3)]
ok = True
for m, a_, p, X, Y, tr_r, tr_h in rows:
    for j in (a_, a_ - m, a_ + m):
        ok &= ev(wj(j), X, Y, p) == (1, 0, 0, 1)
    ok &= (tr(ev(r, X, Y, p), p), tr(ev(h, X, Y, p), p)) == (tr_r, tr_h) and tr_r != tr_h
check("E22: the nine matrix witnesses kill w_j at j = a, a-m, a+m and separate r from h by trace", ok)
surv = [j for j in range(18810) if j % 18 == 17 and j % 5 != 1 and j % 11 != 0 and j % 19 not in (4, 10, 18)]
check("E22: 640 residue classes modulo 18810 survive the stated congruences; the first is 17", len(surv) == 640 and surv[0] == 17)

print()
print(len(results), "checks,", sum(1 for _, ok in results if not ok), "failures")
