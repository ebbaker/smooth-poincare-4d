# E119 · Independent replay of the full one-upper comparison

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
baseline `726be8d23549`. Actual serving model and effort are unavailable.
Use the signed #75 regular 128-crossing level in the oriented smooth
three-sphere, with all six components and their printed arrows.
The signed exterior identification retains the inherited
ordinary-precision qualification.
[Raw chart, SHA-256 `ae12a8c785b4bf6c`](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[E114 receipt, SHA-256 `20bd545f867e19c2`](../numerics/e114_restored_trefoil/receipt.json)

**The selected full-chart inverse gives a physical disk with
counts \((4,0,10,1,0)\) in the order \(U_0,U_1,m,\gamma_u,\gamma_\ell\).**
Its one upper hit is negative on the original disk-7 point, at
sheet zero. The \(U_0\) points form opposite pairs on sheets
\(-1,0\), and the positive sheet-zero point lies on the actual
lower rail of \(U_0\). The disk clears \(U_1,\gamma_\ell\).

## Replay of the eight-port support

I reconstructed the full-chart port search from the raw projection
before comparing with E114. The old upper interval has four consecutive
underpasses `129.0,130.0,84.0,67.0`. Erasing it leaves 124
crossings and a pair of one-valent stubs at `106.1,40.3`. The new
projection has to cross two subdivided \(U_0\) edges in the same
order as E110. In the full chart the original reduced first port
`6.3` is outside the entry face.

I obtained an edge involution from the cyclic visit words and used
its quarter-turn face cycles to search the full face dual. A path may
cross a trefoil edge or the proper directed subdivision of the next
\(U_0\) edge, with each face visited at most once. The four shortest
paths have eight edges. Their common prefix is
`108.1,107.1,112.1,70.3` and their possible suffixes are

- `58.2,58.1,57.1,37.0`
- `92.1,57.2,57.1,37.0`
- `92.1,94.1,37.1,37.0`
- `92.1,94.1,96.1,40.0`

The chosen first path crosses the following directed edges.
Its two \(U_0\) crossings occur between the two groups of three
trefoil crossings.

| Port | Mate | Owner | New upper arrival |
| --- | --- | --- | --- |
| `108.1` | `131.0` | \(m\) | `142.0` |
| `107.1` | `133.0` | \(m\) | `143.2` |
| `112.1` | `135.0` | \(m\) | `144.0` |
| `70.3` | `137.1` | \(U_0\) | `145.2` |
| `58.2` | `36.3` | \(U_0\) | `146.2` |
| `58.1` | `64.3` | \(m\) | `147.2` |
| `57.1` | `63.3` | \(m\) | `148.0` |
| `37.0` | `65.2` | \(m\) | `149.2` |

The new upper arc is under at every visit. The old and new
projections are simple arcs with the same two end germs.
Lower both into the same clear slab through those germs,
where they are boundary-parallel arcs in a ball. The slab
isotopy fixes the other five curves and the reserved end collars.
Extend it ambiently. The selected signed endpoint has 132
crossings. Erasing the new interval produces the same stubs
and signed spectator arcs, so the inverse uses the original
four underpasses with their old signed heights. Deleting the
trefoil from the endpoint and renaming \(145,146\) to \(142,143\)
recovers the E110 signed rotation. I also checked that each of
the other shortest paths gives this same reduced rotation.
[Reduced comparison](../notes/E110_FOUR_OLD_DOT.md) ·
[Full construction](../notes/E114_RESTORED_TREFOIL.md)

## Actual height witness and inverse intersections

The chosen final rim has 106 left faces and 28 right faces.
I checked E114's recorded height assignment for the chosen left
graph by reconstructing the endpoint edges and their crossing
partners. Specifically, at each left nonrim crossing the under
height is smaller than the over height, the rim pins use the
correct signs, and every \(U_1,\gamma_\ell\) left edge has both
ends below zero. Linear interpolation gives each crossing of
the upward graph the sign of its height change. A separate
minimum-cut computation in the priority \(\gamma_u,U_0,m\)
agreed on the geometric counts for all four shortest routes.
It selected a different tie among height assignments, so the
inverse locations below use only the producer's recorded heights.

The table expresses the hits on original printed edges.
Use E114's split parameters \(1/4\) on `137.1→70.3` and
\(1/2\) on `36.3→58.2`, and choose \(1/2\) on the six trefoil
crossed edges, all of which are disjoint from the named
trefoil points. A split at \(s\) sends its first subedge
coordinate \(t\) to \(st\), and its second subedge coordinate
to \(s+(1-s)t\). The table uses these explicit choices for
the otherwise unprescribed trefoil sites.

| Curve | Original printed edge | Fraction | Sign | Lift |
| --- | --- | ---: | :---: | ---: |
| \(U_0\) | `36.3→58.2` | \(1/6\) | \(+\) | \(-1\) |
| \(U_0\) | `36.3→58.2` | \(5/6\) | \(-\) | \(-1\) |
| \(U_0\) | `38.3→31.3` | \(1/2\) | \(-\) | \(0\) |
| \(U_0\) | `137.1→70.3` | \(1/12\) | \(+\) | \(0\) |
| \(m\) | `2.3→102.3` | \(1/2\) | \(-\) | \(-1\) |
| \(m\) | `112.1→135.0` | \(3/4\) | \(-\) | \(0\) |
| \(m\) | `64.3→58.1` | \(1/6\) | \(+\) | \(1\) |
| \(m\) | `93.3→20.3` | \(1/2\) | \(+\) | \(1\) |
| \(m\) | `57.1→63.3` | \(5/6\) | \(-\) | \(1\) |
| \(m\) | `133.0→107.1` | \(1/4\) | \(+\) | \(0\) |
| \(m\) | `108.1→131.0` | \(1/6\) | \(+\) | \(0\) |
| \(m\) | `108.1→131.0` | \(3/4\) | \(-\) | \(0\) |
| \(m\) | `65.2→37.0` | \(1/4\) | \(+\) | \(0\) |
| \(m\) | `65.2→37.0` | \(3/4\) | \(-\) | \(0\) |
| \(\gamma_u\) | `42.3→41.0` | \(1/2\) | \(-\) | \(0\) |

Passing from the full physical diagram to these graph heights by
vertical isotopy preserves order at every crossing and can fix
the specified material edge parameters. The flat graph pulls
back through that isotopy and then through the inverse underpass
to the original \(R\). It lifts at \(R_0\), based just after
raw 2, because \(U_1\) is below it on the whole footprint. I
started the other high phases after raw \(52,123,39\)
on \(U_0,m,\gamma_u\) and checked the signs of all axis
underpasses. A phase \(j\) at the hit of a zero lift contributes
to the lift \(-j\) on \(R_0\)'s disk. The upper detour removes
two opposite axis passages and inserts none. The trefoil sheet
counts at \(-1,0,1\) are \(1,6,3\), with signed sums \(-1,0,+1\).
Both dot pairs have zero signed sum on their respective sheets.

## Original rail and seam audit

The fourth old-dot hit is on the actual high-side \(U_0\) rail.
It occurs at \(1/12\) in the direction `137.1→70.3`, before both
the new projected crossing at \(1/4\) and the old \(L_-\) junction
at \(1/2\). The other three old-dot points are on the complementary
material and miss disk-1 and disk-4. The one upper hit remains
at disk-7 because the moved arc's two stubs and swept interval
avoid that material edge.

The 21 original names persist on the marked link. The endpoint
edge `70.3→145.3` has \(L_-\) at \(2/3\) in its listed
direction, including the corresponding foot-2 junction.
The \(R_+\) point at \(4/5\) on `65.3→67.1` becomes \(2/5\)
on `65.3→29.3` if the two old segments receive equal parameter
lengths across deleted crossing 67. Erasing 130 on \(U_0\) and
129 on \(U_1\) joins two edges on each original rail. This is
a projection change while the physical rail strands are fixed.
All other named curve points stay on their old edges. The old
foot-1 seam is the closed interval \([5/12,7/12]\) on
`27.1→19.0` with inverse coordinate \(6t-5/2\). The old foot-2
seam is \([7/18,1/2]\) on `36.2→70.3` with inverse coordinate
\(9t-7/2\). Each seam center has inverse coordinate \(1/2\)
and both complete intervals stay in the inverse data.
The rail incidence excludes this disk as a clearance certificate
for the full marked strip. The bounded replay verifies this
geometric witness and the finite graph optima at the stated
supports. Ten trefoil hits is not a lower bound for other
embedded disks.

The E114 replay also reproduces the frozen receipt byte for byte.
