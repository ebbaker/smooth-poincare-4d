# The right reverse-cap fan has an extra trefoil piercing

1 December 2026, America/New_York. For Edward B. Baker III with OpenAI
Codex on the fixed signed #75 nested corner-13 B inputs at
`6945e9e9c890`. The bounded SSR-E03cv request specifies
gpt-6.2-sol/ultra. Exact serving telemetry is unavailable. Work takes place
in the smooth oriented regular three-sphere. Use the printed component
arrows and orient the inherited disk \(D\) by its cap boundary.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_PIERCED_20261201.md) ·
[Original carried disk](../../../notes/codex/SSR_E03_UPPER_SADDLE_CAP2_20261130.md)

**The right reverse-cap graph has a negative piercing on the unwanted
trefoil arc \(5\to6\)**, in addition to the positive piercing on \(6\to5\).
Both can be taken over the exterior of the original two lobes, away
from the disk and its joining strip. A change confined to a thin
collar of the carried disk cannot remove either piercing. This fails the
once-pierced comparison for that specific surface and collar repair.

## The fixed surface before the push

Let \(\alpha\) be the printed old arc \(2^-\to3^+\), approaching the
negative face of \(D\) at both ends. In the normalized move-4 chart its
endpoint open edges are `6.2→11.0` and `4.1→13.0`,
with both fractions \(1/2\). For the return \(b\) on \(D\), take the
spoke from 3 to 4, the reverse cap from 4 to 11 and the spoke from 11
to 2. Use narrow inward parallels to the cap and round the joins at
4 and 11. The printed cap-slot sequence for the reverse path is
\[
 4.0,\ 20.0,\ 3.3,\ 13.3,\ 35.1,\ 43.3,\ 44.1,\ 25.0,\ 0.0,\
 22.1,\ 2.0,\ 1.0,\ 12.1,\ 48.1,\ 34.3,\ 47.3,\ 33.3,\ 11.1 .
\]
The limiting planar circuit uses \(\alpha\) from 11 to 4 and this
reverse cap. Its two branches have disjoint projected crossing labels
away from their common anchors. The circuit uses only the under
branch of the cap's half-twisted join at 0. The small parallel to
that branch is obtained at fixed inward strip parameter and still
projects injectively through the crossing ball. At 4 and 11 place
each spoke next to the retraced material in the quadrant incident to
its reverse collar, joining \(\alpha\) only at its endpoint.
These local changes give a Jordan projection for \(\alpha b\),
preserving the sides and height orders at 8, 17, 20 and 22.

Use the disk on the **right** of this oriented Jordan projection.
Cutting the full signed planar rotation along the limiting circuit
gives 35 cells there, 17 in the exterior and 18 in the positive-normal
lobe. Put the point at infinity in a left-side exterior face so the
right disk is compact in the plane. The right choice points to the
negative side near the under branch of the joining strip. In the stored local convention
the strip is
\[
 (s,\varepsilon t\cos(\pi(s+1)/2),\varepsilon t\sin(\pi(s+1)/2)),
 \qquad -1\le s,t\le1 ,
\]
with orientation \(ds\wedge dt\). At its central section the
\(y\)-component of the oriented normal is negative. The reverse cap
travels toward decreasing \(s\), so the right side points toward
increasing \(y\). This specifies the local face choice. Global
clearance of the graph from \(D\) is unnecessary for the negative
test below. [Joining strip model](../row1_cap2_upper_disk/independent/README.md) ·
[Face receipt](receipt.json)

Span the projected disk by a graph \(z=f(x,y)\). Set its boundary
height equal to that of \(\alpha b\). In small neighborhoods of the
two open-edge midpoints in the table prescribe the height gaps
\(h_m-f=t-\tfrac12\) and \(h_m-f=\tfrac12-t\), respectively, along the
indicated trefoil edges. Here \(h_m\) is the trefoil height and \(t\)
is the printed edge coordinate near the midpoint. Extend these
profiles transversely in disjoint planar neighborhoods, and extend
the boundary data inward in a thin collar. A smooth partition of
unity extends the prescribed functions to the whole projected disk,
with the joins rounded in the endpoint neighborhoods. This embedded
spanning trial is nonvertical. The two transverse local hits follow
without choosing the interpolation in the remainder of the disk.

