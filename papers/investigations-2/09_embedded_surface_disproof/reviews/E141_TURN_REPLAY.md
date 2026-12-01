# E141 · Independent audit of both signed gate turns

1 December 2026. Prepared for Edward B. Baker III with OpenAI
Codex on baseline `726be8d`. Requested bounded `gpt-6.2-sol`/ultra.
Actual serving model and effort are unavailable. Work in the oriented
smooth regular three-sphere of the signed #75 postband level, with
the original printed arrows and inherited ordinary-precision gluing
qualification. This audit starts from the full E139 lower slide.
[Full input](../numerics/e139_survivor_replay.json) ·
[Two turns and frozen receipt](../notes/E140_SIGNED_GATE_TURNS.md)

Both signed turns keep the filled $U_1$ longitude in the
E137 transposition conjugacy type and the slide meridian in the
four-cycle type. The two added rails are on the same positive
arc of the slide knot after filling. This applies to finitely
many such turns placed in order in the same gate with no new
crossings of the slide knot after filling the dotted tubes.

## Gate geometry and signs

Use the face in E137 with feet $51.1,140.2$ and the regular
oriented edge `112.0→116.2` of $U_1$. In the clockwise face
walk its dart `112.0` is outgoing in the printed direction,
so we may take $U_1=(x,0,0)$ with $x$ increasing along $U_1$
and the nominated face on the $y>0$ side. The face cyclic
order is the trefoil foot, the lower foot, then the first and
second gate approach slots in increasing $x$. Disjoint interior
approaches join the trefoil foot to the second slot and the
lower foot to the first. Thus within the gate the parameter
with increasing $x$ runs toward the trefoil foot.

In a sufficiently small regular gate ball the inserted strip
has core $(x,r\cos\theta(x),r\sin\theta(x))$, with $\theta$
constant near the ends and making one signed full turn in
the middle. Treat $v$ as the strip width coordinate and
add $v$ to the second coordinate, with $|v|\le\varepsilon\ll r$.
This has embedded projection as a strip in the local ball
because the first coordinate is strictly increasing. The two
rails have common vertical order at each footprint over
$y=0$. At one footprint their heights are positive, at the
other negative. The regular ball and the thin approaches
miss all other projected strands. The orientation of the
original untwisted band places the $m$-to-lower rail at
$v=-\varepsilon$ traveling in decreasing $x$, and the
return rail at $v=+\varepsilon$ traveling in increasing $x$.
The dot and its printed orientation are held fixed. The
insertions preserve both foot germs and the parallel used
for the framed slide. Reversing the slide uses the same
embedded strip in its respective signed configuration.

I inserted the two arrays independently into the original
132-crossing words and recomputed the edge involutions,
signed rotations and face cycles. Each new chart has
136 crossings and 138 faces. The two conventions for the
turn sign agree after reversing the core parameter. The
E140 sign is the printed sign at the $m$-to-lower rail
where that rail is under $U_1$, which is opposite to the
angle winding in increasing $x$. The signs below are in
the order in which $U_1$ visits the four crossings.

| E140 turn sign | Angle winding along $+x$ | New crossing signs at 146–149 | $U_1$ underpasses and longitude letters |
| --- | ---: | --- | --- |
| $-1$ | $+1$ | $-,+,+,-$ | $146\mapsto -10, 147\mapsto +10$ |
| $+1$ | $-1$ | $+,-,-,+$ | $148\mapsto -10, 149\mapsto +10$ |

The upper footprint has opposite signed crossings because the
orientations of the two rails are opposite and the dot travels
through both in its printed direction. The lower footprint
contributes no signed longitude letters. The stationary framed
curves remain in the full chart. The new letters contribute
zero total signed linkage, preserving incidence $(0,1,0)$.
The band sum of the framed parallels gives the original
slide framing $3+0+2\operatorname{lk}(m,\gamma_\ell)=3$.
[Frozen signed visits and face counts](../numerics/e140_two_turns.json)

## Identifying the two meridians

In the E137 quartet with original raw vertex names, the
$m$-to-lower rail follows the visit `51.3`, whose arc starts
after undercrossing `87.2`. The return rail comes just after
the lower undercrossing `140.0`. The intervening lower
underpasses 138 and 140 have over-arcs on the filled dots,
respectively $x_{139}$ on $U_0$ and $x_{137}$ on $U_1$.
Their Wirtinger relations become $x_{138}=x_{87}$ and
$x_{140}=x_{138}$. In the full E139 chart, `143.0` is
the copied lower undercrossing at the return. The only
surviving knot self-crossings after all the dot fillings
and spectator deletions are 10, 16 and 21. The last such
underpass before traversing the band is 10, which identifies
both rail meridians with the positively oriented $x_{10}$ in
that reduced presentation. An added under-rail pass below
$U_1$ also becomes an equality of successive meridians when
the dot meridian is filled. There is no inversion from the
opposite rail travel in projection. Both meridians are
positive for the same oriented slide knot.

Reading along $U_1$ after its undercrossing `17.0` gives
the independently checked new letter pairs in the table.
Each pair cancels. The original filled longitude freely
reduces to $x_{10}x_{21}^{-1}x_{10}$ for both signed turns.
In the E139 representation this word is a transposition,
and $x_{10}$ is a four-cycle. This recovers the E137
conjugacy obstruction in the full-chart basing. The
punctured-annulus argument then forces at least three hits
of the new slid curve on every transverse $U_1$ disk.

For a finite sequence of the same separated footprints, take
successive intervals in the one regular gate edge and keep
all other crossings outside the support. The strip can
traverse each interval with the construction above. The
entire slide interval through the lower companion still
has one meridian after filling. Each upper footprint gives
an adjacent inverse pair, irrespective of its turn sign.
This checks the repeated turn comparison under those support
hypotheses. Bands producing new crossings of the filled
slide knot, changing the feet, or using other gates require
their own longitude calculations.
[Original quartet calculation](../notes/E137_FILLED_SLIDE_LONGITUDE.md) ·
[Full-slide arc labels and meridian images](E139_SURVIVOR_REPLAY.md)
