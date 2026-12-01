# E143 · Independent filled peripheral replay at the trefoil edge

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline `131bcb3f06e1`. Bounded E packet, requested
`gpt-6.2-sol`/ultra. Actual serving model and effort are unavailable.
The input is the full 132-crossing E139 slide in the oriented smooth
regular three-sphere of positive row-1 #75. Keep the original signed
gluing with its ordinary-precision identification, the printed arrows,
the original disk, both old companions and the zero-framed lower
parallel. The E139 input SHA-256 is
`a0abb3425b4fa77eac47984c4b8237ccca4784e2bec238562eb0fe39fa82055f`.
[Fixed packet](../research-progress/handoffs/REQUEST_E142_TREFOIL_GATE_20261201.md) ·
[E139 input](../numerics/e139_survivor_replay.json) ·
[E139 basing and conventions](E139_SURVIVOR_REPLAY.md)

The positive trefoil-edge winding makes the marked filled \(U_1\) word
equal to the positive meridian \(x_{10}\). The negative winding gives a
transposition in a representation sending every positive slide meridian
to a four-cycle. The negative winding forces at least three crossings
with the slid core on every transverse spanning disk of \(U_1\).
The positive winding passes the filled peripheral test. The construction
of a smooth embedded one-passage disk remains open in this packet.

## Independent signed charts

Use the original face with feet \(51.1,140.2\). In its cyclic boundary
order the trefoil foot comes first, then the lower foot and then the
axis traversed from \(135.0\) to \(112.1\). The printed trefoil runs
\(112.1\to135.0\). In the E139 splice, the face accessible beside the
outgoing joining rail has boundary
\[
 (51.1,144.0,135.0,112.0,116.1,87.1).
\]
The departure and arrival pairs of the old joining rails are
\(51.1\to144.1\) and \(143.2\to70.0\). The former faces the axis
along the displayed face. A narrow middle substrip can approach a
regular interior interval in that face, keeping both foot germs and
the unaltered end portions. Viewed along the oriented axis \(+x\),
the face lies on the \(y<0\) side. In its boundary order the
higher-\(x\) approach slot comes before the lower-\(x\) slot. Disjoint
interior approaches therefore run from the trefoil foot to the
lower-\(x\) slot and from the lower foot to the higher-\(x\) slot.
The trefoil-to-lower rail traverses the axis interval in increasing
\(x\). Its edge leaves from the earlier point along the printed
trefoil foot and stays on the left of that oriented rail path.

Choose a narrow embedded gate ball with printed trefoil
\((x,0,0)\) and \(z\) increasing toward the overpasses. A strip model is
\[
 (x,r\cos\theta(x)+v,r\sin\theta(x)),
 \qquad |v|\leq\varepsilon\ll r .
\]
Set \(\theta\) equal to \(\pi\) near the starting end and
\(\pi+2\pi\sigma\) near the finishing end, for \(\sigma\in\{+1,-1\}\),
with a monotone transition and nonzero angular derivative at both
footprints. The projection of the strip is embedded because \(x\)
increases and \(v\) is independent of \(x\). The strip avoids the
axis in space since \(r>\varepsilon\).
The forward rail has \(v=+\varepsilon\), and the oppositely
oriented return rail has \(v=-\varepsilon\).
The first footprint crosses from \(y<0\) to \(y>0\), so the
forward rail appears first along the axis. At the second footprint
this order is reversed. The first footprint has height of sign
\(-\sigma\) and the second has height of sign \(+\sigma\).
The determinant of the projected over and under tangents in that
order supplies the crossing sign. In particular the sign at the
forward rail under the axis equals the winding sign \(\sigma\).

The axis entries go after \(112.3\) in the full *slid* cycle.
The forward and return entries go after \(51.3\) and \(143.0\),
respectively, in that same cycle. Darts use the incoming slot, with
even slots under and odd slots over.

| Turn | Axis entries in printed order | Trefoil-to-lower rail | Return rail | Signs at \(146,147,148,149\) |
| --- | --- | --- | --- | --- |
| Positive | \(146.1,147.1,148.0,149.0\) | \(146.2,149.3\) | \(148.1,147.0\) | \(+,-,-,+\) |
| Negative | \(146.0,147.0,148.1,149.1\) | \(146.1,149.0\) | \(148.2,147.3\) | \(-,+,+,-\) |

