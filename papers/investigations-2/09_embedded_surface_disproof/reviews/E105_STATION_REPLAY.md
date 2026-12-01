# E105 · Independent replay of the right disk and the lower station

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
baseline `726be8d23549`. Actual serving model and effort are unavailable.
The input is the signed #75 row-1 nested corner-13 B 128-crossing regular
level in the oriented smooth three-sphere. Use the inherited printed
arrows and orient the disk by \(R=U_2\). The inherited ordinary-precision
qualification on the signed exterior identification applies.
[Bounded E101 question](../research-progress/handoffs/REQUEST_E100_SPLIT_RIM_20261201.md)

I reconstructed the rim sides, station support, signed punctures and
lift labels from the original chart and height witness before comparing
with E101. The right graph gives a spanning disk on the original marked
link with counts \((2,0,6,3,0)\) on \(U_0,U_1,m,\gamma_u,\gamma_\ell\).
The whole station shrink can take place off this disk. The two \(U_0\)
hits are on old material at new sites. The projection's right graph
class forces six trefoil and three upper passages.
[E101 note](../notes/E101_STATION_DISK.md)

## Projection and support

I paired each outgoing raw dart with the following incoming dart of its
printed component cycle. In the rotation system a face advances by a
positive quarter-turn and then crosses to the mate dart. There are 130
faces. A flood fill crossing every nonrim edge isolates the right
region of \(R\), with 28 faces, and the left region, with 102. The rim
has 40 visits at distinct labels. The face adjacent to the mate of
each rim departure is right, and that at the departure is left.
Every visit of \(U_1\) and each dart at labels 135–141 lies left.
[Raw source, SHA-256 `ae12a8c785b4bf6c`](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

In the presurgery chart the eight cells of the lower-band path, indexed
by their least darts, are `7.1,79.2,80.0,83.2,81.1,81.2,28.0,28.1`.
All their face darts belong to the left side when tracked into the
postband rotation, which keeps the rim fixed. The last cell contains
the pre-twist station. The left side also contains all 22 edges of the
two complete rails and the four join edges. Use a narrow tube for the
station disk within the last cell. Its local ellipse has a normal with
negative component along the foot-1-to-foot-2 core. The \(U_0\) rail
accordingly meets it negatively on `139.2→138.1`, and the \(U_1\)
rail positively on `140.1→141.2`, both read in the printed
directions. The transverse section and a parallel section give the
zero framing. The rotating section family through the positive
half-twist gives the archived post-twist comparison.
[Raw preband chart](../02_standard_sphere_recognition/numerics/codex/row1_move17_signed/preparation.json) ·
[Station and rail geometry, SHA-256 `1c2e7635a89da3ef`](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip_check/receipt.json)

The height prescription can be pulled back to the original chart.
Put the rim at height zero and take the archived 54 endpoint heights
on the 34 right-side spectator edges, interpolated monotonically
between opposite-height endpoints and smoothed outside the transverse
zeros. At every crossing the starting and ending heights satisfy the
same strict over-under inequality. Convex interpolation between the
two height functions preserves the crossing order. Extend the strand
velocities to vertical vector fields supported in small neighborhoods
and use their flow to obtain an ambient isotopy. The right region and
a small collar suffice for this deformation, with the complete marked
left station and foot collars outside its support. Invert the flow on
the zero graph over the right region to get the disk in the actual
chart. The inverse preserves the material coordinates of the zeros.
[Original height witness, SHA-256 `427f9e519395c8ea`](../02_standard_sphere_recognition/numerics/codex/row1_dot_graph/receipt.json)

Shrinking the lower circle along the punctured station disk about its
\(U_1\) intersection gives a small positive meridian of \(U_1\).
The annular trace misses \(R,U_1,m,\gamma_u\), so the ambient extension
can fix those components. It can be supported strictly in the left
projection region and away from both feet. Its support necessarily
meets \(U_0\): the original lower circle links \(U_0\) by \(-1\)
and the resulting small meridian links the original \(U_0\) by zero.
The inverse station diffeomorphism restores the original \(U_0\)
and acts pointwise as the identity on the right disk. Thus the
relative construction supplies the disk on the original link, with
the two rails clear.

## Signed hits and high sheet labels

On a right edge with endpoint heights \(h,k\) of opposite sign,
the transverse zero occurs at fraction \(|h|/|h-k|\) in the
printed direction. The right disk has downward normal,
so its sign is the negative of the sign of \(k-h\).
The lift of the disk lies at sheet zero along the whole footprint:
the vertical paths to the high chart avoid the left-projected
\(U_1\). Starting at the first raw undercrossings \(52,123,39\)
on \(U_0,m,\gamma_u\), advance by each signed lower passage
beneath \(U_1\). A spectator passage at running level \(h\)
on its zero lift contributes to sheet \(-h\) on the disk with
rim \(R_0\), based just after raw crossing 2. The following
material edges use outgoing and then incoming raw darts.

| Curve | Edge | Fraction | Sign | Sheet |
| --- | --- | ---: | :---: | ---: |
| \(U_0\) | `88.1→52.0` | \(1/3\) | \(+\) | \(0\) |
| \(U_0\) | `35.2→39.3` | \(1/2\) | \(-\) | \(0\) |
| \(m\) | `120.2→77.1` | \(1/2\) | \(-\) | \(0\) |
| \(m\) | `78.1→60.2` | \(1/2\) | \(+\) | \(1\) |
| \(m\) | `75.1→74.2` | \(1/2\) | \(+\) | \(0\) |
| \(m\) | `114.2→85.1` | \(1/2\) | \(-\) | \(-1\) |
| \(m\) | `86.1→110.2` | \(1/2\) | \(+\) | \(-1\) |
| \(m\) | `22.2→2.1` | \(1/2\) | \(-\) | \(-1\) |
| \(\gamma_u\) | `122.2→71.1` | \(1/2\) | \(-\) | \(-1\) |
| \(\gamma_u\) | `72.1→43.0` | \(1/2\) | \(+\) | \(-1\) |
| \(\gamma_u\) | `62.2→42.1` | \(1/2\) | \(-\) | \(0\) |

The extra trefoil pair and extra upper pair both use lift \(-1\).
Each right excursion entered below \(R\) and left above \(R\), or
entered above and left below, forces at least one graph intersection.
The six trefoil rows and three upper rows above arise from nine such
disjoint excursions. The displayed graph attains these two fixed-side
lower bounds.
[High basing conventions](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_global/README.md)

## Names and both seams

Among the 21 names, \(H_-,H_+\) are the two rim points.
\(L_+,T_-,4^+\) land in the right region at flattened heights
\(-3/2,-3/2,-5/3\). Thus these three sites miss the disk even though
they project into it. \(L_-\) is the high \(U_0\) join on foot 2.
\(P_\pm,Q_\pm,R_\pm,T_+,1^-,2^-,3^+,5^-,6^+,7^-\)
all project left. The original \(R_-=2^-\) and \(P_-=5^-\)
coincidences are preserved in the chart. The two remaining names
are the centers of the inverse seams. In particular the right
graph misses both original old \(U_0\) sites \(1^-,4^+\).

The full source intervals are closed. If \(t\) is measured
in the printed source edge direction, the normalized seam coordinate
\(v\) and those intervals are as follows.

| Foot | Source edge | Closed \(t\)-interval | \(v\) | Low and high join edges |
| --- | --- | --- | --- | --- |
| 1 | `27.1→19.0` | \([5/12,7/12]\) | \(6t-5/2\) | `27.1→124.3`, `19.0→123.3` |
| 2 | `36.2→70.3` | \([7/18,1/2]\) | \(9t-7/2\) | `36.2→137.2`, `70.3→137.1` |

The source centers are \(1/2,4/9\), respectively, both at
\(v=1/2\). The complete seam collars lie in the open left region.
The rail arrows run from foot 1 low to foot 2 high for \(U_0\)
and from foot 2 low to foot 1 high for \(U_1\). The original
ledger supplies the two positive half-twists, the 17 moves and
their signed endpoint map, the cap closures \(5,8,9\) for
\(U_1,U_2,U_0\), the coefficients \(+3,0,0\) on
\(m,\gamma_u,\gamma_\ell\) and the closing four-handle.
[Complete foot-collar check](../02_standard_sphere_recognition/numerics/codex/row1_lower_access_check/) ·
[Physical marks and handle ledger, SHA-256 `c467e4128661ab67`](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_rim/receipt.json)

The independent table and incidence computations agree with
the E101 receipt. Its standard-library replay also reproduces that
receipt byte for byte. The right disk provides simultaneous lower
clearance and the stated counts in the original chart. The target
with four trefoil passages, one negative upper passage, and the
specified old \(U_0\) sites requires a disk outside this fixed
right graph class.
[E101 receipt, SHA-256 `a5dcf3eaca8da6c2`](../numerics/e101_station/receipt.json)