| Trefoil excursion, in printed order | Height at entry and exit relative to the boundary of the fan | Chosen exterior hit at \(t=1/2\) |
| --- | --- | --- |
| \(5\to6\) piece, `8.0→20.3` | Below the old arc `8.1`, above the reverse collar at `20.0` | `8.2→20.3`, negative |
| \(6\to5\) piece, `17.3→22.0` | Above the old arc `17.0`, below the reverse collar at `22.1` | `53.2→21.0`, positive |

The negative excursion is a single edge entirely outside both lobes.
The positive excursion runs through `54.0,51.3,23.0,53.0,21.0,45.0,31.0`
between the listed ends. Its last two edges project into the
positive-normal lobe, while the chosen hit edge projects into the
exterior. Every displayed excursion edge lies in the right domain
up to its ends and small collar perturbations. The height gaps at
entry and exit have opposite signs, so every graph for this
unchanged return has a hit on each excursion. The disk has downward
graph orientation from \(\alpha b\). Thus increasing height gap
gives the sign \(-1\) at the unwanted transverse hit and decreasing
gap gives \(+1\) at the desired one. The graph construction fixes
both signs and locations in disjoint small balls missing \(D\) and
the rest of the boundary. The two hits are sufficient to reject the
trial. Its full puncture inventory was left undetermined.

## The specified point push and the lower strip

Replace \(b\) by its image \(b_+\) under the prescribed moving endpoint
track \(Y^2X^{-1}Y^{-1}X\) on the abstract disk, with the other endpoint
and the other distinct punctures fixed. This keeps the embedded
physical \(\alpha\) fixed, including the coincidence \(R_-=2^-\).
[Based tracks and point-push convention](../row1_dot_push_check/README.md)

The trial for this new boundary keeps the graph away from \(D\)
and changes its return in the negative-side product collar of \(D\).
For an explicit spanning map before an embedding check, interpolate
between \(b\) and \(b_+\) relative to endpoints in a disk coordinate
on \(D\), allowing the homotopy to pass through punctures. Attach its
trace as a strip to the graph along \(b\), collapsing its two short
ends to the fixed endpoints. A small negative normal displacement
of the open trace fits in any chosen collar. A relative embedding
would require resolving this collar geometry. The first decisive
failure occurs away from it. Take the collar disjoint from the two
hit balls. Any change to this trace or the graph supported in that
collar leaves the negative \(5\to6\) piercing and the positive
\(6\to5\) piercing present. The inherited word \(YXY^{-2}\) multiplied
by the specified track reduces to \(X\), so the new boundary links the
trefoil by \(+1\). The two retained piercings sum to zero. Any transverse
spanning disk formed by such a repair would need at least one further
positive piercing. A putative once-pierced bigon would have to change
the exterior along \(5\to6\).

The two chosen midpoints were replayed as temporary probes through
the same 132 elementary operations, including the common chart
sequence for the lower feet. They are separate from the 21
inherited names. In the postband raw chart they lie at \(1/6\) on
`37.2→96.1` and \(1/2\) on `90.2→21.0`, respectively, with the
same signs. Both trefoil edges are retained without subdivision
by the seven strip cuts. At either piercing the transported small
ball can be shrunk off the new strip, rails and belt, since the
embedded strip and belt are disjoint from the old trefoil.
This verifies survival of both local witnesses. Global clearance
of the trial surface from the new material remains open.

The input disk, both feet and seams, all 21 names, both positive
half-twisted bands and the 17 saved moves are preserved. The disk
still has unsigned counts \((2,2,2,1,0)\) and signed sums
\((0,0,0,-1,0)\) in order \((U_0,U_1,m,\gamma_u,\gamma_\ell)\).
The two trial hits belong to the proposed auxiliary surface. The raw
cap closures are \(U_1,U_2,U_0\) at 5, 8 and 9, the framed curves
remain \(m(+3),\gamma_u(0),\gamma_\ell(0)\), and the closing
4-handle is present at counts \((1,3,3,0,1)\).
[Lower strip placement](../../../notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md) ·
[Exact charts and inverse seams](../row1_lower_strip/receipt.json)

Run `python3 -B replay.py | cmp - receipt.json` from this directory.
The standard-library replay reconstructs the projected right region
from the signed rotation, checks the two oriented excursions and their
boundary pins, and carries the two probe coordinates to the postband
chart. The graph construction and the locality of the collar comparison
supply the geometric inference.