I constructed both signed charts before reading E142. In each
case the signed rotation is connected and has 136 vertices,
272 edges and 138 faces. Deleting the four gate labels from the
projection words recovers all six E139 cycles and their original
signs. This verifies the splice data. The inverse slide uses an
adjacent return strip along the same embedded winding with the
stationary framed lower companion, as in the framed-slide rule.
The whole linking matrix and each component writhe agree with E139.
The marked dot incidences are \((0,+1,0)\) and the slide framing
is \(3+0+2\operatorname{lk}(m,\gamma_\ell)=+3\).
[Framed move and inverse](E132_PORTAL_REPLAY.md#signed-slide-and-inverse) ·
[Kirby, §1, Operation 2](../../../../references/README.md#kirbys-signed-handle-slide)

The paired E142 rotations match exactly under the identity on labels
and slots, including the six directed cycles, planar edge numbers,
crossing signs and face counts. The physical turn signs agree. E142
chooses its \(y\) coordinate into the access face. Reversing that
coordinate and retaining \(x,z\) gives
\(\theta_{143}=\pi-\theta_{142}\), so the coordinate winding signs
are opposite. The canonical chart SHA-256 values are
`68239ff0eb4ebe3c03617f94540b6afc3249693cbe8f3a0bc05679fb439565ea`
for the positive turn and
`bc299bd8a0af6ffa4fc28a86b4716282dc5c4eb87a3193e01f08d14e94559658`
for the negative turn.
[Paired E142 receipt](../numerics/e142_trefoil_gate.json)

## Filled relations and the actual loop

Omit the stationary upper and lower components and fill the three
dotted boundary tori meridionally. The longitude of \(U_1\) follows
the core of its restored tube. Take its high access path just
after \(17.0\), and the positive knot meridians from the same high
basing. Label the meridian \(x_i\) by the self-undercrossing it
leaves. At a crossing of sign \(s\), write its over, incoming
and outgoing labels as \(o,a,b\), respectively, so
\(x_b=x_o^{-s}x_a x_o^s\). Its contribution at an underpass of
\(U_1\) has sign \(s\). Each gate crossing has both visits on
the slid knot, so all four survive the fillings as self-crossings.
The table gives the right-hand side of the equation for each \(x_b\).

| Outgoing label | Positive winding relation | Negative winding relation |
| --- | --- | --- |
| \(10\) | \(x_{21}^{-1}x_{149}x_{21}\) | \(x_{21}^{-1}x_{147}x_{21}\) |
| \(16\) | \(x_{10}^{-1}x_{21}x_{10}\) | \(x_{10}^{-1}x_{21}x_{10}\) |
| \(21\) | \(x_{149}^{-1}x_{147}x_{149}\) | \(x_{147}^{-1}x_{148}x_{147}\) |
| \(146\) | \(x_{16}^{-1}x_{10}x_{16}\) | \(x_{10}x_{16}x_{10}^{-1}\) |
| \(147\) | \(x_{16}x_{146}x_{16}^{-1}\) | \(x_{148}^{-1}x_{146}x_{148}\) |
| \(148\) | \(x_{146}x_{16}x_{146}^{-1}\) | \(x_{147}^{-1}x_{149}x_{147}\) |
| \(149\) | \(x_{146}^{-1}x_{148}x_{146}\) | \(x_{147}x_{10}x_{147}^{-1}\) |

Both literal words have 21 underpasses and total exponent \(+1\).
In each case the visits before \(144,18,17\) freely cancel.
The final three read \(x_{146}x_{21}^{-1}x_{10}\) for the
positive chart and \(x_{149}x_{21}^{-1}x_{10}\) for the negative.
The receipt records all visits in order and identifies the
over-arc and sign of each.

On the positive chart the \(146,147\) relations give
\(x_{147}=x_{10}\), and the \(148,149\) relations give
\(x_{149}=x_{16}\). The \(21\) relation now gives
\(x_{21}=x_{16}^{-1}x_{10}x_{16}=x_{146}\).
The actual filled word thus reduces to \(x_{10}\) in the
presented group, with the chosen basing.

On the negative chart the \(148,149\) relations give
\(x_{148}=x_{10}\), and the \(146,147\) relations give
\(x_{147}=x_{16}\). Both charts recover the three original
E139 relations under these eliminations. On the negative chart
the surviving longitude is
\[
 x_{16}x_{10}x_{16}^{-1}x_{21}^{-1}x_{10}.
\]
Extend the assignment \(x_{10}\mapsto(1\,2\,3\,4)\),
\(x_{16}\mapsto(1\,3\,2\,4)\),
\(x_{21}\mapsto(1\,2\,4\,3)\) by the eliminated equations.
With rightmost permutations acting first it satisfies all
seven relations for each sign. On the negative chart the marked
word maps to \((1\,3)\). Every positive knot meridian maps
to a four-cycle, so conjugacy is impossible. The replay enumerates
all 216 assignments of four-cycles to \(x_{10},x_{16},x_{21}\);
30 solve the relations in each chart. On the negative chart,
24 give transpositions for the marked word and six give four-cycles.
On the positive chart all 30 give four-cycles, as the exact equality
requires.

A transverse \(U_1\) disk meeting the negative slid core once
would meet it positively, since the linking number is \(+1\).
Delete the other components and puncture the disk at that hit.
The punctured disk would give a free homotopy from the marked
longitude to a positive meridian in the filled exterior. The
different cycle types forbid this. The total number of hits is odd,
hence at least three, even if the disk can meet the other dots.
The group equality for the positive turn only concerns this filled
exterior and leaves the disk, spectator clearance and the marked
cancellation movie to be established.
The replay receipt has SHA-256
`567c12400dfd3e0be4cf1b6c88d77941088dd074c6cb8365a24d69f31f9d8b99`.
[Replay](../numerics/e143_peripheral_replay.py) ·
[Full charts and receipt](../numerics/e143_peripheral_replay.json)

