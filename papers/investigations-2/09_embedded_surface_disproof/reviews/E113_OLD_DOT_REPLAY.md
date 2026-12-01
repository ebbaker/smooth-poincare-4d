# E113 · Independent replay of the old-dot obstruction

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
baseline `726be8d23549`. Actual serving model and effort are unavailable.
Use the signed #75 postband 128-crossing chart in the oriented smooth
regular three-sphere, its printed arrows, and \(R=U_2\). The inherited
ordinary-precision qualification on the signed exterior identification
applies. The receipt is the original degree-one test.
[Signed chart, SHA-256 `ae12a8c785b4bf6c`](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[E113 receipt, SHA-256 `39c8e65b62145434`](../numerics/e113_old_dot.json)

**Every smooth spanning disk for the actual \(R\) that clears
\(U_1,\gamma_\ell\) must meet \(U_0\) at least twice when transverse
to it**, even when \(m,\gamma_u\) are omitted. The preferred rim
longitude survives in a quotient of the four-component link group.

I extracted the 15-crossing diagram directly from the printed cycles,
retaining a label when both visits survive deletion of \(m,\gamma_u\).
Use \(x_j\) for the positive meridian of the arc leaving undercrossing
\(j\), and adopt the high whiskers from the original chart. For a row
with crossing \(j\), incoming arc \(i\), over-arc \(o\), and printed
sign \(e\), the relation is \(x_j=x_o^{-e}x_i x_o^e\).
In the following table the digit \(d\) assigns
\(x\mapsto(-1)^{\lfloor d/3\rfloor}x+(d\bmod3)\) on
\(\mathbb F_3\).

| \(j\) | \(i\) | \(o\) | \(e\) | Digit at \(j\) |
| ---: | ---: | ---: | :---: | ---: |
| 4 | 38 | 139 | \(+\) | 1 |
| 6 | 19 | 139 | \(+\) | 5 |
| 7 | 33 | 19 | \(+\) | 3 |
| 19 | 141 | 7 | \(+\) | 3 |
| 27 | 7 | 35 | \(+\) | 3 |
| 29 | 27 | 6 | \(-\) | 4 |
| 33 | 139 | 38 | \(+\) | 3 |
| 35 | 29 | 4 | \(-\) | 3 |
| 36 | 6 | 27 | \(-\) | 4 |
| 38 | 4 | 35 | \(-\) | 2 |
| 137 | 36 | 139 | \(-\) | 4 |
| 138 | 140 | 139 | \(-\) | 3 |
| 139 | 35 | 140 | \(-\) | 4 |
| 140 | 138 | 137 | \(+\) | 5 |
| 141 | 137 | 140 | \(+\) | 3 |

I composed actual permutations of \((0,1,2)\) with the rightmost
map applied first. All 15 equations hold. The 128-digit assignment
also satisfies every raw full-diagram relation and is the identity
on each meridian of \(m,\gamma_u\), confirming that it factors
through the deletion.

The retained rim has no self-crossing. Continue from just after
raw undercrossing 2 on the original \(R\), even though that label
is removed. The surviving underpasses occur in the order \(4^+,38^-\).
Thus the preferred longitude in this basing is \(x_{139}x_{35}^{-1}\).
Here \(x_{139}\) exchanges 0 and 1 and \(x_{35}\) exchanges 1 and 2.
Their product is \(x\mapsto x+1\). The alternative start just after
retained undercrossing 4 gives the inverse three-cycle. The original
basing selects the value in the receipt.

If a spanning disk avoided all three retained spectators, trimming
its rim collar would give an embedded disk in the exterior bounding
the preferred longitude, since a parallel from the spanning disk
has zero self-linking. The nonidentity longitude image excludes
that disk. The mixed signs at the four projected \(R,U_0\) crossings
are \(+,-,-,+\), so \(\operatorname{lk}(R,U_0)=0\).
Any transverse disk clearing the lower pair therefore has at least
one positive and one negative old-dot passage. The representation
uses no trefoil or upper-saddle clearance hypothesis and gives no
restriction on the sheet or sites of the required pair.
