# E121 · Independent replay of the old-dot site adjustment

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline `726be8d`. The bounded dispatch requested
`gpt-6.2-sol`/ultra. Actual serving model and effort are unavailable.
Use the original oriented signed #75 postband three-sphere and the
printed directions of its cores. Orient the disk by $R=U_2$.
[Original receipt, SHA-256 `ae12a8c785b4bf6c`](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[E120 adjustment](../notes/E120_POSITIONED_DISK.md) ·
[One-upper adjustment](../notes/E120_ONE_UPPER_SITES.md)

The two relocated disks have the stated positions on the fixed
original chart. The endpoint of each disk isotopy clears both
closed rails and small neighborhoods of the junctions. The
nine-hit isotopy crosses both old-dot junctions. The one-upper
isotopy crosses the high junction of foot 2. The thin-support
construction retains intersections with the interior of the
fixed full band.

## Directed edge and sign check

I read the raw printed $U_0$ visit cycle and formed each directed
edge from the opposite of the departing visit to the next incoming
visit. Starting at outgoing dart `27.1` gives 46 edges, with the
11 original $U_0$ rail edges first. The foot-1 point is at $x=1/2$.
The source foot-2 junction edge has opposite direction to the
printed rail. Its midpoint is $x=21/2$ in the printed direction.
Thus the closed rail is precisely $[1/2,21/2]$.

The E116 final heights on `136.1→139.0` are $(2,-2)$, giving
the negative rail hit at fraction $1/2$ and $x=15/2$. On
`139.2→138.1` the heights are $(-2,1)$, giving the positive
hit at fraction $2/3$ and $x=26/3$. These are unchanged
original rail edges. The original disk-1 site at $2/3$ on
`29.2→35.0` is $x=122/3$, equivalent to $-16/3$ in the
negative track's window. Disk-4 at $1/3$ on `15.2→33.0`
is $x=64/3$. Both target points belong to the complementary
material arc, in the order $4^+,1^-$ in the printed direction.
The other seven punctures of the nine-hit disk remain at their
E116 positions, with the same signs.
[E116 witness, SHA-256 `e0e32e47fb49a8ac`](../numerics/e116_full_disk/witness.json) ·
[Independent nine-hit replay](E117_FULL_REPLAY.md)

From the inverse sites already checked in E119, the one-upper
case has four ordered $U_0$ coordinates $121/12,211/6,215/6,87/2$.
They carry signs $+,+,-,-$ and sheets $0,-1,-1,0$, respectively.
Moving the first to $64/3$ and the last to $122/3$ preserves
cyclic order and leaves the middle pair fixed. In both cases
the axis underpass advances are at $x=25,40$ and lie outside
the tracks. More intrinsically, lifting the isotopy from the
identity fixes the rim lift and preserves each connected
preimage of the $U_0$ tube, since $U_0$ has winding zero about
$U_1$. The negative upper point at the original $7^-$ lies
outside that tube, as do all the trefoil punctures.
[E119 inverse sites](E119_ONE_UPPER_REPLAY.md)

| Case and sign | Fixed ends of window | Slopes from left to right | Original junction crossed |
| --- | --- | --- | --- |
| E116 negative | $-11/2,31/4$ | $1/78,157/3$ | Foot 1 at time $6/11$ |
| E116 positive | $17/2,43/2$ | $77,1/77$ | Foot 2 at time $11/76$ |
| E119 positive on zero | $10,43/2$ | $136,2/137$ | Foot 2 at time $1/27$ |
| E119 negative on zero | $81/2,44$ | $1/18,20/3$ | None |

I recomputed each slope as its prescribed output increment
divided by its input increment, and each junction time by
linear interpolation along the hit track. In each case the
two windows are disjoint modulo 46 and contain only their
designated source hits. The two fixed middle E119 points
lie outside both windows. The least input interval length
or output increment in the table's four piecewise-linear
maps is $1/12$. Thus the integral of the two endpoint cutoffs
in any piece, bounded by $1/250$, is smaller than both.
The proposed derivative is positive and smoothly agrees with
one at every joining knot. It keeps all prescribed input
and output values. The archived E120 replay also reproduces its
receipt byte for byte.
[E120 replay](../numerics/e120_positioned_disk.py) ·
[Archived receipt](../numerics/e120_positioned_disk.json)

## What is fixed during the construction

The oriented normal bundle of the circle is trivial, so a
product normal tube exists. It can be chosen disjoint from
the five other cores. At each fixed normal coordinate $z$,
the map $x\mapsto x+t\rho(|z|^2)(h(x)-x)$ has positive
derivative and a lift of degree one. Its inverse at the same
$z$ is smooth, and the cutoff is zero near the boundary.
It therefore defines an ambient isotopy. On the core it
preserves orientation, and on the other five cores it is
the identity. Moving only the disk gives exactly the images
of the old transverse hits, including their signs. An
orientation-preserving circle map can provide the same
geometric placement for other four-point targets in the same
oriented cyclic order.

The original marked chart remains the reference. A mark
on $U_0$ may move under this ambient map. In particular the
new disk-1 and disk-4 intersections are checked against the
original marks, since the target is the original circle as a
set equipped with its original coordinate. A thin tube also
fixes neighborhoods of both seam centers, which lie off the
core. The endpoint
clearances allow small open neighborhoods of the compact
rails and junctions. The exact junction times already exclude
a relocating isotopy that fixes the corresponding junctions
pointwise, since pointwise fixation preserves incidence with
each fixed point.

At an original rail hit the disk is transverse to the rail
on the smooth edge of the band. The restriction to the band
of a local defining function for the disk has nonzero
derivative in the rail direction. The implicit function
theorem gives a curve of intersection extending into the
interior of the band. Choose a point on each such curve before
choosing the normal-tube radius. The points have positive
distance from the compact core and stay fixed by a sufficiently
thin tube isotopy. This proves the continued interior incidence
for the constructed thin relocation, two local witnesses in
E116 and one in E119. A disk isotopy removing them while
respecting a prescribed full seam neighborhood would require
a separate relative argument.
