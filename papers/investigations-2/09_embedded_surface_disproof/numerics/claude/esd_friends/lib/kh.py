"""Rasmussen-type s-invariants via khoca (Lewark-Lobb): unreduced deformed sl(2) spectral sequence.

s_invariant(pd, field) : field = 0 for Q, or a prime p for F_p.
Frobenius algebra: X^2 - 1 (Lee) for char != 2, X^2 + X (Bar-Natan type) for F_2.
The E_infinity page of the unreduced theory of a knot is t^0 q^(s-1) + t^0 q^(s+1).
Sign convention (checked in tests/): s(positive torus knot T(2,3)) = +2.
"""
import re
from khoca import InteractiveCalculator

_CALC = {}

def _calc(field):
    if field not in _CALC:
        ring = 1 if field == 0 else field
        frob = (0, 1) if field == 2 else (-1, 0)
        _CALC[field] = InteractiveCalculator(ring, frob, 0)
    return _CALC[field]

def pd1(pd):
    m = min(min(c) for c in pd)
    return [[int(x) - m + 1 for x in c] for c in pd]

def lee_pages(pd, field=0):
    KH = _calc(field)
    res, mess = KH(pd1(pd), print_messages=True)
    return res, mess

_MON = re.compile(r'(?:(\d+))?t\^(-?\d+)q\^(-?\d+)')

def parse_poly(line):
    """ 't^0q^-3 + 2t^1q^5' -> {(0,-3):1, (1,5):2} """
    out = {}
    for c, t, q in _MON.findall(line):
        out[(int(t), int(q))] = out.get((int(t), int(q)), 0) + (int(c) if c else 1)
    return out

def s_invariant(pd, field=0, return_messages=False):
    res, mess = lee_pages(pd, field)
    txt = '\n'.join(mess)
    unred = txt.split('Unreduced Homology:')[1]
    lines = [l for l in unred.split('\n') if 't^' in l]
    last = parse_poly(lines[-1])
    if sum(last.values()) != 2 or any(t != 0 for (t, q) in last):
        raise ValueError('unexpected E_infinity page: %r' % (lines[-1],))
    qs = sorted(q for (t, q) in last for _ in range(last[(t, q)]))
    if qs[1] - qs[0] != 2:
        raise ValueError('unexpected E_infinity page: %r' % (lines[-1],))
    s = qs[0] + 1
    return (s, mess) if return_messages else s

def khovanov_poincare(pd, field=0):
    """Poincare polynomial of unreduced Khovanov homology over the field (page 1)."""
    res, mess = lee_pages(pd, field)
    txt = '\n'.join(mess)
    unred = txt.split('Unreduced Homology:')[1]
    lines = [l for l in unred.split('\n') if 't^' in l]
    return parse_poly(lines[0])
