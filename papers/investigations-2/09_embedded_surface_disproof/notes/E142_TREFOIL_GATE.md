# E142 · The two signed trefoil-gate slides

1 December 2026, for Edward B. Baker III with OpenAI Codex. Baseline
`131bcb3f06e1`. The frozen request specifies `gpt-6.2-sol` at ultra.
Actual serving telemetry is unavailable. The inputs are the oriented
smooth regular three-sphere of positive #75, its printed row-1 arrows
and original disk and gluing, with the inherited ordinary-precision
identification. The E139 full signed slide is pinned at SHA-256
`a0abb3425b4fa77eac47984c4b8237ccca4784e2bec238562eb0fe39fa82055f`.
[Frozen request](../research-progress/handoffs/REQUEST_E142_TREFOIL_GATE_20261201.md) ·
[E139 chart and signed reconstruction](../reviews/E139_SURVIVOR_REPLAY.md)

Both signs have an embedded joining band whose two rails cross a
stationary interval of the original trefoil. All four new crossings
have two distinct visits on the same oriented slid knot. Each full
chart has 136 crossings and 138 faces. The slide and stationary
companions have framings \(+3,0,0\). The slide has dot incidences
\((0,+1,0)\).

## Access and strip

In the raw chart use the face
\[
(51.1,70.3,137.0,140.2,141.0,135.0,112.0,116.1,87.1).
\]
The feet are the midpoints of `51.1→70.0` and `140.2→141.1`, with
the latter transferred to the same lower zero parallel as in E139.
The axis is the oriented original trefoil edge `112.1→135.0`. The
face uses its incoming dart `135.0` and follows the gate collar
in the direction opposite the printed axis. In boundary order
starting at the first foot one meets the second foot, then the two
access slots in decreasing axis coordinate. Disjoint interior
tracks join the first foot to the earlier axis slot and the second
foot to the later slot. Take a narrow planar strip along those
tracks and round the joins away from the feet. In E139 the open
access face incident to the forward rail and the axis is
\[
(51.1,144.0,135.0,112.0,116.1,87.1).
\]
The short transfer edge of the forward rail is `51.1→144.1`.
The oppositely oriented return travels on `143.2→70.0`. Both old
SSR rails and the sides of the stationary lower curve stay outside
the cut intervals.

Orient \(x\) along the printed axis and take \(y>0\) into the access
face, with \(z>0\) above the projection. Flatten a small regular gate
neighborhood to the \(x\)-axis, separated from every other projected
strand and all endpoint germs. Use the subinterval from \(1/3\) to
\(2/3\) measured along the marked edge and its oriented affine
parameter \(u\in[0,1]\). Take the strip
\[
 (x(u),r\cos\theta(u)+v,r\sin\theta(u)),\qquad
 |v|\le\varepsilon,\qquad \varepsilon=r\sin(\pi/60),
\]
where \(x\) is strictly increasing and \(\theta(u)=\pm2\pi\phi(u)\).
Choose a smooth nondecreasing \(\phi\) equal to \(u\) on \([1/8,7/8]\),
constant 0 near 0 and constant 1 near 1. For sufficiently small
\(r>0\) this fits in the regular neighborhood. The strip avoids the
axis because \(\varepsilon<r\). Its projected rails are embedded
via strict monotonicity in \(x\), and its two crossings of the
projected axis have opposite height signs. The constant widths and
end heights extend across the disjoint access tracks as a planar
collar. The strip is embedded and its width vector is transverse.

The forward rail uses \(v=-\varepsilon\) and increasing \(x\).
Its outside face lies on the axis side near the end of the planar
approach. The returning rail uses \(v=+\varepsilon\) and decreasing
\(x\). The four rail roots in the two footprints are
\(u=1/4\pm1/120,\ 3/4\pm1/120\), giving positions
\(149/360,151/360,209/360,211/360\) along the uncut axis. The axis
and both rails retain their endpoint germs. With \(\theta\)
decreasing, the forward rail underpass is positive in the E140
sign convention. Increasing \(\theta\) gives the negative turn.
[Sign control](E140_SIGNED_GATE_TURNS.md) ·
[Independent reading of the sign convention](../reviews/E141_TURN_REPLAY.md)

## Rotation and inverse

The rail from the trefoil to the lower parallel meets \(146,149\)
in that order. The return meets \(148,147\). The axis is inserted
after `112.3`, the forward rail after `51.3` and the return rail
after `143.0`. Each row gives incoming slots in printed order.

| Signed turn | Axis visits | Forward rail visits | Return rail visits | Signs in axis order |
| --- | --- | --- | --- | --- |
| \(-1\) | `146.0 147.0 148.1 149.1` | `146.1 149.0` | `148.2 147.3` | \(-,+,+,-\) |
| \(+1\) | `146.1 147.1 148.0 149.0` | `146.2 149.3` | `148.1 147.0` | \(+,-,-,+\) |

At the first footprint the forward rail enters from the access
side, giving adjacent slot \(+1\) from the incoming axis slot.
At the second footprint it enters from the other side, giving
slot \(-1\). The return reverses those directions. The replay
checks every dart, pairing, signed crossing, edge outside the
three prescribed insertion edges, connectedness and face count.
The entire linking matrix is unchanged. The four new self-crossing
signs sum to zero. The constant-width strip introduces no framing
twist. Applying the slide rule to the embedded strip and oriented
zero parallel gives \(3+0+2\operatorname{lk}(m,\gamma_\ell)=3\).
The stationary framed companions and the three dots preserve
their words and signs.
[Kirby, Operation 2](../../../../references/README.md#kirbys-signed-handle-slide)

Removing the new visits from all three intervals recovers the
E139 rotation as a chart comparison. For the inverse slide use
the same signed strip with the stationary lower attachment kept.
Close the two cut trefoil germs on `51.1→70.0` and close the
auxiliary parallel at `143.2→144.1`. Removing the detached
parallel erases its copied crossings \(142,143,144,145\).
The replay recovers the literal 128-crossing raw chart with
all three dots and both stationary framed companions. This
verifies the band move and its inverse on the original link.
[Replay script](../numerics/e142_trefoil_gate.py) ·
[Full signed rotations](../numerics/e142_trefoil_gate.json) ·
[Raw input](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)
