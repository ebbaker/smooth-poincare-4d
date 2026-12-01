# E114 · Lift the upper underpass with the trefoil restored

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline `726be8d`. Requested bounded `gpt-6.2-sol`/ultra. Actual
serving model and effort are unavailable. The input is the signed
128-crossing oriented regular three-sphere of #75 with all six
components and inherited printed arrows. Take $R=U_2$ and orient
the disk by $R$. The signed gluing retains its inherited
ordinary-precision qualification.
[Source](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[Reduced E110 detour](E110_FOUR_OLD_DOT.md)

A single supported redraw gives a disk with geometric counts
$(4,0,10,1,0)$ in order $U_0,U_1,m,\gamma_u,\gamma_\ell$.
Its four $U_0$ hits form opposite pairs on the marked sheets
$0,4\pmod5$. It retains the upper hit at the original disk-7 site,
negative on sheet zero. By the five-fold obstruction, four $U_0$
hits are the minimum among full disks clearing $U_1,\gamma_\ell$
and meeting $\gamma_u$ once. The ten trefoil hits are optimal in
the stated graph family on the four shortest lifted routes.
[Five-fold topological interpretation](../reviews/E108_FIVEFOLD_TOPOLOGY.md)

## Replacement and inverse

The original upper arc still reads exactly
`129.0 → 130.0 → 84.0 → 67.0`, and all four visits are underpasses.
Its exterior germs are `106.1` and `40.3`. The literal reduced
route fails at its first port `6.3`. In the full chart after erasing
the moving arc, the entry face is numbered 1 and the face of that
oriented port is 19. Refining the face path by crossing the
restored trefoil gives four shortest paths, with eight ports each.
They cross the two prescribed $U_0$ edge projections in the
specified order and otherwise only $m$. This finite enumeration
has 60 examined path states and uses simple face paths of length
at most 12, stopping after exhausting the first successful length.

Use the following one of the four. The orientation lists each
port from one face toward the next.

| Port | Mate on erased chart | Fixed strand |
| --- | --- | --- |
| `108.1` | `131.0` | $m$ |
| `107.1` | `133.0` | $m$ |
| `112.1` | `135.0` | $m$ |
| `70.3` | `137.1` | $U_0$ |
| `58.2` | `36.3` | $U_0$ |
| `58.1` | `64.3` | $m$ |
| `57.1` | `63.3` | $m$ |
| `37.0` | `65.2` | $m$ |

Pull the old arc into a clear low slab and move it to the new
simple face path there, fixing the stubs and all fixed components.
The replacement is under at all eight visits. It yields the
132-crossing diagram. Erasing the eight new visits restores the
exact old stubs and their signed complement. Reinserting the
four saved underpasses is the inverse. Erasing only $m$ from
the endpoint recovers all signed darts of the E110 endpoint,
with the two surviving new crossings renamed. The ambient
isotopy transports the framed curves and applies in reverse
to supply the disk on the original embedding.
[Full route, endpoint, and inverse](../numerics/e114_restored_trefoil/receipt.json)

## Exact intersections and material coordinates

Choose the left projection region of the Jordan rim, with $U_1$
and $\gamma_\ell$ entirely below the graph. The height cut
prioritizes $\gamma_u,U_0,m$ in that order, with the two lower
clearances imposed. All four shortest lifted routes give the
same optimum, with signed sums $(0,0,0,-1,0)$. The upward
orientation of the left graph and the linear interpolation of
strict crossing heights give the following positions in the
representative endpoint. Edge fractions are measured from the
first dart.

| Strand | Endpoint edge | Fraction | Sign | Sheet mod 5 |
| --- | --- | --- | --- | --- |
| $U_0$ | `36.3 → 146.1` | $1/3$ | $+$ | 4 |
| $U_0$ | `146.3 → 58.2` | $2/3$ | $-$ | 4 |
| $U_0$ | `38.3 → 31.3` | $1/2$ | $-$ | 0 |
| $U_0$ | `137.1 → 145.1` | $1/3$ | $+$ | 0 |
| $m$ | `2.3 → 102.3` | $1/2$ | $-$ | 4 |
| $m$ | `144.3 → 135.0` | $1/2$ | $-$ | 0 |
| $m$ | `64.3 → 147.1` | $1/3$ | $+$ | 1 |
| $m$ | `93.3 → 20.3` | $1/2$ | $+$ | 1 |
| $m$ | `148.3 → 63.3` | $2/3$ | $-$ | 1 |
| $m$ | `133.0 → 143.1` | $1/2$ | $+$ | 0 |
| $m$ | `108.1 → 142.1` | $1/3$ | $+$ | 0 |
| $m$ | `142.3 → 131.0` | $1/2$ | $-$ | 0 |
| $m$ | `65.2 → 149.1` | $1/2$ | $+$ | 0 |
| $m$ | `149.3 → 37.0` | $1/2$ | $-$ | 0 |
| $\gamma_u$ | `42.3 → 41.0` | $1/2$ | $-$ | 0 |

On the fixed old $U_0$ material the first pair is at $1/6,5/6$
on `36.3 → 58.2` when the new crossing is placed at $1/2$ of
that edge. The negative sheet-zero hit is on the old arc
`38.3 → 31.3` at $1/2$. The positive sheet-zero hit lies on
the lower rail at $1/12$ of `137.1 → 70.3` when the new crossing
is placed at $1/4$ of that edge. It is strictly before the
foot-2 junction and $L_-$ at the old halfway point. Neither
old $U_0$ puncture at disk-1 or disk-4 is used. The one
negative upper hit is the original disk-7 point. The sheet
calculations use the same high basings as E110 and the raw
trefoil high basing after 123. The disk is above the whole
axis and the trefoil visits on each sheet have signed sum
consistent with the inherited linking ledger.

All 21 original names remain on the carried material.
$L_-$ and the corresponding foot-2 junction have coordinate
$2/3$ in direction `70.3 → 145.3`. The original edge containing
$R_+$ fuses across erased crossing 67. Giving the two old
segments equal lengths places $R_+$ at $2/5$ of
`65.3 → 29.3`. Remaining named curve points have their old
edges, and the two seam centers retain their original material
parameters. The two rails are fixed in space during the upper
detour, with a fusion at 130 on $U_0$ and at 129 on $U_1$ in
the projection. Both original attaching intervals and all
four junction data are retained in the receipt. The graph
proof does not give a relative surface movie respecting the
full seam supports, the original material puncture pattern,
or the strip placement required for cancellation.

Run `python3 -B replay.py | cmp - receipt.json` in
[`numerics/e114_restored_trefoil`](../numerics/e114_restored_trefoil/)
with Python 3.10 and NetworkX 3.1.
