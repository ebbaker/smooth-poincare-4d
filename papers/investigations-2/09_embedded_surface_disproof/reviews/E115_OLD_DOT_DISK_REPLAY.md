# E115 · Independent replay of the four-old-dot disk

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex at
`726be8d23549`. Actual serving model and effort are unavailable. Use
the signed #75 postband chart in the oriented smooth regular
three-sphere with the inherited printed arrows, omitting only \(m\).
The inherited ordinary-precision qualification on the gluing applies.
[Raw input, SHA-256 `ae12a8c785b4bf6c`](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[E110 certificate, SHA-256 `67738fac6c90181e`](../numerics/e110_four_old_dot/receipt.json)

**The actual \(R=U_2\) bounds a smooth disk in this five-component
comparison that clears \(U_1,\gamma_\ell\).** Its old-dot intersections
are opposite-sign pairs on lifts \(-1,0\) and its single upper hit
is negative on lift zero. In the five-fold comparison these are the
\(U_0\) sheets \(4,0\) and the upper sheet \(0\).
The additional punctures and marked placements in the full chart
remain separate.

## Raw underpass and its inverse

Retain a crossing exactly when both printed visits remain after
deleting the trefoil. This gives 41 crossings. On \(\gamma_u\) the
four consecutive visits `129.0,130.0,84.0,67.0` are underpasses, on
\(U_1,U_0,U_0,U_1\), respectively. They lie between departure
`106.1` and arrival `40.3`. Erase that arc, keeping the two endpoints
as one-valent stubs. I rebuilt the edge involution from the remaining
cyclic visits and recovered 38 faces by following the rotation and
its mates. The entry face crosses port `6.3` to the face with least
dart `6.2`, then crosses port `40.0` to the exit face. These are three
distinct cells. The two corresponding \(U_0\) edges in the erased
chart are `137.1→6.3` and `36.3→40.0`. Placing the new upper arc under
them gives incoming slots `142.2,143.2` on the upper and
`142.1,143.1` on \(U_0\). Both crossing signs are positive in the
printed arrows.

The old and new projected interiors are embedded and are under at
all their crossings with fixed strands. Each can be lowered into a
common clear slab, reserving product access collars at the two fixed
end germs. In a ball in that slab the two arcs are boundary-parallel
by the vertical sweep of their simple projections. They can therefore
be interchanged rel endpoint collars, extending the isotopy in the
slab and fixing the other four components. Erasing the new segment
exposes the same two-stub chart. The inverse uses the original saved
four visits and their heights. The 39-crossing rebuilt chart has the
same cyclic signed words as the E110 witness.
[E110 geometric construction](../notes/E110_FOUR_OLD_DOT.md)

## Graph intersections and basing

The final rim separates 32 left faces from nine right faces. I
extracted all 55 nonrim edges on the left from the rotation system,
verified the strict under-over inequalities using the supplied heights
and checked that \(U_1,\gamma_\ell\) are strictly below the disk.
For opposite endpoint heights \(h,k\), affine interpolation gives
the unique root at fraction \(|h|/|h-k|\) and the upward disk gives
intersection sign \(\operatorname{sgn}(k-h)\). These checks give the
following complete list.

| Curve | Directed raw edge | Fraction | Sign | Lift |
| --- | --- | ---: | :---: | ---: |
| \(U_0\) | `36.3→143.1` | \(1/3\) | \(+\) | \(-1\) |
| \(U_0\) | `143.3→40.0` | \(2/3\) | \(-\) | \(-1\) |
| \(U_0\) | `38.3→27.3` | \(1/2\) | \(-\) | \(0\) |
| \(U_0\) | `137.1→142.1` | \(1/3\) | \(+\) | \(0\) |
| \(\gamma_u\) | `42.3→41.0` | \(1/2\) | \(-\) | \(0\) |

Monotone fiber transport from the given diagram to the witness
heights preserves the crossing orders. Smoothing away from the
zeros realizes this graph in the redrawn chart, and applying the
inverse underpass isotopy gives the counted disk in the original
five-component link. The original \(R_0\) high basing after raw
crossing 2 is preserved. The paths from above to the left graph
avoid \(U_1\), which is below it. In the \(U_0\) source cycle the
high path after \(52\) has the same phase as the path after retained
visit `4.3`. The only signed axis events are \(7^+,29^-\).
They give running phase \(1\) at the first two dot hits and phase
zero at the other two. The upper high path remains just after
\(39\). The discarded upper underpasses \(129^-,67^+\) have zero
total axis advance, and the two inserted undercrossings are below
\(U_0\). The one upper hit thus keeps phase zero. A spectator
phase \(j\) gives lift \(-j\) on the disk based at \(R_0\),
which yields the table.

The new dot hit on `137.1→142.1` lies on a subdivision of the
reduced edge starting at the high-side \(U_0\) rail dart. That reduced
edge crosses several original trefoil projections before deletion.
The reduced root fraction alone gives no incidence with the original
foot-2 material seam. This reconstruction gives the five-component
disk and its inherited sheet labels. It does not establish the full
trefoil count or complete seam clearance.
