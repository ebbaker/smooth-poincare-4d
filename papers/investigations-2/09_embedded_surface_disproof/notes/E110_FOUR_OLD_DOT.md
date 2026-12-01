# E110 · Four old-dot hits after deleting only the trefoil

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline `726be8d`. Requested bounded `gpt-6.2-sol`/ultra. Actual
serving model and effort are unavailable. The input is the oriented
smooth regular three-sphere of signed #75 with inherited printed
orientations, retaining $U_0,U_1,R=U_2,\gamma_u,\gamma_\ell$.
The signed gluing keeps its inherited ordinary-precision qualification.
[Original chart](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[Frozen test](../research-progress/REGISTER.md)

There is an embedded spanning disk of the actual $R$ in this
five-component comparison. It clears both $U_1,\gamma_\ell$,
intersects $U_0$ in opposite-sign pairs on the marked sheets
$0,4\pmod{5}$, and meets $\gamma_u$ once negatively on sheet zero.
This attains the old-dot support which survives the finite five-fold
test at four trefoil hits. The count on the original trefoil requires
its restoration. [Cover conditions](../reviews/E108_FIVEFOLD_TOPOLOGY.md)

## One underpass isotopy

Erase exactly the original trefoil visits, keeping each crossing with
both branches retained. This gives a connected 41-crossing diagram.
On $\gamma_u$, the consecutive visits
`129.0 → 130.0 → 84.0 → 67.0` are all underpasses.
Fix the exterior germs `106.1` and `40.3`. Erase this projected
upper arc between the two germs. In the complement of the two stubs,
walk from the entry face through the oriented ports `6.3` and
`40.0` to the exit face. These cut the $U_0$ edges
`137.1 → 6.3` and `36.3 → 40.0` respectively. The three visited
faces are distinct. Join the ports by embedded arcs within the faces,
then place the new arc below all fixed strands. The old arc can
first be taken down into that same clear slab since every old
crossing on it is an underpass. Keeping the stubs fixed, isotope
one embedded arc to the other in the slab and lift to the
specified end heights. Its new visits are `142.2,143.2`.
The other components can be fixed during this isotopy.

The resulting diagram has 39 crossings. Erasing its new interval
recovers the identical signed projection with the same two named
stubs. The inverse uses the same slab and reinserts the original
four-crossing arc. This pulls the comparison disk back to the
original embedding of the reduced link, with the original
framings transported by the isotopy. [Darts, signs and inverse](../numerics/e110_four_old_dot/receipt.json)

## Exact graph witness and sheets

Use the left projection region of the Jordan rim, orienting the
disk upward using the inherited rim arrow. Put all $U_1$ and
$\gamma_\ell$ below the graph. The signed integer height witness
gives these hits on directed final edges, with the fraction measured
from the first listed dart.

| Component | Edge | Fraction | Sign | Sheet mod 5 |
| --- | --- | --- | ---: | ---: |
| $U_0$ | `36.3 → 143.1` | $1/3$ | $+$ | 4 |
| $U_0$ | `143.3 → 40.0` | $2/3$ | $-$ | 4 |
| $U_0$ | `38.3 → 27.3` | $1/2$ | $-$ | 0 |
| $U_0$ | `137.1 → 142.1` | $1/3$ | $+$ | 0 |
| $\gamma_u$ | `42.3 → 41.0` | $1/2$ | $-$ | 0 |

At a crossing the upper height exceeds the lower height. Linear
interpolation yields the listed transverse sign changes, which
persist under smoothing. The disk lifts on the high sheet at every
point because the entire $U_1$ lies below it. For $U_0$ use the
inherited high basing just after crossing 52, whose marked phase
equals that at retained `4.3`. Passing beneath $U_1$ at 7 and
29 advances the phase by $+1$ and $-1$ respectively. The local
lift has index minus the accumulated phase. The first pair of
hits lies in phase 1 and the second lies in phase zero. For
$\gamma_u$ keep the high basing after crossing 39. The axis
crossings removed by the detour have zero total advance. The new
crossings are only with $U_0$, so the sole upper hit retains
phase zero. [Graph heights and exact phase ledger](../numerics/e110_four_old_dot/receipt.json)

The new $U_0$ sites include one on the rail-side interval sharing
the original `137.1` dart. The graph and the inverse detour certify
the reduced disk and its lifted counts. A comparison at all
prescribed material sites and seam collars still requires explicit
coordinates through the original embedding, including the restored
trefoil.

Run `python3 -B replay.py | cmp - receipt.json` in
[`numerics/e110_four_old_dot`](../numerics/e110_four_old_dot/)
with Python 3.10 and NetworkX 3.1.
