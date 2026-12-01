# E120 · Positioning the two old-dot hits on the nine-hit disk

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
baseline `726be8d`. Bounded E120, requested `gpt-6.2-sol`/ultra.
Actual serving model and effort are unavailable. Work on the original
signed #75 postband level in the oriented smooth three-sphere. Use the
printed orientations and orient the disk by $R=U_2$.
[Signed chart](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[Full input disk](E116_FULL_DISK.md)

There is a smooth disk on the original full link with geometric counts
$(2,0,4,3,0)$ whose two old-dot hits are exactly the original $4^+,1^-$
at their printed parameters. Its interior clears both closed rail arcs.
The upper saddle still meets this disk at three points. The relocation
passes through a junction at each foot. A sufficiently thin version
of the construction retains interior intersections with the original
band.

## The two tracks on the oriented old dot

Use a coordinate $x$ modulo $46$ on the directed $U_0$ circle. Set
$x=0$ at outgoing dart `27.1` and give each directed raw edge one
unit of coordinate, using its material fraction within that unit.
This is a normalized chart parameter, independent of a metric.
Choose a smooth positively oriented parametrization of the physical
circle that agrees at all listed vertices and rational sites. For the
E116 height realization choose interpolation affine near each zero.
The listed E116 heights give initial positions $p_-=15/2$ and
$p_+=26/3$. Both hit fractions remain valid after pulling back E116,
as the two reversible moves preserve those old rail edges.
[Exact E116 terminal heights](../numerics/e116_full_disk/witness.json)

| Hit | Source edge and fraction | Target edge and fraction | Source to target in the lifted coordinate |
| --- | --- | --- | --- |
| Negative | `136.1→139.0`, $1/2$ | `29.2→35.0`, $2/3$ at $1^-$ | $15/2\to -16/3\equiv122/3$ |
| Positive | `139.2→138.1`, $2/3$ | `15.2→33.0`, $1/3$ at $4^+$ | $26/3\to64/3$ |

The whole actual $U_0$ rail, including its two junctions, is the
closed arc $[1/2,21/2]$. The initial negative point moves backward
through the low join of foot 1 on `27.1→124.3`. The initial positive
point moves forward through the high join of foot 2 on
`137.1→70.3`, the latter given with reversed direction in the
source junction record. Both endpoints lie in the old-material
arc complementary to the rail. The target order there is $4^+,1^-$
in the printed orientation.

Define an increasing lift of a circle homeomorphism by these PL
knots and extend by the identity elsewhere, periodically with
$h(x+46)=h(x)+46$.

| Support interval | Input knots | Output knots | Slopes |
| --- | --- | --- | --- |
| $[-11/2,31/4]$ | $-11/2, 15/2, 31/4$ | $-11/2, -16/3, 31/4$ | $1/78, 157/3$ |
| $[17/2,43/2]$ | $17/2, 26/3, 43/2$ | $17/2, 64/3, 43/2$ | $77, 1/77$ |

The windows are disjoint modulo 46, and $L_+$ at $43/2$ is fixed.
For an explicit smooth version, put collars of width $1/500$
inside the two ends of every knot interval $[u,v]$. Choose a smooth
function $\eta$ equal to one near those ends, supported in the two
collars, and taking values in $[0,1]$. For the assigned output
increment $d>0$, prescribe the derivative
\[
\eta+(1-\eta)\frac{d-\int_u^v\eta(x)\,dx}
                       {v-u-\int_u^v\eta(x)\,dx}.
\]
It is positive, equals one near the joins, and integrates to $d$.
Integration from each left knot gives a smooth increasing lift
with the exact prescribed knot values and the same support windows.

## Tube isotopy and the fixed chart

Choose a smooth normal tube $(x,z)\in(\mathbb R/46)\times D^2$
of the actual $U_0$, disjoint from $R,U_1,m,\gamma_u,\gamma_\ell$.
The centers of the two seams are off the core. Choose the tube
radius to leave a small neighborhood of each center fixed. Let $\rho$
be a smooth radial cutoff with $0\le\rho\le1$, equal to one near
the core and zero in the boundary collar. Define
\[
H_t(x,z)=\bigl(x+t\rho(|z|^2)(h(x)-x),z\bigr).
\]
Extend this map by the identity outside the tube. Each fiber
circle map has derivative $(1-t\rho)+t\rho h'>0$. The inverse
keeps $z$ fixed and uses the inverse of that increasing map at
each radius. This is a smooth ambient isotopy, preserving the
oriented core as a set. Apply it to the disk alone, as
$D_t=H_t(D_{116})$, with all material labels still on the original
chart. Thus in checking the endpoint we use the original marks,
rather than their images under $H_t$. The map acts on the $U_0$
core by the stated reparametrization, and its restriction to each
other component is the identity.

At the core the tracks are straight in $x$ from each source to
its selected target. The negative track reaches the foot-1 join
at $t=6/11$ and the positive one reaches the foot-2 join at
$t=11/76$. Their portions in the rail cross no other attachment
endpoint. The positive track passes the projected belt crossing
138 and half-twist crossing 137 along the actual $U_0$ strand.
The tube remains disjoint from the actual belt and $U_1$ there.
The negative track changes its edge coordinate across the chosen
origin without a discontinuity on the circle. The replay lists
every directed edge index encountered.

Since $H_t$ maps $U_0$ diffeomorphically to itself, the intersections
are precisely the images of the old two points and remain
transverse with the original signs. The lifted isotopy fixes the
chosen rim lift and stays in the complement of $U_1$. Each
preimage tube is preserved separately because $U_0$ has winding
zero about $U_1$. Both old-dot hits remain on lift zero in the
E116 high basing, and the signed advances at `7.0` and `29.0`
are outside both tracks. The tube misses each other component,
so each remaining hit is fixed as a point, with its sign and
lift. The $m,\gamma_u$ hit edges below are present in the original
and redrawn diagrams. In the E116 flattened chart all $U_1$
heights are negative, making the high basing at $R_0$ consistent
over the left disk.

| Fixed curve | Directed material edge | Fraction | Sign | Sheet at $R_0$ |
| --- | --- | --- | --- | --- |
| $m$ | `133.0→107.1` | $2/3$ | $+$ | $0$ |
| $m$ | `102.1→123.0` | $1/3$ | $-$ | $-1$ |
| $m$ | `112.1→135.0` | $1/3$ | $-$ | $0$ |
| $m$ | `135.2→136.0` | $2/3$ | $+$ | $1$ |
| $\gamma_u$ | `106.1→129.0` | $1/3$ | $-$ | $-1$ |
| $\gamma_u$ | `67.2→40.3` | $2/3$ | $+$ | $-1$ |
| $\gamma_u$ | `42.3→41.0` | $1/2$ | $-$ | $0$ |

The last point is the untouched original $7^-$. The trefoil
occupies lifts $-1,0,1$ with counts $1,2,1$. The upper saddle
has its extra pair on lift $-1$ and the signed negative point
on lift zero. The old-dot marks and junctions retain their
original definitions. The disk's nine punctures have signed
totals $(0,0,0,-1,0)$ in the order $U_0,U_1,m,\gamma_u,\gamma_\ell$.
[Raw-edge calculation and exact tracks](../numerics/e120_positioned_disk.json)

## Rail clearance and the full lower strip

At the endpoint both closed rail arcs and all four junctions are
disjoint from the disk. Compactness supplies sufficiently small
open neighborhoods of their union disjoint from it. These
neighborhoods can include arbitrarily short junction germs.
The full attachment seams have specified intervals
$[5/12,7/12]$ on `27.1→19.0` and $[7/18,1/2]$
on `36.2→70.3`, with their inverse seam coordinates from
E101. The window of the isotopy at each old-dot junction
meets any neighborhood of the corresponding full seam.
An ambient map fixing those junctions pointwise would preserve
the disk's incidence with them at every time. In this
construction each junction becomes incident to the disk once.
More generally, when there are always exactly two transverse
old-dot intersections, a hit cannot pass from inside to outside
the rail without crossing one of its two endpoints.
[Full physical seams and rail directions](E101_STATION_DISK.md#original-material-and-sheet-audit)

There is also a distinction at the endpoint for the fixed entire
band. At each E116 rail hit let $s$ be the local signed rail
parameter and $v\ge0$ the inward parameter of the lower band.
Locally express the disk as the zero set of a smooth function
$f$. Its transversality to the rail gives
$\partial_s(f|_{B})(p,0)\ne0$, so the zero set of $f|_{B}$ has
an arc extending into the band interior. Choose one point in
the interior of each such arc before choosing the tube radius.
Both points have positive distance from the compact $U_0$ core.
Choose the radius small enough that those points lie outside
the whole tube. They remain on $D_t$ for all $t$, including
the endpoint. Thus this sufficiently thin relocation clears
the rails and small junction collars while retaining an interior
intersection point from each of the two local arcs. It cannot be an ambient
isotopy preserving the original band and $U_0$ setwise, since
such maps would send the two initial intersections in the
band boundary rail to points of that same band. Carrying the
disk away from the full band and its prescribed collars would
require an additional relative construction.

Run `python3 -B e120_positioned_disk.py | cmp - e120_positioned_disk.json`
from the numerics directory. The replay uses the standard library.
[Replay](../numerics/e120_positioned_disk.py)
