# Independent signed lower-strip and belt comparison

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on `8b71c689c1c9`. The E dispatch specified
gpt-6.2-sol/ultra. Exact serving telemetry is unavailable. The computation
uses the oriented smooth regular three-sphere of the fixed signed #75
gluing after move 17. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_LOWER_STRIP_20261130.md) ·
[Independent replay](replay.py) · [Exact receipt and input hashes](receipt.json)

## Feet and cap identities

The raw 436-dart chart supplies the seven spectator cuts. Around each
crossing, slots increase counterclockwise and the odd slots are the
overpass. An oriented face boundary follows the face darts in the
mate-to-dart direction. With the core going from foot 1 to foot 2,
its left rail before the twist thus starts at the lower endpoint of
foot 1. The right rail starts at the upper endpoint. Foot 2's receiving
face is on the mate side. The positive half-turn exchanges the two
rail positions at the far foot. Coordinates increase from the given
raw foot darts toward their mates. [Terminal chart and marks](../row1_move17_signed/preparation.json) ·
[Diagrammatic band convention, Dunfield–Gong §2.2 and Figure 7](https://arxiv.org/pdf/2512.21825v1#page=16)

| Cap slot | Rail in the raw arrow orientation | Inherited punctures along its complementary old arc |
| --- | --- | --- |
| `U0` | Foot 1 lower to foot 2 upper | $(4^+,1^-)$ |
| `U1` | Foot 2 lower to foot 1 upper | $(2^-,3^+)$ |
| `U2` | Continuation of $I_1$ | The boundary of the carried disk |

The rails cross all seven spectators as overpasses. The crossing order
on each directed spectator cut is `U1` then `U0`. The raw crossing
sign pairs at cuts 1–7 are $(-,+),(+,-),(+,-),(-,+),(-,+),(+,-),(-,+)$.
The old crossing signs and spectator arrows are preserved. The positive
geometric half-twist has oriented crossing sign $-1$ in this
surgery. Erasing the spectators removes all fourteen added mixed crossings
and leaves the literal 11-crossing stage-2 diagram. The signed map to
stored stage 1 has arrow multipliers $(+1,-1)$; the subsequent
comparison from the raw daughter arrows to the three seed-induced
stage-2 cap arrows has multipliers $(-1,-1,-1)$. All 44 retained darts
match. The saved closure steps 5, 8 and 9 fix the names
`U1,U2,U0`. [Literal source and arrows](../row1_movie/stage_1.json) ·
[Stage-2 closures](../row1_movie/stage_2.json)

The two full foot intervals stay in the inverse-surgery record. Their
centers lie in the removed interiors. The upper endpoint of foot 2
is the named `Lminus` join on `U0`, and its old surviving tail is
distinguished within the joined edge. Every other named point retains
its edge and fraction, including the `Rminus` and puncture 2
coincidence. The reconstructed inverse surgery restores all 436
original darts. The puncture signs in the table use the original
carried disk orientation and raw curve arrows. They count intersections
on the old complementary arcs. [Material transport](../row1_cap2_upper_disk/transport/) ·
[Exact marks and oriented daughter cycles](receipt.json)

## Framed belt and the two stations

The requested station is on the foot-1 side of the twist when the
core is read foot 1 to foot 2. The stored belt meets the foot-2 side
at the darts `10.1→0.1` and `10.2→2.0` of literal stage 2.
The independently inserted oriented belt on that side reproduces
all 60 darts of the stored diagram with the belt after spectator
deletion. On either side, the belt has four mixed crossings, no
self-crossings, and a disk with one intersection with each rail.
The local signed counts in $(U_0,U_1,U_2,m,\gamma_u)$ are
$(-1,+1,0,0,0)$ with the raw arrows and $(+1,-1,0,0,0)$ with
seed-induced cap arrows. The positive trefoil coefficient and the
zero coefficient of the upper saddle are inherited. [Literal belt and framing](../row1_belts/receipt.json) ·
[Nash–Stipsicz §2, proof of Lemma 2.1 and Figure 2](https://arxiv.org/pdf/1103.5571#page=3)

In a tube contained in the last open cell, straighten the core toward
foot 2 to the $x$-axis and write the two rails as
$$
(x,\ \pm w\cos\theta(x),\ \pm w\sin\theta(x)).
$$
Here $w>0$, and the twist angle increases smoothly from $0$ to
$\pi$ and is constant near the two stations. Take the disks
$$
E_s=\{x=s+\epsilon z,\quad y^2/a^2+z^2/b^2\le1\}.
$$
Choose the two semiaxes $a,b>w$ and $\epsilon>0$ small enough
that $\epsilon w\sup|\theta'|<1$. Choose the tube and end margins
to contain this family. On the two rails the function
$x\mp\epsilon w\sin\theta(x)$ is strictly increasing, so each disk
meets each rail exactly once in the interior. Orient each ellipse
by the ordered basis $(\epsilon,0,1),(0,1,0)$. Its projection has
counterclockwise boundary and its compatible normal has negative
$x$-component.
This gives the stored belt orientation and the same intersection
signs at the two stations. The circles and parallel disk framings
vary smoothly with $s$. A second rim at nearby $s$ supplies the
zero push-off using disjoint disks. The support lies away from
the other projected strands, and an ambient extension gives a
local isotopy of the framed circles in the rail complement. This
comparison traverses the half-twist. A slide confined to a single
untwisted interval cannot identify the stations in the frozen
foot-1-to-foot-2 order. [Independent station charts](receipt.json)

## Comparison with SSR-E03cb

The producer's pre-twist projection uses negative tilt, which gives
clockwise projected boundary. At the fixed pre-twist station one
can vary the tilt from positive to negative through the vertical
ellipse. The circles remain disjoint from the two rails, the
transverse normal retains its negative $x$-component, and the
parallel disk framing follows continuously. Vertical projection
at zero tilt is the sole nongeneric parameter. At negative tilt the
independently constructed pre-twist chart matches all 512 of the
producer's signed darts. Only the names of the four new belt
crossings differ, because the producer views them from the twist
toward foot 1. The comparison also checks all 21 named sites,
including both seam centers and the `Lminus` seam endpoint.
[Producer receipt](../row1_lower_strip/receipt.json)

## Scope and reproduction

The check uses the signed 109-crossing endpoint as input and constructs
only the frozen 124-crossing surgery and the two 128-crossing
belt-decorated charts. No claims about the new rails or belt against
the carried disk follow from the projection crossing orders or
from the local belt disk. The [separate disk replay](../row1_lower_access_check/) verifies clearance of the two complete end collars and the higher portion of the strip for one common extension. The seven transported disk
punctures furnish only the old-arc part of that comparison.

From this directory, run `python3 -B replay.py | cmp - receipt.json`
to reproduce the independent result and
`python3 -B replay.py --compare-producer ../row1_lower_strip/receipt.json`
to check the comparison. The script uses Python's standard library
and reads the literal source charts independently of the producer.
