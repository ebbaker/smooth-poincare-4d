# All-over lower surgery on the signed #75 chart

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex at baseline **8b71c689c1c9**. SSR-E03cb is a bounded E packet
dispatched to gpt-6.2-sol/ultra. Exact serving telemetry unavailable. The
input is the selected 109-crossing diagram in the oriented smooth regular
three-sphere after all 17 saved interstage moves. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_LOWER_STRIP_20261130.md) ·
[Signed input and inverse](../row1_move17_signed/preparation.json) ·
[Signed #75 gluing](../row1_75/README.md)

The two rails and the positive half-twist give a 124-crossing diagram.
The local pre-twist belt adds four crossings. After spectator deletion,
the surgery agrees on all 44 signed darts with the literal archived
surgery. The belt agrees on all 60 signed darts of the decorated
reference after transport through the twist. The separate [access construction](../../../notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md) places the strip and belt against the same carried disk with boundary $U_2$. [Reproducible receipt](receipt.json)

## Strip and signed rails

Use the seven edges in the [lower-band face inventory](../row1_move17_band_slots/).
The eight cells are distinct. In each cell take an embedded arc between
its prescribed ports and the two boundary sides of a thin planar
neighborhood. In the first and last cells use the full two foot intervals
and smooth the corners keeping the seam junctions as marked points.
The seven traversed spectator edges have no protected points. Place the
strip over each edge at both intersections and keep the old strands
fixed. A height function can equal a sufficiently large value on the
compact core away from the feet and interpolate to the feet in the first
and last cells. The strip meets no old link away from the feet. This is
the diagrammatic band convention of [Dunfield–Gong, §2.2 and Figure 7](https://arxiv.org/pdf/2512.21825v1#page=16).

In the directed order foot 1 to foot 2, the right rail comes from the
upper coordinate of foot 1 and the left rail comes from its lower
coordinate. Here lower and upper coordinate mean the numerically smaller
and larger parameter values measured from the printed raw dart. Each
spectator departure dart reads its source face on the left. Along each
raw cut edge the right rail has the first crossing at $1/3$, and the
left rail has the second at $2/3$. At each inserted crossing the
spectator runs through slots 0 and 2, and the rail runs from slot 3
to slot 1 toward foot 2. The inherited printed orientations give the
following signs.

| Raw cut edge | Spectator | Right, left crossing signs |
| --- | --- | --- |
| 102.1→79.2 | $m$ | $-,+$ |
| 101.1→80.0 | $m$ | $+,-$ |
| 103.0→83.2 | $\gamma_u$ | $+,-$ |
| 106.1→84.0 | $\gamma_u$ | $-,+$ |
| 108.1→81.2 | $m$ | $-,+$ |
| 107.1→82.0 | $m$ | $+,-$ |
| 112.1→28.1 | $m$ | $-,+$ |

The twist lies in the last open cell, with $U_0$ over in slots
3→1 and $U_1$ under in slots 0→2 along the geometric route.
The oriented twist crossing has sign $-1$ because the boundary rails
have opposite directions. The raw diagram retains the terminal printed
directions on the old material. Changing the three cap orientations to
the seed-induced ones reverses the sign at each new mixed rail–spectator
crossing and leaves the half-twist crossing sign unchanged.

| Output cycle | Rail feet in the raw foot coordinates | Retained open arc in the raw printed orientation | Cap slot and its archived closure step |
| --- | --- | --- | --- |
| $U_0$ | Foot 1 lower to foot 2 upper | Foot 2 to foot 1, $4^+,1^-$ | 0, step 9 |
| $U_1$ | Foot 1 upper to foot 2 lower | Foot 1 to foot 2, $2^-,3^+$ | 1, step 5 |
| $U_2$ | | Entire $I_1$ | 2, step 8 |

Foot 1 is the whole $[5/12,7/12]$ on $27.1\to19.0$.
Foot 2 is the whole $[7/18,1/2]$ on $36.2\to70.3$.
Both intervals become seams of the attached strip, with junctions at
their endpoints. $L_-$ is still the upper junction of foot 2, on
$U_0$. The two centers remain as seam material for inverse surgery.
In the forgetful foot coordinates the first map is the identity and
the second is $t\mapsto (3/2)t-1/6$ on the attached interval.
The inverse recovers all 436 old darts, signed arrows, 21 named sites,
two coincident pairs and both entire foot intervals. The receipt gives
each rail as a sequence of actual directed edges and gives the raw and
normalized signed planar diagrams.

## Belt station, orientation and framing

For the lower outward saddle use a disk transverse to the two long
band sides and its parallel disk for the local zero-framing. The lower
saddle in the archived replay uses this convention at
$10.1\to0.1,\ 10.2\to2.0$, the **foot-2** side of twist 10.
The trial's section lies on the **foot-1** side of twist 137 when read
along foot 1 to foot 2. The two sides of the twist are the first
failure of the anticipated untwisted-only comparison.
[Archived saddle disk](../row1_belts/README.md) ·
[Nash–Stipsicz, Lemma 2.1 and Figure 2](https://arxiv.org/pdf/1103.5571#page=3)

Both stations are contained in one ball in the last cell, whose
projection misses the old strands. Use positively oriented local
coordinates $(s,Y,Z)$, with $s$ increasing toward foot 2, $Y$
to the left and $Z$ upward. Use the following product coordinates
on the straightened core and its normal disks.

$$
 F(s,y,z)=\bigl(s,\ y\cos\theta(s)-z\sin\theta(s),\
                    y\sin\theta(s)+z\cos\theta(s)\bigr).
$$

Take $\theta$ to increase smoothly from $0$ to $\pi$ with
constant end collars. The rails are $F(s,1,0)$ for $U_0$
and $F(s,-1,0)$ for $U_1$. At the twist crossing the former
is above the latter. Scale the cross-section so the following
ellipses lie in the ball. For a small positive $\epsilon$ use

$$
 E_a=\{F(a-\epsilon z,y,z): y^2/4+z^2/\delta^2\le 1\}.
$$

The slide moves $a$ from the constant-$0$ collar to the
constant-$\pi$ collar. Each $E_a$ meets the two rails at
$y=\pm1,\ z=0,\ s=a$. Its rim misses the strip because on
$z=0$ the rim has $y=\pm2$. The parallel section $E_{a+\eta}$
is disjoint from $E_a$ for fixed sufficiently small $\eta>0$,
since $F$ is one-to-one and the equality of the three arguments
would imply $\eta=0$. This transports the rim and its actual
disk framing in the complement of the rails. The orientation
$-dy\wedge dz$ of the parameter ellipse gives signed intersections
$(-1,+1,0)$ in the raw printed cap orientations, or
$(+1,-1,0)$ in the seed-induced cap orientations. At the two
ends its projected rim is respectively clockwise and counterclockwise,
as one sees from $(s,Y)=(a-\epsilon z,\pm y)$.
The latter end is the archived signed ellipse. Each rail meets its
rim twice in projection in the choice of generic end chart, one over
and one under. In space the rim is disjoint from both.

This transport crosses the positive half-twist by rotating the
transverse sections, keeping the rest of the band and both spectators
fixed. Exact spectator deletion checks the pre-twist diagram with the
belt erased and the post-transport diagram with the belt included.
Every retained dart matches its twin, cyclic slot, over/under type and
arrow. The three cap multipliers are $(-1,-1,-1)$ and the belt
multiplier is $+1$ in the signed comparison. [Literal lower surgery](../row1_movie/stage_2.json) ·
[Signed dart-by-dart comparison](receipt.json)

The presentations carry $m(+3),\gamma_u(0),\gamma_\ell(0)$, the signed
#75 gluing, and the closing 4-handle at handle counts $(1,3,3,0,1)$.
The four inherited punctures across the two open arcs and the
intersections of the local belt disk with the rails are checked.
The [separate access replay](../row1_lower_access_check/) certifies zero additional rail or belt intersections for one common extension.

## Reproduction

Python 3.10.0, standard library only. The driver checks its frozen input
hashes, replays the selected 34-operation endpoint, makes both rail
subdivisions at each of the seven edges, installs the twist and ellipse,
and checks the inverse and spectator erasures.

~~~sh
python3 -B replay.py | cmp - receipt.json
~~~
