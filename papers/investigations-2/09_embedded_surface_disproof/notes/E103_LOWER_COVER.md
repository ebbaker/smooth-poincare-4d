# E103 · Four trefoil hits with the lower pair clear

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex,
baseline `726be8d`, requested bounded `gpt-6.2-sol`/ultra.
Actual serving model and effort are unavailable. Work in the oriented
smooth regular three-sphere of the signed #75 row-1 nested corner-13 B
128-crossing level. The printed arrows orient the cores and the arrow
of $R=U_2$ orients its disks.
[Frozen request](../research-progress/handoffs/REQUEST_E100_SPLIT_RIM_20261201.md) ·
[Signed starting diagram](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

**The minimum number of trefoil hits on an embedded spanning disk for
$R$ disjoint from $U_1\cup\gamma_\ell$ is exactly four.** The two deleted
curves $U_0,\gamma_u$ have unrestricted intersections in this assertion.

## Positive Hopf pair and the lower bound

In the two-component deletion $U_1\cup\gamma_\ell$, the only two
crossings are 140 and 141, both positive. The respective oriented
entry cycles are `140.3, 141.2` and `140.0, 141.1`. The components
are Jordan curves in projection and exchange over/under order.
This is the positive Hopf diagram.

The deletion $U_1\cup R$ has no crossings. Its exterior has free
group on the positive meridians $a,b$ in that order. In the complete
four-component deletion, reading $m$ beneath these two dots gives
30 signed letters. The replay freely and cyclically reduces them
to $b^{-1}a^{-1}b\,a\,b\,a\,b^{-1}a^{-1}$. For any spanning disk
clearing $U_1$, cutting the dot exterior on that disk gives an
adapted ordered meridian basis, and each hit on $m$ contributes one
$b^{\pm1}$ before cyclic reduction. The two ordered bases with the
same meridian conjugacy classes differ by common conjugation, by
the free-product argument in E99. The four surviving $b$ letters
force at least four hits.
[Disk-adapted basis and lift convention](E99_DIRECT_DISK.md#four-hit-allocation-and-the-signed-comparison)

The physical transverse station disk $E_\ell$ has boundary
$\gamma_\ell$, one positive hit on $U_1$, and is disjoint from $R$
and $m$. Shrinking $\gamma_\ell$ through this punctured station disk
extends to an ambient isotopy fixing $R,U_1,m$. For any $R$ disk
clearing $U_1$, take the final meridian in a tubular neighborhood
of $U_1$ disjoint from that disk and pull the disk back by the
isotopy. Its trefoil intersection count is preserved. Thus every
count realizable with $U_1$ clear is realizable with the lower
pair clear. The station argument explains why purely drilling
$\gamma_\ell$ cannot improve any bound on the trefoil count in
this deletion.
[Signed station sections](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip_check/receipt.json) ·
[Independent lower-station proof](../reviews/E99_DIRECT_DISK_REPLAY.md)

## Disk in the actual four-component sublink

Delete $U_0,\gamma_u$ directly from the signed PD, retaining a crossing
if both of its visits survive. The result has 63 crossings, all on
the four named curves. The replay checks the following fourteen
empty Reidemeister II faces in succession, with raw slots and the
clockwise face successor used by the diagram loader.

```text
(3.3, 73.0)     (20.0, 76.1)   (46.2, 47.3)   (91.1, 93.0)
(95.2, 96.3)    (65.2, 66.3)   (63.3, 94.0)   (64.3, 92.0)
(116.0, 118.1)  (85.2, 86.3)   (110.2, 114.1) (115.2, 117.3)
(55.2, 56.3)    (109.2, 113.1)
```

At each step the signed planar rotation system is connected and
spherical. Each indicated face has two distinct vertices and two
edges, with the same strand over at both crossings and signs
opposite. The four distinct exterior ports follow the two local
strands through the deleted crossings, giving exactly the child
diagram's two smoothed edges. Reinsert the same signed pair at
those ports in the inverse move. This checks a reversible local
isotopy of all four retained components and keeps the two lower
crossings 140 and 141.

In the 35-crossing chart the projected rim is a Jordan curve. Both
$U_1$ and $\gamma_\ell$ project entirely to its left. The right side
contains nine faces, and can be taken bounded by placing the point
at infinity in the left side of the projection sphere. Place the
rim at height zero and let the right-side planar disk have height
zero. The certificate assigns heights to every visit of $m$ incident
with a right-side edge. These heights have the required signs at
each rim visit and satisfy the strict crossing inequality at the
one interior crossing, 21. Linearly interpolate on each right-side
edge. The remaining crossing heights can be chosen to realize the
left-side diagram, and the heights extend along its edges.
Smooth away from the four transverse zero crossings. The rim
orientation induces the downward normal on the right disk.

| Oriented terminal edge | Fraction from departure | Hit sign | Lift of $m$ at rim sheet zero |
| --- | ---: | ---: | ---: |
| `120.2 → 77.1` | $1/2$ | $-1$ | $0$ |
| `78.1 → 60.2` | $1/2$ | $+1$ | $1$ |
| `75.1 → 74.2` | $1/2$ | $+1$ | $0$ |
| `22.2 → 2.1` | $1/2$ | $-1$ | $-1$ |

Here sheet zero is based just after raw undercrossing 2 for $R$
and just after 123 for $m$, with an advance of one for positive
$a$. The lift of $m$ at the hit is minus the accumulated $a$ level
of the marked strand. The two nonzero lifted linking coefficients
fix the common phase in the physical chart, as in E99. The
right-side graph realizes the signed $1,2,1$ lift allocation and
the inverse movie gives a disk on the original four-component
embedding. The disk has no specified material positions on the
undeleted six-component level. The physical seam supports and
intersection constraints on $U_0,\gamma_u$ require the full
comparison.

Run `python3 -B e103_lower_cover.py | cmp - e103_lower_cover.json`
from the numerics directory. The replay uses the standard library.
[Replay](../numerics/e103_lower_cover.py) ·
[Exact supports and heights](../numerics/e103_lower_cover.json)
